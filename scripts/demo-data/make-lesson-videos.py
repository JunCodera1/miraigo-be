#!/usr/bin/env python3
"""Builds the lesson videos listed in lesson-content.json: one slide per word or grammar pattern, read aloud by VOICEVOX.

Needs: ffmpeg, Pillow, Noto CJK fonts, and a VOICEVOX engine on localhost:50021.
Usage: make-lesson-videos.py OUTPUT_DIR [key ...]     (no keys = every lesson)
Writes OUTPUT_DIR/<key>.mp4 (H.264 + AAC, 1280x720, faststart). Each lesson is about one minute.
Voice credit shown on every slide: VOICEVOX:四国めたん.
"""
import json
import subprocess
import sys
import tempfile
import urllib.parse
import urllib.request
import wave
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

HERE = Path(__file__).parent
W, H = 1280, 720
SPEAKER = 2  # 四国めたん, credited in the footer
CJK = '/usr/share/fonts/noto-cjk/NotoSansCJK-{}.ttc'
BG, INK, SOFT, BROWN, GREEN = '#FAF3E8', '#3B2A20', '#7A6454', '#8A5A3C', '#3E9D74'


def font(weight, size):
    # Collection index 0 is the Japanese face in this install; getname() is checked so a different install fails loudly.
    loaded = ImageFont.truetype(CJK.format(weight), size, index=0)
    if 'JP' not in ' '.join(loaded.getname()):
        for index in range(1, 6):
            loaded = ImageFont.truetype(CJK.format(weight), size, index=index)
            if 'JP' in ' '.join(loaded.getname()):
                break
    return loaded


def wrap(draw, text, face, width):
    lines, line = [], ''
    for char in text:
        if draw.textlength(line + char, font=face) > width and line:
            lines.append(line)
            line = char
        else:
            line += char
    return lines + ([line] if line else [])


def centred(draw, y, text, face, fill, width=W - 160):
    for line in wrap(draw, text, face, width):
        draw.text((W / 2, y), line, font=face, fill=fill, anchor='ma')
        y += face.size + 10
    return y


def slide(path, lesson, item, index, total):
    image = Image.new('RGB', (W, H), BG)
    draw = ImageDraw.Draw(image)
    draw.rectangle((0, 0, W, 12), fill=BROWN)
    draw.text((60, 40), f"{lesson['level']} · {lesson['title']}", font=font('Regular', 30), fill=SOFT)
    draw.text((W - 60, 40), f'{index}/{total}', font=font('Regular', 30), fill=SOFT, anchor='ra')
    grammar = lesson['kind'] == 'grammar'
    y = 130
    y = centred(draw, y, item['term'], font('Bold', 84 if len(item['term']) <= 8 else 64), INK) + 6
    if item['reading'] and item['reading'] != item['term']:
        y = centred(draw, y, item['reading'], font('Regular', 44), BROWN) + 4
    y = centred(draw, y + 10, item['meaning'], font('Bold', 42), GREEN) + 22
    draw.rounded_rectangle((90, y, W - 90, y + 190), radius=28, fill='#FFFFFF')
    inner = centred(draw, y + 24, item['example'], font('Regular', 40), INK, W - 240)
    centred(draw, inner + 4, item['exampleVi'], font('Regular', 30), SOFT, W - 240)
    if item['note']:
        centred(draw, H - 120, item['note'], font('Regular', 28), BROWN)
    draw.text((W / 2, H - 52), 'Giọng đọc: VOICEVOX:四国めたん', font=font('Regular', 24), fill=SOFT, anchor='ma')
    image.save(path)


def title_slide(path, lesson, count):
    image = Image.new('RGB', (W, H), BG)
    draw = ImageDraw.Draw(image)
    draw.rectangle((0, 0, W, 12), fill=BROWN)
    draw.text((W / 2, 200), lesson['level'], font=font('Bold', 56), fill=GREEN, anchor='ma')
    centred(draw, 290, lesson['title'], font('Bold', 72), INK)
    draw.text((W / 2, 520), f"{count} {'mẫu ngữ pháp' if lesson['kind'] == 'grammar' else 'từ vựng'}", font=font('Regular', 36), fill=SOFT, anchor='ma')
    draw.text((W / 2, H - 52), 'Giọng đọc: VOICEVOX:四国めたん', font=font('Regular', 24), fill=SOFT, anchor='ma')
    image.save(path)


