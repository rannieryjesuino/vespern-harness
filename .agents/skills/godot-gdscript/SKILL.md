---
name: godot-gdscript
description: Write or change GDScript, generate .tscn files by script, or run, check and capture Godot in an agent session.
---

# Godot and GDScript

Confirm the project’s pinned Godot version with `godot --version` and preserve the project’s configured renderer. Follow the project’s instructions and approval stops. Keep every agent run muted with `--audio-driver Dummy`. Use `--headless` whenever no image is needed.

## Check changes

Run these examples from the directory containing `project.godot`. Substitute the resource path of each changed script.

```text
godot --headless --audio-driver Dummy --path . --import
godot --headless --audio-driver Dummy --path . --check-only --script res://scripts/changed.gd
godot --headless --audio-driver Dummy --path . --quit
```

Run `--import` after asset or `class_name` changes, then `--check-only` for each changed script. For scene or runtime changes, exercise the affected entry point. Use `--quit` for a quick startup check. Use `--log-file` and check the exit code and engine log for `SCRIPT ERROR` and other errors. A runtime script error can leave exit code 0. If an asset fails to import, check its parent directories for `.gdignore`.

Use typed declarations and signatures. Use `:=` when the expression has a known type. Give values from untyped dictionaries or `load()` an explicit type. Use typed helpers such as `absf()` where appropriate. Inference from `Variant` can fail at parse time.

## Generate a scene

Run a one-shot `SceneTree` builder with `godot --headless --audio-driver Dummy --path . --script res://tools/build_scene.gd`. Verify the saved scene before using it.

- Set `owner` to the scene root for each authored descendant after parenting it. When you reach an instantiated GLB or `.tscn`, set the owner on the instance root and stop walking that subtree. A nonempty `scene_file_path` identifies the instance. Changing its descendants’ owners can serialize instance contents and inline imported meshes.
- Check the results of `PackedScene.pack()` and `ResourceSaver.save()`. Reload and instantiate the saved scene. Compare its full node count with the count before packing, then verify key properties and instance references.
- Attach scripts before setting their exported properties. A property assigned through `set()` before the script is attached can disappear silently.
- Build detached `Node3D` trees with local transforms. Use `Transform3D.looking_at()` with the target in the transform’s coordinate space. `Node3D.look_at()` or global transforms on a detached node can log errors while the builder continues.

## Capture

If a run needs a window, use an isolated display or equivalent setup that keeps it out of the foreground and preserves the user’s focus. Skip the windowed run if you cannot guarantee both.

Start from a fixed scene state and camera. Set a fixed seed if the scene uses randomness. Drive input from the capture script. For each image, await `RenderingServer.frame_post_draw`, then read `get_texture().get_image()` on the target viewport. Save the image with `Image.save_png()` in a fresh output directory outside the repository. Verify the resulting frame count and dimensions.

Run your capture script with audio muted. Have the script quit when it has saved the requested images.

```text
godot --audio-driver Dummy --path . --fixed-fps 30 --script res://tools/capture.gd
```

## Attribution

This skill adapts guidance from the [godogen GDScript guide](https://github.com/htdt/godogen/blob/07eaa1d11e82dc15bfdee1fcda994ec09cb6d965/skills/engine-guide/godot-gdscript.md) at commit `07eaa1d11e82dc15bfdee1fcda994ec09cb6d965`. The [upstream MIT notice](https://github.com/htdt/godogen/blob/07eaa1d11e82dc15bfdee1fcda994ec09cb6d965/LICENSE.md) follows.

The MIT License

Copyright 2026 Alex Ermolov

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
