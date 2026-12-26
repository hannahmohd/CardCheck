# CardCheck

CardCheck is a browser-based prototype for screening photos and scans of campus IDs. It works offline with no server, account or reference image. An unfamiliar layout or missing barcode never counts as evidence of fraud.

![CardCheck with a fictional student card](review.png)

## Try it

[Open CardCheck in your browser](https://hannahmohd.github.io/CardCheck/) to use the app without downloading it. Images are processed on your device. To use it offline, download [CardCheck.html](CardCheck.html) and open it in Chrome or Edge.

1. Choose **Upload photo or scan**, drop an image or paste one. Use a JPG, PNG or WebP up to 25 MB.
2. Check the preview. For a photo on a desk, use **Adjust corners** if the automatic crop missed the edges. Portrait and landscape layouts are supported.
3. Review the reasons. If a Code 39 barcode is detected, enter the printed ID and choose **Compare** only when the campus uses that same number in the barcode. A library number, extra check digit or different formatting can cause a mismatch.
4. Choose **Report** to save a local text summary. It includes the filename and may contain student numbers. Keep it private.

## Interpreting results

| Result | Meaning |
| --- | --- |
| No visual flags | The image passed basic quality and editing checks. The issuer remains unverified. |
| ID numbers match | The Code 39 value agrees with the ID you entered. |
| Retake needed | Image detail is insufficient for reliable screening. |
| Suspicious | A repeated patch, unusual local blur or number discrepancy deserves review. Legitimate designs and camera focus can also trigger this. |
| Genuine or Fake | These stronger labels are reserved for the fictional Northlake number checks or optional comparison with a trusted scan. |

**Never decide access solely from this tool.** It cannot establish enrollment, identity, expiry or issuance. An unrelated sharp image, copied card or carefully edited ID can pass. Confirm a card with the issuing institution.

## How it works

The app corrects perspective and examines edge clarity, local sharpness and exact repetitions of detailed 48 × 48 patches. It looks for matching Code 39 readings across several scan lines in either orientation. Other barcode types receive visual screening only. Compression and resizing can hide copied areas.

The fictional Northlake examples use a custom number strip and digit recognition. Try **Original**, **Blurred** and **Altered**. The altered card has different printed and encoded numbers. General campus cards do not require this strip.

For optional visual comparison use **Change** and select a trusted, tightly cropped landscape scan of the same card. Select **Single card** or choose a demo to reset. The app does not upload images or query university databases.

## Testing

Run `./test-cardcheck.ps1` in PowerShell from the repository root on Windows with Chrome installed. The script generates a local test page and prints results for synthetic layouts, barcode comparisons, blur, duplicated regions, image uploads and optional reference checks. No production accuracy or real campus ID acceptance rate has been established.