def speak(text, path):
    base = 'http://localhost:50021'
    query = urllib.request.urlopen(urllib.request.Request(
        f"{base}/audio_query?{urllib.parse.urlencode({'text': text, 'speaker': SPEAKER})}", method='POST'), timeout=120).read()
    query = json.loads(query)
    query['speedScale'] = 0.92
    audio = urllib.request.urlopen(urllib.request.Request(
        f'{base}/synthesis?speaker={SPEAKER}', json.dumps(query).encode(), {'Content-Type': 'application/json'}), timeout=180).read()
    path.write_bytes(audio)


def silence(path, seconds, rate):
    with wave.open(str(path), 'wb') as out:
        out.setnchannels(1)
        out.setsampwidth(2)
        out.setframerate(rate)
        out.writeframes(b'\x00\x00' * int(rate * seconds))


def join_wavs(parts, target):
    frames, params = [], None
    for part in parts:
        with wave.open(str(part), 'rb') as source:
            if params is None:
                params = source.getparams()
            frames.append(source.readframes(source.getnframes()))
    with wave.open(str(target), 'wb') as out:
        out.setparams(params)
        for chunk in frames:
            out.writeframes(chunk)


def clip(image, audio, target):
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-loop', '1', '-framerate', '10', '-i', str(image), '-i', str(audio),
                    '-c:v', 'libx264', '-preset', 'veryfast', '-crf', '30', '-pix_fmt', 'yuv420p', '-g', '20',
                    '-c:a', 'aac', '-b:a', '64k', '-ar', '24000', '-ac', '1', '-shortest', str(target)], check=True)


def build(lesson, output):
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        clips = []
        first = tmp / 'sample.wav'
        speak('はじめましょう。', first)
        with wave.open(str(first), 'rb') as probe:
            rate = probe.getframerate()
        silence(tmp / 'gap.wav', 0.5, rate)
        silence(tmp / 'tail.wav', 1.0, rate)
        title_slide(tmp / 't.png', lesson, len(lesson['items']))
        join_wavs([first, tmp / 'tail.wav'], tmp / 't.wav')
        clip(tmp / 't.png', tmp / 't.wav', tmp / 'c0.mp4')
        clips.append(tmp / 'c0.mp4')
        for number, item in enumerate(lesson['items'], 1):
            parts = []
            if lesson['kind'] == 'vocab':
                speak((item['reading'].split('・')[0]) or item['term'], tmp / f'{number}a.wav')
                parts += [tmp / f'{number}a.wav', tmp / 'gap.wav']
            speak(item['example'], tmp / f'{number}b.wav')
            parts += [tmp / f'{number}b.wav', tmp / 'tail.wav']
            join_wavs(parts, tmp / f'{number}.wav')
            slide(tmp / f'{number}.png', lesson, item, number, len(lesson['items']))
            clip(tmp / f'{number}.png', tmp / f'{number}.wav', tmp / f'c{number}.mp4')
            clips.append(tmp / f'c{number}.mp4')
        listing = tmp / 'list.txt'
        listing.write_text(''.join(f"file '{c}'\n" for c in clips))
        target = output / f"{lesson['key']}.mp4"
        subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-f', 'concat', '-safe', '0', '-i', str(listing),
                        '-c', 'copy', '-movflags', '+faststart', str(target)], check=True)
        return target


def main():
    output = Path(sys.argv[1])
    output.mkdir(parents=True, exist_ok=True)
    wanted = set(sys.argv[2:])
    for lesson in json.loads((HERE / 'lesson-content.json').read_text()):
        if wanted and lesson['key'] not in wanted:
            continue
        target = build(lesson, output)
        print(f"{target.name}  {target.stat().st_size / 1e6:.1f} MB", flush=True)


if __name__ == '__main__':
    main()
