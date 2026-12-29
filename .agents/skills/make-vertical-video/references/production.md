# Vertical video production

Use an open-source timeline editor such as Kdenlive to assemble the cut and FFmpeg and FFprobe to verify the export. The example commands assume both command-line tools are on `PATH` and run beside an MP4 you exported as `cut.mp4`. Choose filenames that keep existing evidence intact.

## Assemble and export

1. Set the project profile from the brief and use square pixels for the vertical canvas. In the storyboard, record each shot's start and end, pose or action, text visibility and sound cue. Record the revisions of the approved artwork, text and audio. If a tool supports seeds for generated elements, record the seed and settings with the selected output.
2. Use separate timeline tracks for picture, titles or captions, and each audio layer. Use the approved portrait as a locked source layer when applicable. Choose the sound priorities and target loudness and peak for this delivery. Align contact sounds to the visible action and play the scene with and without sound. Keep text clear of platform controls and check contrast and size at phone scale.
3. Once the base cut is approved, duplicate the timeline for each language. Replace text and any approved localized speech. Check line breaks, font coverage and reading time for each line. When a language needs new timing, review the change and recheck cues. For a compilation, put the approved cuts in playback order in a timeline with the delivery profile. Check both sides of every join for frame holds, jumps, sound gaps and clicks. Add fades or silence where the cut calls for them.
4. Render to the agreed format. MP4 with H.264 video and AAC audio is one example for a cut with sound. Use the same picture settings for language variants unless the delivery brief calls for a change. Give each format, language and version a distinct output name.

## Verify the exported file

Count decoded frames and inspect the streams. Compare the result with the expected duration, frame count, dimensions, pixel aspect ratio, frame rate and audio layout. For a constant-rate cut, use the expected count from the timeline range and the chosen frame rate. Decoding errors or mismatches require inspection before delivery.

```sh
ffprobe -v error -count_frames -show_entries format=duration:stream=index,codec_type,codec_name,width,height,sample_aspect_ratio,avg_frame_rate,nb_read_frames,duration,sample_rate,channels -of json cut.mp4
ffmpeg -hide_banner -v error -xerror -i cut.mp4 -map 0:v:0 -map "0:a?" -f null -
```

Extract stills from the MP4 at the first and last readable frames of each line, important poses or contacts, and frames on both sides of every join. The timestamp below is an example. View the frames at full resolution and on a phone-sized preview with the intended overlays. Compare matching frames with the approved export when checking a revision. Use playback to check actual reading time and motion through the edits.

```sh
ffmpeg -v error -i cut.mp4 -ss 00:00:03.000 -frames:v 1 check-03.png
```

For a cut with audio, measure integrated loudness and true peak against the targets in the brief. Listen to the exported MP4 for sync, intelligibility, masking and transition artifacts, including on a phone speaker where available. For an intentionally silent cut, use the stream report to check the agreed absence of audio, or verify digital silence if delivery requires a silent track.

```sh
ffmpeg -hide_banner -i cut.mp4 -map 0:a:0 -af ebur128=peak=true -f null -
```

Record the export identifier, render settings, commands, observed results, inspected timecodes and playback devices. Say whether anyone listened to that exact export. Keep approval tied to the version, language and permitted use.

See the [FFprobe manual](https://ffmpeg.org/ffprobe.html) and the [FFmpeg loudness filter reference](https://ffmpeg.org/ffmpeg-filters.html#ebur128).
