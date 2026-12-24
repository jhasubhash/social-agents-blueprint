# Local models

Everything here ran on one Mac Studio (M4 Max, 64 GB of memory). Local models made about 4 in 10 posts of the account in the [case study](07-case-study.md), and its first big hit.

## In use

| Model | Job | Runs in | Good to know |
|---|---|---|---|
| **Qwen 4 35B** (A3B) | Last fallback for text, replies and emergency reviews | Ollama | About 35 GB, so unload it before you make pictures |
| **Qwen-Image 2.1** | Most pictures | ComfyUI | 8 steps with a speed LoRA for drafts, 25 for quality, 35 for a photo look. Uses Qwen3-VL 8B to read the prompt |
| **Ideogram 4.6** (open weights) | Second opinion for pictures | ComfyUI | 12 steps, same prompt reader |
| **LTX-2.3 22B** (distilled, 8 bit) | Video from a still, 3 to 10 seconds | MLX | About 2.6 minutes for 5 seconds at 512 × 896. Uses Gemma 3 12B (4 bit) to read the prompt |
| **Depth Anything V2 Small** | Real camera moves through a still | ONNX | Takes seconds and no graphics chip. The most useful small model here |
| **Real-ESRGAN x4plus** | Larger, sharper pictures and frames | PyTorch | Works in tiles, so memory stays low |
| **TRELLIS.2** | A 3D model from one picture | ComfyUI | About 25 minutes each. Runs at night |
| **BiRefNet** and **DINOv3** | Cut the object out and read its shape for TRELLIS.2 | ComfyUI | Only as part of the 3D step |
| **ACE-Step 1.5** turbo | Instrumental music | ComfyUI | Several pieces a night. Those with a voice, silence or distortion are thrown away |
| **Whisper** | Words spoken in a video, to study it | MLX | Downloads itself on first use |

## Used earlier, or for tests

| Model | Job | Why it moved to the back |
|---|---|---|
| **Wan 2.2 I2V 14B** (Q5, with a 4-step LoRA) | Video from a still | About 19 minutes for 5 seconds at 480 × 832. LTX is much faster on this Mac |
| **Qwen-Image 2512** | Pictures with style LoRAs | Version 2.1 replaced it for most work |
| **Qwen-Image-Edit 2509** | Same character in a new scene, redrawing storyboard frames | Only needed for some formats |
| **Style LoRAs** | Comparing looks on real posts | A fair test: each look gets a few posts, the numbers choose, weak ones retire |

## Programs that aren't models

- **Blender** for 3D scenes. No credits, about four minutes a film, and nothing melts.
- **ffmpeg** for cutting, sound and export.
- **Pillow** for every letter on a picture or video.

## Lessons from running them day and night

- **One heavy job at a time.** One lock for everything that uses the graphics chip. Two at once are slower than one after the other.
- **Watch the memory yourself.** ComfyUI once grew to 90 GB on this 64 GB machine, and jobs ran about 13 times slower. Restart it when it gets too big.
- **Start videos from a checked still.** Then describe only what is really in the picture. If the text mentions something else, the model cuts to a scene it made up.
- **Say what must not change.** "The lips stay closed" or "every figure keeps its face and colours" prevents common surprises.
- **Test the finished clip with code:** frozen, jumping, drifting light, something passing through. Then remake it, or fall back to a camera move.
- **Fast drafts beat one slow picture.** Three quick versions and a choice were better than one careful version, in about the same time.
- **Keep some disk free.** Below 25 GB nothing new is made.

## Licences

They differ a lot. Some models are free for everything, others only for research or below a certain income. Read the licence of the exact version you download before you use it for anything commercial, and check LoRAs separately.
