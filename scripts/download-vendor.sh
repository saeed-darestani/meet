#!/usr/bin/env bash
#
# Downloads the third-party browser assets served from public/vendor, so clients never need a CDN.
# Run it only to add or upgrade a library (needs internet): change the version here and where it is used.
# npm packages keep the jsDelivr layout: https://cdn.jsdelivr.net/npm/<path> -> /vendor/<path>
#
set -euo pipefail

cd "$(dirname "$0")/.."
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
OUT="$TMP/vendor"
mkdir -p "$OUT"

NPM=https://cdn.jsdelivr.net/npm
CDNJS=https://cdnjs.cloudflare.com/ajax/libs
MODELS=https://storage.googleapis.com/mediapipe-models
THREE=three@0.181.0
EMOJI=emoji-mart@5.6.0
EMOJI_DATA=@emoji-mart/data@1.2.1

# <path in public/vendor> <url>
{
    while read -r path; do echo "$path $NPM/$path"; done <<LIST
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation.binarypb
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation.js
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation.tflite
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation_landscape.tflite
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation_solution_simd_wasm_bin.js
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation_solution_simd_wasm_bin.wasm
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation_solution_wasm_bin.js
@mediapipe/selfie_segmentation@0.1.1675465747/selfie_segmentation_solution_wasm_bin.wasm
@mediapipe/tasks-vision@1.2.0/vision_bundle.mjs
@mediapipe/tasks-vision@1.2.0/wasm/vision_wasm_internal.js
@mediapipe/tasks-vision@1.2.0/wasm/vision_wasm_internal.wasm
@mediapipe/tasks-vision@1.2.0/wasm/vision_wasm_module_internal.js
@mediapipe/tasks-vision@1.2.0/wasm/vision_wasm_module_internal.wasm
@mediapipe/tasks-vision@1.2.0/wasm/vision_wasm_nosimd_internal.js
@mediapipe/tasks-vision@1.2.0/wasm/vision_wasm_nosimd_internal.wasm
@simonwep/pickr@1.9.1/dist/pickr.es5.min.js
@simonwep/pickr@1.10.3/dist/pickr.min.js
@simonwep/pickr@1.10.3/dist/themes/classic.min.css
@simonwep/pickr@1.10.3/dist/themes/monolith.min.css
@simonwep/pickr@1.10.3/dist/themes/nano.min.css
animejs@3.2.2/lib/anime.min.js
axios@1.23.0/dist/axios.min.js
bootstrap@5.0.2/dist/css/bootstrap.min.css
bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js
$EMOJI/dist/browser.js
$EMOJI_DATA/sets/15/native.json
fabric@5.5.2-browser/dist/fabric.min.js
flatpickr@4.6.13/dist/flatpickr.min.css
flatpickr@4.6.13/dist/flatpickr.min.js
flatpickr@4.6.13/dist/themes/airbnb.css
flatpickr@4.6.13/dist/themes/dark.css
gifler@0.1.0/gifler.min.js
html2canvas@1.4.1/dist/html2canvas.min.js
jspdf@3.0.4/dist/jspdf.umd.min.js
livekit-client@2.26.3/dist/livekit-client.umd.js
marked@15.0.12/marked.min.js
pdfjs-dist@3.11.174/build/pdf.min.js
pdfjs-dist@3.11.174/build/pdf.worker.min.js
qrcodejs@1.0.0/qrcode.min.js
qrious@4.0.2/dist/qrious.min.js
quill@2.0.3/dist/quill.js
quill@2.0.3/dist/quill.snow.css
scrollreveal@4.0.9/dist/scrollreveal.min.js
sweetalert2@11.4.8/dist/sweetalert2.all.min.js
$THREE/build/three.core.min.js
$THREE/build/three.module.min.js
$THREE/examples/jsm/environments/RoomEnvironment.js
$THREE/examples/jsm/libs/basis/basis_transcoder.js
$THREE/examples/jsm/libs/basis/basis_transcoder.wasm
$THREE/examples/jsm/libs/draco/gltf/draco_decoder.js
$THREE/examples/jsm/libs/draco/gltf/draco_decoder.wasm
$THREE/examples/jsm/libs/draco/gltf/draco_wasm_wrapper.js
$THREE/examples/jsm/libs/ktx-parse.module.js
$THREE/examples/jsm/libs/meshopt_decoder.module.js
$THREE/examples/jsm/libs/zstddec.module.js
$THREE/examples/jsm/loaders/DRACOLoader.js
$THREE/examples/jsm/loaders/GLTFLoader.js
$THREE/examples/jsm/loaders/KTX2Loader.js
$THREE/examples/jsm/math/ColorSpaces.js
$THREE/examples/jsm/utils/BufferGeometryUtils.js
$THREE/examples/jsm/utils/WorkerPool.js
ua-parser-js@1.0.42/dist/ua-parser.min.js
uplot@1.6.32/dist/uPlot.iife.min.js
uplot@1.6.32/dist/uPlot.min.css
w3-css@4.1.0/w3.css
xss@1.0.17/dist/xss.min.js
LIST
    while read -r path; do echo "${path/\//@} $CDNJS/$path"; done <<LIST
animate.css/4.1.1/animate.min.css
crypto-js/4.2.0/crypto-js.min.js
font-awesome/6.7.2/css/all.min.css
font-awesome/6.7.2/webfonts/fa-brands-400.ttf
font-awesome/6.7.2/webfonts/fa-brands-400.woff2
font-awesome/6.7.2/webfonts/fa-regular-400.ttf
font-awesome/6.7.2/webfonts/fa-regular-400.woff2
font-awesome/6.7.2/webfonts/fa-solid-900.ttf
font-awesome/6.7.2/webfonts/fa-solid-900.woff2
font-awesome/6.7.2/webfonts/fa-v4compatibility.ttf
font-awesome/6.7.2/webfonts/fa-v4compatibility.woff2
highlight.js/11.12.0/highlight.min.js
highlight.js/11.12.0/styles/atom-one-dark.min.css
popper.js/2.11.8/umd/popper.min.js
tippy.js/6.3.7/tippy-bundle.umd.min.js
LIST
    while read -r path; do echo "mediapipe-models/$path $MODELS/$path"; done <<LIST
face_detector/blaze_face_full_range/float16/1/blaze_face_full_range.tflite
face_landmarker/face_landmarker/float16/1/face_landmarker.task
gesture_recognizer/gesture_recognizer/float16/1/gesture_recognizer.task
image_segmenter/selfie_multiclass_256x256/float32/latest/selfie_multiclass_256x256.tflite
image_segmenter/selfie_segmenter/float16/1/selfie_segmenter.tflite
LIST
    echo "github-buttons/buttons.js https://buttons.github.io/buttons.js"
} >"$TMP/list"

