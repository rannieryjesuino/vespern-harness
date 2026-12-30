"""Create a new camera-only reference file with Blender in background mode."""
import argparse
import csv
import math
from pathlib import Path
import sys

import bpy
from bpy_extras.object_utils import world_to_camera_view
from mathutils import Vector


def setup(args):
    if not bpy.app.background:
        raise RuntimeError("Run Blender in a separate background process.")
    target = args.output.resolve()
    if target.suffix.lower() != ".blend" or target.exists():
        raise ValueError("Choose a new .blend path.")
    with args.csv.open(encoding="utf-8-sig", newline="") as src:
        views = list(csv.DictReader(src))
    if not views or len({v["view"] for v in views}) != len(views):
        raise ValueError("Provide at least one view and use unique names.")
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    render = scene.render
    render.resolution_percentage = 100
    size = None
    for view in views:
        path = (args.images / view["file"]).resolve(strict=True)
        image = bpy.data.images.load(str(path), check_existing=True)
        w, h = image.size
        if not w or not h or (size and size != (w, h)):
            raise ValueError(f"{path.name} must have the same dimensions as the other views.")
        size = w, h
        render.resolution_x, render.resolution_y = size
        x, top, base, yaw = (float(view[k]) for k in ("axis_x", "top_y", "base_y", "yaw"))
        if not (0 <= top < base <= h and 0 <= x <= w and math.isfinite(yaw)):
            raise ValueError(f"Invalid landmarks in {path.name}")
        # Top = 1, base = 0. Positive rotation goes from the front to anatomical right.
        pixels = base - top
        theta = math.radians(yaw)
        outward = Vector((-math.sin(theta), -math.cos(theta), 0))
        right = Vector((-outward.y, outward.x, 0))
        data = bpy.data.cameras.new(view["view"])
        data.type = "ORTHO"
        data.sensor_fit = "VERTICAL"
        data.ortho_scale = h / pixels
        camera = bpy.data.objects.new(view["view"], data)
        scene.collection.objects.link(camera)
        camera.location = (outward * 5 + right * ((w / 2 - x) / pixels)
                           + Vector((0, 0, (base - h / 2) / pixels)))
        camera.rotation_euler = (-outward).to_track_quat("-Z", "Y").to_euler()
        data.show_background_images = True
        plate = data.background_images.new()
        plate.image = image
        plate.alpha = 0.55
        plate.display_depth = "BACK"
        if not image.packed_file:
            image.pack()
        if not scene.camera:
            scene.camera = camera
        bpy.context.view_layer.update()
        # Compare the actual camera projection, including Blender's sensor fit.
        for z, y in ((1, top), (0, base)):
            p = world_to_camera_view(scene, camera, Vector((0, 0, z)))
            if max(abs(p.x*w - x), abs((1-p.y)*h - y)) > 0.1:
                raise RuntimeError(f"Calibration failed for {camera.name}")
        print(f"{camera.name}: {pixels:g} px per unit, axis x={x:g}")
    for area in bpy.context.screen.areas:
        if area.type == "VIEW_3D":
            area.spaces.active.region_3d.view_perspective = "CAMERA"
    if bpy.ops.wm.save_as_mainfile(filepath=str(target), compress=True) != {"FINISHED"}:
        raise RuntimeError("Failed to save the reference scene.")


if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument("csv", type=Path)
    cli.add_argument("images", type=Path)
    cli.add_argument("output", type=Path)
    setup(cli.parse_args(sys.argv[sys.argv.index("--") + 1:]))
