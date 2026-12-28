import * as THREE from "three";
import { CollisionType, Entity, GROUND_OVERLAY_Y, LineOfSightMask } from "osrs-sdk";
import type { Location3, Model, Region } from "osrs-sdk";
import { OCELLUS_P4 } from "../OcellusTimings";
import type { RoomTile } from "../../../../sim/frame";
import type { VoidKind } from "../P4Types";
import { SpotAnimModel } from "./P4Views";

const CUE = { spotAnim: OCELLUS_P4.explosion.spotAnim.value, loops: false } as const;
const RING = OCELLUS_P4.explosion.spin.value;

type Blast = "marked" | "detonated";

function ringGeometry(): THREE.BufferGeometry {
  const positions: number[] = [];
  for (let shard = 0; shard < RING.count; shard++) {
    const angle = (2 * Math.PI * shard) / RING.count;
    const ox = Math.cos(angle);
    const oz = Math.sin(angle);
    const tip = RING.radius + RING.lean;
    const half = RING.halfWidth;
    const ring = RING.radius;
    positions.push(
      ox * ring - oz * half, 0, oz * ring + ox * half,
      ox * ring + oz * half, 0, oz * ring - ox * half,
      ox * tip, RING.height, oz * tip,
    );
  }
  const geometry = new THREE.BufferGeometry();
  geometry.setAttribute("position", new THREE.Float32BufferAttribute(positions, 3));
  return geometry;
}

class MarkedTileModel implements Model {
  private readonly spot: SpotAnimModel;
  // A transparent double-sided material is two draw calls unless this is set.
  private readonly material = new THREE.MeshBasicMaterial({ color: RING.colour, side: THREE.DoubleSide, transparent: true, forceSinglePass: true });
  private readonly mesh = new THREE.Mesh(ringGeometry(), this.material);
  private flare = 0;

  constructor(renderable: Entity, private readonly blast: () => Blast) {
    this.spot = new SpotAnimModel(renderable, () => CUE);
  }

  draw(scene: THREE.Scene, clockDelta: number, tickPercent: number, location: Location3, angleRadians: number, pitchRadians: number, visible: boolean, modelOffsets: Location3[]): void {
    this.spot.draw(scene, clockDelta, tickPercent, location, angleRadians, pitchRadians, visible, modelOffsets);
    if (this.mesh.parent !== scene) scene.add(this.mesh);
    this.flare = this.blast() === "detonated" ? Math.min(1, this.flare + clockDelta / RING.flareSeconds) : 0;
    this.mesh.visible = visible && this.flare < 1;
    this.mesh.position.set(location.x + 0.5, GROUND_OVERLAY_Y, location.y - 0.5);
    this.mesh.rotation.y += clockDelta * RING.radPerSec;
    this.mesh.scale.setScalar(1 + this.flare);
    this.material.opacity = 1 - this.flare;
  }

  destroy(scene: THREE.Scene): void {
    this.spot.destroy(scene);
    scene.remove(this.mesh);
    this.mesh.geometry.dispose();
    this.material.dispose();
  }

  getWorldPosition(): THREE.Vector3 {
    return this.mesh.getWorldPosition(new THREE.Vector3());
  }

  async preload(): Promise<void> {
    await this.spot.preload();
  }
}

class ExplosionView extends Entity {
  private blast: Blast = "marked";

  constructor(region: Region, at: RoomTile) {
    super(region, { x: at.x, y: at.y });
  }

  detonate(): void {
    this.blast = "detonated";
  }

  override tick(): void {
    if (this.blast === "detonated") this.dying = 0;
  }

  override get collisionType(): CollisionType {
    return CollisionType.NONE;
  }

  override get lineOfSight(): LineOfSightMask {
    return LineOfSightMask.NONE;
  }

  protected override create3dModel(): Model {
    return new MarkedTileModel(this, () => this.blast);
  }
}

/** The one-off animation that opens an explosion series: spikes rise around the player, then balls spin, following wherever the player is. */
class TellView extends Entity {
  private age = 0;

  constructor(region: Region, at: Tile, private readonly follow: (tickPercent: number) => Location3) {
    super(region, { x: at.x, y: at.y });
  }

  /** The ring rides the player's drawn position, not the tile they happen to be standing on. */
  override getPerceivedLocation(tickPercent: number): Location3 {
    return this.follow(tickPercent);
  }

  override tick(): void {
    this.age += 1;
    if (this.age >= TELL_TICKS) this.dying = 0;
    const player = this.follow(0);
    this.location = { x: Math.round(player.x), y: Math.round(player.y) };
  }

  override get collisionType(): CollisionType {
    return CollisionType.NONE;
  }

  override get lineOfSight(): LineOfSightMask {
    return LineOfSightMask.NONE;
  }

  override draw(tickPercent: number, context: OffscreenCanvasRenderingContext2D): void {
    const scale = Settings.tileSize;
    const player = this.follow(tickPercent);
    const [cx, cy] = [(player.x + 0.5) * scale, (player.y + 0.5) * scale];
    const stage = tellStage(this.age);
    context.save();
    switch (stage) {
      case "spikes": {
        const rise = TELL_RISE_FROM + (1 - TELL_RISE_FROM) * tickPercent;
        const width = 2 * TELL_SPIKE_HALF_WIDTH * scale;
        const height = TELL.spikeHeight * scale * rise;
        context.fillStyle = TELL.spike;
        for (let spike = 0; spike < TELL.spikes; spike++) {
          const [x, y] = ringPosition(spike, TELL.spikes, TELL.spikeTiles, 0);
          context.fillRect(cx + x * scale - width / 2, cy + y * scale - height, width, height);
        }
        break;
      }
      case "balls": {
        const size = TELL.ballTiles * scale;
        context.fillStyle = TELL.ball;
        for (let index = 0; index < TELL.balls; index++) {
          const [x, y] = ringPosition(index, TELL.balls, TELL.ballOrbit, 2 * Math.PI * TELL.ballTurns * tickPercent);
          context.fillRect(cx + x * scale - size / 2, cy + y * scale - size / 2 - TELL.ballHeight * scale, size, size);
        }
        break;
      }
      default: {
        const unhandled: never = stage;
        return unhandled;
      }
    }
    context.restore();
  }

  protected override create3dModel(): Model {
    return new TellModel(() => tellStage(this.age));
  }
}

export class ExplosionViews {
  private readonly live = new Map<string, ExplosionView>();
  private tells: TellView[] = [];

  constructor(private readonly region: Region, private readonly playerAt: (tickPercent: number) => Location3) {}

  mark(kind: VoidKind, pulse: number, at: RoomTile): void {
    const view = new ExplosionView(this.region, at);
    this.region.addEntity(view);
    this.live.set(`${kind}:${pulse}`, view);
  }

  /** One tell per series, around the player: the cue to start the 2-tick dodge rhythm. It rides the player until it clears. */
  tell(at: Tile): void {
    const view = new TellView(this.region, at, this.playerAt);
    this.region.addEntity(view);
    this.tells = [...this.tells, view];
  }

  detonate(kind: VoidKind, pulse: number): void {
    this.live.get(`${kind}:${pulse}`)?.detonate();
    this.live.delete(`${kind}:${pulse}`);
  }

  retire(): void {
    this.live.forEach((view) => {
      view.dying = 0;
    });
    this.live.clear();
    this.tells.forEach((view) => {
      view.dying = 0;
    });
    this.tells = [];
  }
}
