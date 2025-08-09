# Colab Dual Downloader

**Colab Dual Downloader** is a beginner-friendly Google Colab notebook that provides:
- Two core download methods:
  - **Direct download (aria2c)** — parallel connections, resume support, ideal for large static files.
  - **Streaming/Dynamic (yt-dlp + ffmpeg)** — handles HLS (.m3u8), tokenized URLs, etc.
- A separate **YouTube Playlist / Video downloader** that:
  - Scans playlists/videos first for age-restrictions or private videos (preflight).
  - Prompts you to upload a `cookies.txt` file **only if needed** (preflight detects restricted content).
  - Downloads videos and **English `.srt` subtitles** saved with the same base filename as the video.
  - Saves playlists into a folder named after the playlist; single videos go into `YouTube Downloads`.

---

## Included files

- `Colab_DualDownloader_Safe.ipynb` — the main notebook to run in Google Colab.
- `requirements.txt` — pip packages: `yt-dlp`, `requests`.
- `install.sh` — helper shell script to install system deps (aria2, ffmpeg) and pip packages (for Debian/Ubuntu/Colab).
- `LICENSE` — MIT license.
- `.gitignore`
- `assets/screenshots/` — screenshots extracted from the original notebook (optional reference).

---

## Quick start (Open in Google Colab)

1. Open Google Colab: https://colab.research.google.com/
2. Upload `Colab_DualDownloader_Safe.ipynb` (File → Upload notebook), or open it directly from GitHub if you push this repo.
3. Run cells **in order** from top to bottom. The notebook is split into small safe cells to reduce errors.

---

## Detailed step-by-step usage

### 1) Install & Mount (first cell)
- Run the **Install required tools and mount Google Drive** cell.
- This installs/updates `yt-dlp` and `requests`, installs `aria2` and `ffmpeg` via apt, and mounts your Google Drive at `/content/drive`.
- Approve the authentication prompt when it appears in Colab to allow saving downloads directly to Drive.

### 2) Diagnostic (optional but recommended)
- Run the Diagnostic cell to confirm Drive is writable, `yt-dlp` / `aria2c` / `ffmpeg` exist, and to check free Drive space.
- If any checks fail, save the output and seek help (or report here for troubleshooting).

### 3) General Download (Direct / Streaming)
- **General Download Inputs** form:
  - `download_method` — choose `"Direct download (aria2c)"` or `"Streaming/Dynamic (yt-dlp/ffmpeg)"`.
  - `download_url` — the file or stream URL.
  - `output_dir` — destination folder in Drive.
  - `custom_file_name` — optional override for static direct downloads.
- **Execute General Download** cell:
  - If `aria2c` chosen: runs `aria2c -x 16 -s 16 -k 1M -c -d <output_dir> -o <filename> <url>`.
  - If `yt-dlp` chosen: runs `yt-dlp` with a simple output template. Useful for `.m3u8` and dynamic links.

### 4) YouTube Playlist / Video Downloader
#### Inputs
- `yt_url` — single video or playlist URL.
- `base_output_dir` — base folder in Drive (default `/content/drive/MyDrive/ColabDownloads/YouTube`).
- `yt_quality` — choose preferred quality (e.g., `720p`). The notebook uses `height<=` format selectors so `yt-dlp` will fall back automatically to the next lower resolution if needed.

#### Preflight Scan
- Run the **Preflight** cell to inspect metadata with `yt-dlp -J` (this does not download video content).
- If any videos appear age-restricted/private, the notebook will prompt you to upload `cookies.txt` (export from your browser) — **only then**.
- If no restrictions are found, no cookie prompt will appear and the download proceeds without cookies.

#### Download
- Run the **Execute YouTube** download cell.
- Playlist downloads will be saved into `/content/drive/MyDrive/ColabDownloads/YouTube/<Playlist Title>/` (playlist title sanitized for filesystem safety).
- Single videos will be saved into `/content/drive/MyDrive/ColabDownloads/YouTube/YouTube Downloads/`.
- The notebook requests English subtitles and converts them to `.srt` files saved beside each video using the same base filename (e.g., `001 - My Video.mp4` and `001 - My Video.srt`).

---

## Troubleshooting & Common Errors

- **Drive not mounted or write permission error**: re-run the Install & Mount cell and accept the authentication flow. Then re-run Diagnostic to confirm.
- **aria2c missing**: re-run the first cell; or run `!apt-get install -y aria2` manually in Colab.
- **yt-dlp errors for age-restricted videos**: re-run Preflight and upload `cookies.txt` when prompted. If preflight timed out, re-run it or upload cookies manually before downloading.
- **No subtitles available**: some videos do not have manual or auto captions — in that case `.srt` won't be produced.
- **Out of Drive space**: check Diagnostic free-space output and free up space or change `output_dir`.

---

## Privacy & Cookies

- `cookies.txt` contains authentication data. Only upload cookies exported from your own browser and account. The notebook saves the uploaded cookies to `/content/cookies.txt` in the Colab VM (ephemeral); remove it after use with `!rm /content/cookies.txt` if desired.
- Do not upload cookies from accounts you don't control.

---

## License

This project is provided under the MIT License. See `LICENSE` in this repo.

---

## Contributing

If you find bugs or want improvements (progress table, automatic retries, GUI elements, always-use-cookies checkbox), open an issue or submit a PR. I can help refine the notebook further.