fetch_all() {
    xargs -P 8 -L 1 sh -c 'curl -fsSL --retry 3 --create-dirs -o "$0/$1" "$2" || { echo "Failed: $2" >&2; exit 1; }' "$OUT" <"$1"
}
fetch_all "$TMP/list"

# Google Fonts: one stylesheet per set of weights, the same sets the pages asked Google for
# (a browser user agent is needed to get woff2)
mkdir -p "$OUT/fonts"
while read -r name query; do
    curl -fsSL --retry 3 -A 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36' \
        -o "$OUT/fonts/$name.css" "https://fonts.googleapis.com/$query"
done <<'LIST'
ibm-plex-sans-400-600 css?family=IBM+Plex+Sans:400,600
ibm-plex-sans-400-700 css2?family=IBM+Plex+Sans:wght@400;500;600;700&display=swap
manrope-400-700 css2?family=Manrope:wght@400;500;600;700&display=swap
montserrat-400-700 css2?family=Montserrat:wght@400;500;600;700&display=swap
montserrat-500 css2?family=Montserrat:wght@500&display=swap
montserrat-500-700 css2?family=Montserrat:wght@500;600;700&display=swap
remote-control-setup css2?family=Montserrat:wght@500;600&family=IBM+Plex+Sans:wght@400;600&display=swap
roboto-400-500 css2?family=Roboto:wght@400;500&display=swap
LIST
grep -hoE 'https://fonts\.gstatic\.com/s/[^)]+' "$OUT"/fonts/*.css | sort -u | sed -E 's#^https://fonts\.gstatic\.com/s/(.*)$#fonts/\1 &#' >"$TMP/fonts"
fetch_all "$TMP/fonts"
sed -i 's#https://fonts\.gstatic\.com/s/##' "$OUT"/fonts/*.css

# The emoji picker fetches its data from jsDelivr by itself
sed -i "s#https://cdn.jsdelivr.net/npm/@emoji-mart/data@latest#/vendor/$EMOJI_DATA#g" "$OUT/$EMOJI/dist/browser.js"

# Browsers cannot resolve the bare 'three' import
find "$OUT/$THREE/examples" -name '*.js' -exec sed -i "s#from 'three';#from '/vendor/$THREE/build/three.module.min.js';#" {} +

# Published as many ES modules: bundle each in one file
npm install --prefix "$TMP/npm" --ignore-scripts --no-audit --no-fund --silent sip.js@0.21.2 @anam-ai/js-sdk@4.31.2
npx esbuild "$TMP/npm/node_modules/sip.js/lib/index.js" --bundle --minify --format=esm --platform=browser --outfile="$OUT/sip.js@0.21.2/sip.min.js"
echo "export * from '@anam-ai/js-sdk';" >"$TMP/npm/anam.js"
npx esbuild "$TMP/npm/anam.js" --bundle --minify --format=esm --platform=browser --outfile="$OUT/@anam-ai/js-sdk@4.31.2/anam.min.js"

# Replace the live folder only when everything was downloaded
rm -rf public/vendor
mv "$OUT" public/vendor
du -sh public/vendor
