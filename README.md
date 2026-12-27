<a id="zh-tw"></a>

# privacy-mystery

**正體中文** | [English](#en)

隱私推理遊戲：每個案件是一份委託，從照片、信件、檔案與網站裡找出破綻。由[匿名網路社群 anoni.net](https://anoni.net/) 維護，網址是 <https://anoni.net/mystery>，简体中文版在 <https://anoni.net/mystery/zh-cn/>，英文版在 <https://anoni.net/mystery/en/>。

> 這份 README 不含任何解答。

## 案件

| 編號 | 案件 | 會用到的技巧 |
|---|---|---|
| `01` | 夜鷺事件 | EXIF 中繼資料、時區、檔名、照片背景、寫作風格、匿名集合 |
| `02` | 藍鵲事件 | 郵件標頭、假網域、搜尋廣告、QR code、已連結裝置、陷阱資料 |

人物、公司與事件皆為虛構。

## 三種版本

### 互動版

預設的版本，模擬一台調查員工作站，有瀏覽器、終端機（真的要輸入 `exiftool`）、看圖工具與調查板，需要 JavaScript。不熟終端機的人可以打開終端機下方的「新手輔助」，開了也不影響評等。

想要難一點，可以從大廳的「資深模式」開始，或在阿霧的頻道打開。這個模式不替你整理線索、沒有提示，報告也不說錯在哪，誤判三次案子就結束。

很長的 CSV 會用表格工具開啟，可以逐欄篩選、分組計數。終端機也有 `sort`、`uniq`、`cut`、`wc`、`head`、`tail` 與管線 `|`，兩種做法查得到一樣的東西。

手機上改成一次一個畫面的 app 介面，上方有返回鍵，下方是分頁列。終端機預設用「指令積木」，點選指令與檔案就能組出指令，想打字也可以切換。

### 靜態版

網址是案件底下的 `static/`，例如 `/mystery/night-heron/static/`，只用 HTML 與 CSS，不需要 JavaScript，也不用 SVG，給使用 Tor Browser「最安全」安全等級的人。內容與互動版相同，對話的每個選擇是一頁，終端機指令點開就能看到輸出，檔案可以下載原始檔。互動版裡要先找到線索才會出現的東西（例如藍鵲事件裡資料保護長的紀錄），靜態版一開始就放在裡面。互動版偵測到 JavaScript 無法使用時，會提示改用靜態版。搜尋引擎只收錄靜態版的首頁，線索、提示與結局各頁帶 `noindex`，避免還沒玩的人在搜尋結果看到答案。robots.txt 不要擋 `/mystery/`，擋了之後搜尋引擎讀不到 `noindex`。

### PDF 版

網址是案件底下的 PDF，例如 `/mystery/night-heron/night-heron.pdf`，可以離線或印出來玩的 A4 案件檔案。解答在最後，前面有一頁黑色的「停」，解答頁上下顛倒、字小、淺灰色，避免翻閱時不小心看到。互動版的選單、靜態版首頁與「需要 JavaScript」的提示都有下載連結。

爆料照片 `PXL_20260914_144712345.jpg` 是一張真的 JPEG，EXIF 是刻意寫入的，下載後可以用自己的工具檢查。

## 英文版

英文版的大廳在 `/mystery/en/`，案件在 `/mystery/en/night-heron/` 與 `/mystery/en/blue-magpie/`，同樣有互動版、`static/` 靜態版與 PDF 版，每種語言之間都有切換連結。舞台仍在台灣，人名用拼音。夜鷺事件的爆料照片裡，備忘錄維持中文（解謎不需要讀懂），寫作風格這條線索改用英文的習慣，包括英式或美式拼法、引號的樣式與固定的結尾語。

## 简体中文版

简体中文版在 `/mystery/zh-cn/`，網址與 [anoni.net 文件庫](https://anoni.net/docs/zh-cn/)的简体中文版一致，同樣有三種玩法。文字由 `scripts/zhcn.py` 從正體中文轉換（OpenCC 的 `tw2sp`，再修正它不擅長的用語，例如「中繼資料」改成「元数据」、「指令」改成「命令」），之後人工校對。故事仍然發生在台灣。藍鵲事件的简体中文版另外把通訊軟體的「連結裝置」寫成「关联设备」（「链接」只用來指網址），「已連結的裝置」截圖也用简体中文重畫（`art/devices.zh-cn.svg`）。

正體中文的寫作風格線索裡有「台」與「臺」的用字差異，简体中文寫起來都是「台」，所以简体中文版改看中英文之間的空格、全形或半形標點，以及句尾「以上。」有沒有句號，提示與解答也跟著改寫。嫌疑人在 `case.zh-cn.js` 的 `PEOPLE[].key` 維持正體中文：它是解答的鑰匙，也是存檔記錄標記與筆記的地方，所有語言共用。

所有語言共用同一份進度，玩到一半切換語言，對話與調查板會跟著換成另一種語言。

## 大廳

`/mystery/` 是霧港隱私互助站的「委託板」，每個案件一份檔案夾，另外有一張「準備中」的卡片。大廳只用 HTML 與 CSS，不需要 JavaScript。有 JavaScript 時會讀取瀏覽器裡的進度，在檔案夾蓋上「調查中」或「已結案」與評等（只有狀態與評等，沒有名字或答案）。

新增案件時，在 `cases/<編號>-<代號>/` 放一份 `case.json`，大廳就會出現它。案件有了 `web/game.js` 之後，建置會用共用引擎產生它的互動版。

## 目錄

```
engine/
  index.src.html       所有案件共用的互動版引擎：視窗、聊天、瀏覽器、檔案、看圖、終端機、調查板、結案報告
  static.css           所有案件共用的靜態版樣式
  ui.zh.js、ui.zh-cn.js、ui.en.js
                       引擎的介面文字，案件的介面文字疊在上面
cases/01-night-heron/
  case.json            大廳卡片的資料：代號、名稱、引子、技巧標籤，其他語言寫在 i18n.zh-cn、i18n.en
  case.js              劇本資料與遊戲內網站，所有版本共用
  case.zh-cn.js        简体中文劇本，結構與 case.js 相同
  case.en.js           英文劇本，結構與 case.js 相同
  web/game.js          這個案件在互動版裡的行為，透過 HOOKS 接上引擎（爆料照片、EXIF、陷阱、結案報告的答案）
  web/ui.zh.js         這個案件的介面文字（中文）
  web/ui.zh-cn.js      這個案件的介面文字（简体中文）
  web/ui.en.js         這個案件的介面文字（英文）
  web/sites.css        遊戲內網站的樣式
  web/assets/          遊戲用的 JPEG（爆料照片帶有刻意的 EXIF）
  art/                 圖片的 SVG 原稿
  solution.enc         加密的解答
  solution.zh-cn.enc   加密的简体中文解答，鑰匙相同
  solution.en.enc      加密的英文解答，鑰匙相同
  og.png、og.zh-cn.png、og.en.png
                       案件的社群分享預覽圖
  print/static.mjs     這個案件的靜態版，用 scripts/static-kit.mjs 組出頁面
  print/pdf.mjs        這個案件的 PDF 版版面，用 scripts/pdf-kit.mjs
  static.css           （選用）靜態版額外的樣式，接在 engine/static.css 後面
cases/02-blue-magpie/  結構相同；print/text.mjs 是靜態版與 PDF 版的文字
site/                  複製到網站最上層：icon、app icon、大廳的分享預覽圖與 web app manifest（其他語言的在 site/zh-cn/、site/en/）
scripts/
  build.mjs            建置網站
  analytics.html       clearnet 版的流量統計與送出前的過濾
  static-kit.mjs       靜態版共用的部分：頁面外框、對話、遊戲內網站、檔案、提示、結案報告
  pdf-kit.mjs          PDF 版共用的部分：樣式、封面、答題卡、提示、顛倒的解答、輸出 PDF
  lobby.mjs            產生大廳（委託板）
  feedback.mjs         產生建議與回饋頁
  case-data.mjs        在 Node 讀取 case.js
  meta.mjs             每一頁共用的 icon 與分享預覽標籤
  make_og.mjs          產生 PNG icon 與分享預覽圖
  sw.js                service worker 的原稿，建置時寫到網站最上層
  encrypt.mjs          加密解答
  decrypt.mjs          解密解答
  crypt.mjs            加密與解密共用的部分
  zhcn.py              正體中文轉简体中文，需要 `pip install opencc-python-reimplemented`
  make_images.py       PNG 轉 JPEG 並寫入 EXIF
tools/
  deploy-m6.sh         anoni.net 主機的自動部署
  systemd/             執行部署的單元與計時器
  chrome-bwrap.sh      用 bubblewrap 執行 Chromium 產生 PDF
  pdf/Dockerfile       上面那個 Chromium 的映像
  pdf/export-rootfs.sh 把映像匯出到主機上
  og/                  分享預覽圖的版型與 anoni.net logo
```

## 建置

需要 Node.js 18 以上，不需要安裝套件。

```sh
CASE_KEY=案件01的兇手全名 CASE_KEY_02=案件02的兇手全名 node scripts/build.mjs
```

輸出在 `dist/mystery/`，把整個資料夾放到網站的 `/mystery/` 底下即可。最上層是正體中文的大廳，`zh-cn/` 是简体中文版，`en/` 是英文版，每個案件在自己的代號底下，例如 `/mystery/night-heron/`。建置出來的頁面不會向其他網站發出請求，也不載入網路字型，唯一的例外是玩家在回饋頁按下送出時（見下方「建議與回饋」）。

`--target clearnet`、`--target onion` 與 `--target ipfs` 只給 anoni.net 部署用（見下方「anoni.net 的部署」），`--out <資料夾>` 可以改變輸出位置。

> [!IMPORTANT]
> 部署時一定要設定每個案件的鑰匙：案件 01 是 `CASE_KEY`，其他案件是 `CASE_KEY_<編號>`（例如 `CASE_KEY_02`）。靜態版的結局頁是一般的 HTML，建置時必須解開解答。缺了某個案件的鑰匙，那個案件就只建置互動版，大廳和互動版裡也不會出現靜態版與 PDF 的連結。靜態版的結局明文只會出現在部署出去的網站上，不會進 repo。

### PDF 版的建置

PDF 版需要 Chrome、Chromium 或 Brave 來輸出，建置時會自動尋找，也可以用 `CHROME_PATH` 指定。找不到瀏覽器時只會跳過 PDF，並留下可列印的 HTML 原稿。

正式發布的 PDF 請在安裝了 Noto Sans CJK 與 Noto Serif CJK 的環境建置（例如 Debian 或 Ubuntu 的 `fonts-noto-cjk`，正體用 TC、简体用 SC）。這兩套字型是 SIL OFL 授權，可以隨 PDF 嵌入散布，版面會優先使用它們。macOS 內建的蘋方等系統字型，授權不一定允許隨文件散布。建置腳本也會把 PDF 的 Creator 欄位設成中性的名稱，不寫入作業系統與瀏覽器版本。

### 放在 CDN 後面

CDN 的圖片最佳化（例如 Cloudflare Polish）會移除 JPEG 的 EXIF，爆料照片裡的線索也會跟著消失。放在 CDN 後面時，`/mystery/` 底下的回應要帶 `Cache-Control: no-transform`。

PDF 與 `static/files/raw/` 的原始檔寫不了 `noindex`，要由網站伺服器替它們加上 `X-Robots-Tag: noindex`，附在 PDF 最後的解答才不會出現在搜尋結果。

### 安裝成 app 與離線遊玩

網站可以安裝成 web app（Android 與電腦的 Chrome 會出現「安裝」，iPhone 用 Safari 的「加入主畫面」）。每種語言各一份 manifest，在 `site/manifest.webmanifest`、`site/zh-cn/manifest.webmanifest` 與 `site/en/manifest.webmanifest`，app icon 由 `scripts/make_og.mjs` 一起產生。

大廳與互動版會註冊 service worker（原稿 `scripts/sw.js`，建置時寫到網站最上層的 `sw.js`），把玩家目前語言的大廳、互動版與遊戲圖片存在裝置上，一種語言約 1 MB，沒有網路時照樣可以玩。網頁一律先問伺服器，新版本發布之後馬上看得到，離線時才用存下的副本。靜態版與 PDF 不存，前者是給不執行 JavaScript 的瀏覽器用的，後者本來就是下載檔。service worker 只在 anoni.net 與本機預覽註冊，Tor Browser 本來就關閉這個功能。

`sw.js` 的版本是它存的那些檔案的雜湊，內容沒變的部署不會讓玩家重新下載。放在 CDN 後面時，`sw.js` 與頁面不要讓 CDN 長時間快取，否則玩家要等快取過期才拿得到新版。

### anoni.net 的部署

anoni.net 的主機用 systemd timer 每 5 分鐘執行 `tools/deploy-m6.sh`，拉取 `main`、建置並切換到新版本，合併之後最慢約 5 分鐘上線。建置或檢查失敗時線上維持原本的版本。建置會執行 repo 與相依套件的程式碼，所以用專門的帳號 `sitebuild`（沒有 sudo 與 docker），能寫入的目錄與能連的網路限制在 `tools/systemd/` 的單元裡。腳本與單元不會自動更新，改了之後在主機上重新安裝：

```bash
sudo install -m 755 tools/deploy-m6.sh /opt/sitebuild/mystery-deploy.sh
sudo install -m 644 tools/systemd/* /etc/systemd/system/
sudo systemctl daemon-reload && sudo systemctl enable --now anoni-mystery-deploy.timer
```

鑰匙放在主機的 `/etc/anoni-mystery/case-key`（案件 01）與 `/etc/anoni-mystery/case-key-02`（案件 02），屬於 root，只開放 `sitebuild` 群組讀取（權限 640）。沒有案件 01 的鑰匙時不發布。案件 02 的鑰匙還沒放上去時照常發布，只是藍鵲事件先不提供靜態版與 PDF，放上去之後的下一輪會自動重建。

部署時建置三份：

- `--target clearnet` 給 `anoni.net/mystery/`，互動版、大廳與回饋頁會載入流量統計
- `--target onion` 給 onion 站，連到 anoni.net 的網址改成對應的 onion 位址，不載入流量統計
- `--target ipfs` 給 anoni.net 的 IPFS 鏡像，整個網站掛在閘道的根目錄。連到 anoni.net 的網址改成根目錄的相對路徑（`/docs/`、`/mystery/`），分享預覽的網址維持 `https://anoni.net/mystery/`，不載入流量統計。志工 pin 過的內容收不回來、也無法修正，所以這一份不讀鑰匙，只建置互動版，結局的明文不放上去。閘道在 Cloudflare 後面，`/mystery/` 的回應一樣要帶 `Cache-Control: no-transform`

主機上沒有安裝瀏覽器，PDF 版用 `tools/pdf/Dockerfile` 映像裡的 Chromium 產生（Debian 的 `chromium` 加上 `fonts-noto-cjk`）。維護者用 `tools/pdf/export-rootfs.sh` 把映像匯出到主機，`tools/chrome-bwrap.sh` 用 bubblewrap 執行它，透過 `CHROME_PATH` 接上 `scripts/pdf-kit.mjs`，沒有網路，也只看得到正在建置的目錄。Dockerfile 改了之後要再匯出一次，匯出之前不發布新版，線上維持原本的版本。

### 流量統計

clearnet 的互動版、大廳與回饋頁用 anoni.net 自架的 Umami 計算有多少人玩，不設 cookie，瀏覽器開啟 Do Not Track 或 Global Privacy Control 時不送出任何資料。送出之前先經過 `scripts/analytics.html` 的過濾，只送三種資料：

- 頁面瀏覽。網址只保留 `utm_` 開頭的四個參數，螢幕尺寸捨去到百位
- `case-start`：開場對話結束、開始調查
- `case-solved`：結案，附評等（`0` 到 `2`）

玩家選了誰、答了什麼、看了哪些提示都不會送出。onion 站、靜態版與不帶 `--target` 的建置都不做統計。新增事件時，要同時改 `scripts/analytics.html` 的 `EVENTS`，不在清單上的事件會被丟掉。案件編號的清單由 `scripts/build.mjs` 依 `cases/` 填入，新增案件時不必改。

### 建議與回饋

`/mystery/feedback/`（简体中文版 `/mystery/zh-cn/feedback/`，英文版 `/mystery/en/feedback/`）讓玩家寫下遊玩感想、新案件的點子、卡關的地方或遇到的錯誤，由 `scripts/feedback.mjs` 產生。入口在結案畫面、互動版的選單、委託板的「下一份委託」卡片與頁尾，靜態版的結局頁與 PDF 的封面寫了網址。

表單送到 anoni.net 自架的表單伺服器 `form.anoni.net`，onion 站送到對應的 onion 位址。只有按下送出時才會連線，不帶 cookie 與 Referer。表單只記下送出時所在的國家與瀏覽器種類，不記錄 IP 位址。從遊戲連過來時，網址會帶上案件編號、從哪裡連過來，結案之後還有評等，回饋頁只接受固定清單裡的值。玩家指認了誰、答了什麼都不會送出。

收到的回饋由 anoni.net 在內部整理，原文與聯絡方式不公開，卡關與錯誤會改寫成這個 repo 的 issue。問卷的 id 與選項的文字寫在 `scripts/feedback.mjs` 開頭，跟表單伺服器上的問卷一一對應，改字時要一起改。简体中文版沒有自己的問卷，畫面上顯示简体的選項，送出時用正體中文問卷的選項文字，再用語言欄位 `zh-CN` 區分。問卷沒有開放時，回饋頁會顯示暫時沒有開放。

## 解答與防暴雷

repo 裡不放解答明文。每個案件的解答以那個案件兇手的中文全名作為鑰匙加密成 `solution.enc`（简体中文版是 `solution.zh-cn.enc`，英文版是 `solution.en.enc`，鑰匙相同），遊戲頁面在玩家指認正確時才解得開。破了案的人自然取得鑰匙，可以參與修改，還沒破案的人逛 repo 也不會被暴雷。

這個做法只能防止不小心看到，嫌疑人只有幾位，把每個名字都試一次就能解開。

修改解答：

```sh
CASE_KEY=兇手全名 node scripts/decrypt.mjs cases/01-night-heron      # 產生 solution.html（已在 .gitignore）
# 編輯 cases/01-night-heron/solution.html
CASE_KEY=兇手全名 node scripts/encrypt.mjs cases/01-night-heron      # 寫回 solution.enc

CASE_KEY=兇手全名 node scripts/decrypt.mjs cases/01-night-heron en   # 英文解答：solution.en.html
CASE_KEY=兇手全名 node scripts/encrypt.mjs cases/01-night-heron en   # 寫回 solution.en.enc
CASE_KEY=兇手全名 node scripts/encrypt.mjs cases/01-night-heron zh-cn  # 寫回 solution.zh-cn.enc
```

其他案件換成它的資料夾，例如 `cases/02-blue-magpie`，`CASE_KEY` 填那個案件的鑰匙。

建置時若設定 `CASE_KEY`，會順便檢查鑰匙能否解開。請不要在 issue、PR 或 commit message 裡寫出兇手的名字。

## 重新產生圖片

`art/*.svg` 是原稿。把 `photo.svg` 輸出成 4080×3072、其他圖輸出成 1080×810 的 PNG，命名為 `art_<名稱>.png`，再執行：

```sh
pip install Pillow piexif
python3 scripts/make_images.py <PNG 所在資料夾> cases/01-night-heron
```

腳本只會在爆料照片寫入故事需要的 EXIF（Pixel 7a、時區 +09:00、沒有 GPS），社群照片則不帶任何拍攝資訊，模擬社群平台在上傳時清除中繼資料。

藍鵲事件的原稿是 `cases/02-blue-magpie/art/devices*.svg`，遊戲用的圖是輸出成 1080×1920 的 JPEG，放在同一個案件的 `web/assets/`。

### icon 與分享預覽圖

icon 的原稿是 `site/favicon.svg`，分享預覽圖照文件站的[社群分享卡](https://github.com/anoni-net/docs/blob/main/docs/VISUAL_GUIDE.md)版型，版面在 `tools/og/og.html`。改了 icon、版型，或案件 `case.json` 的標題、引言、簡介之後，重新產生 PNG：

```sh
node scripts/make_og.mjs --fonts <放 Noto Sans TC、Noto Sans SC 與 Public Sans 的資料夾>
```

需要 Chrome、Chromium 或 Brave。字型已經安裝在系統上的話可以省略 `--fonts`。產生的 PNG 直接進 repo，建置與部署都不需要執行這支腳本。新增案件時記得一起產生它的預覽圖。

## 延伸閱讀

- [anoni.net 文件庫：概念篇](https://anoni.net/docs/basics/)
- [記者情境：消息來源保護](https://anoni.net/docs/scenarios/journalist/)

## 授權

- 程式碼：`scripts/` 以及遊戲頁面中的 HTML、CSS、JavaScript 程式，以 [MIT](LICENSE) 授權。
- 內容：劇本、人物、對話、提示、解答與圖片，以 [CC BY 4.0](LICENSE-CONTENT) 授權。轉載或改編時請註明「anoni.net 匿名網路社群」並附上連結。

---

<a id="en"></a>

# privacy-mystery

[正體中文](#zh-tw) | **English**

A privacy mystery game: each case is a request for help, solved by finding the leaks in photos, emails, files and websites. It is maintained by [anoni.net](https://anoni.net/), a community based in Taiwan, and served at <https://anoni.net/mystery/en/> (Traditional Chinese at <https://anoni.net/mystery>, Simplified Chinese at <https://anoni.net/mystery/zh-cn/>).

> This README contains no spoilers.

## Cases

| No. | Case | Skills you will use |
|---|---|---|
| `01` | Night Heron | EXIF metadata, time zones, file names, photo backgrounds, writing style, anonymity sets |
| `02` | Blue Magpie | Email headers, lookalike domains, search ads, QR codes, linked devices, canary records |

All people, companies and events are fictional.

## Three editions

### Interactive edition

The default edition simulates an investigator's workstation with a browser, a terminal (you really do type `exiftool`), an image viewer and an evidence board. It needs JavaScript. Players who have never used a terminal can switch on the optional beginner help below it; doing so does not affect the rank.

For something harder, start from "Senior mode" in the lobby or turn it on in Fog's channel. Nothing sorts your clues, there are no hints, a wrong report doesn't say what's wrong, and three wrong reports end the case.

Long CSV files open in a table tool that filters by column and counts rows by group. The terminal also has `sort`, `uniq`, `cut`, `wc`, `head`, `tail` and pipes (`|`); either way finds the same things.

On a phone it becomes an app that shows one screen at a time, with a back button at the top and a tab bar at the bottom. The terminal defaults to a command builder: tap a command and its files to compose a line, or switch to typing.

### Static edition

At `static/` under each case, for example `/mystery/en/night-heron/static/`, built from HTML and CSS only (no JavaScript, no SVG) for people using Tor Browser's "Safest" security level. It has the same content as the interactive edition: each choice in a conversation is its own page, terminal commands show their output when opened, and the files can be downloaded as originals. Anything the interactive edition unlocks along the way (such as the data protection officer's records in Blue Magpie) is there from the start. The interactive page points players here when JavaScript is unavailable. Search engines list only the static edition's front page. The pages with clues, hints and endings carry `noindex`, so nobody who hasn't played yet sees an answer in search results. Don't block `/mystery/` in robots.txt: search engines would then never read the `noindex`.

### PDF edition

At the PDF under each case, for example `/mystery/en/night-heron/night-heron.pdf`, an A4 case file to play offline or on paper. The solution is at the back behind a black "stop" page, printed small, light grey and upside down so that leafing through the file does not give it away. The interactive edition's menu, the static edition's front page and the "JavaScript needed" notice all link to it.

The leaked photo, `PXL_20260914_144712345.jpg`, is a real JPEG with deliberately written EXIF, so you can download it and inspect it with your own tools.

## English edition

The English lobby is at `/mystery/en/` and the cases at `/mystery/en/night-heron/` and `/mystery/en/blue-magpie/`, with the same interactive, `static/` and PDF editions and links between every language. The stories stay in Taiwan and the names are romanised. In the Night Heron case, the memo in the leaked photo stays in Chinese (you do not need to read it to solve the case), and the writing-style clue uses English habits instead: British or American spelling, the style of quotation marks and a fixed sign-off.

## Simplified Chinese edition

The Simplified Chinese edition is at `/mystery/zh-cn/`, the same path as the [anoni.net docs](https://anoni.net/docs/zh-cn/) in Simplified Chinese, with all three editions. `scripts/zhcn.py` converts the Traditional Chinese text (OpenCC's `tw2sp`, then fixes for wording it gets wrong, such as 「中繼資料」 to 「元数据」 and 「指令」 to 「命令」), and the result is proofread by hand. The story still takes place in Taiwan. In Blue Magpie, linking a device to a messaging app becomes 「关联设备」 (「链接」 is kept for web links), and the linked-devices screenshot is redrawn in Simplified Chinese (`art/devices.zh-cn.svg`).

The Traditional Chinese writing-style clue includes the choice between 台 and 臺, which Simplified Chinese writes the same way. The Simplified edition relies on the spacing between Chinese and English, full-width or half-width punctuation, and whether the sign-off 「以上。」 ends with a full stop instead, and its hints and solution say so. The suspects' `PEOPLE[].key` in `case.zh-cn.js` stays in Traditional Chinese: it is the solution's key and where the save keeps marks and notes, shared by every language.

All languages share one save, so a player who switches language halfway through sees the conversation and the evidence board in the new language.

## Lobby

`/mystery/` is the case board of the Mistport Privacy Aid, with one folder per case and a "coming soon" card. The lobby uses only HTML and CSS and works without JavaScript. With JavaScript it reads the player's progress from the browser and stamps each folder "investigating" or "closed" with the rank (status and rank only, never names or answers).

To add a case, put a `case.json` in `cases/<number>-<slug>/` and it appears in the lobby. Once the case has a `web/game.js`, the build makes its interactive edition from the shared engine.

## Layout

```
engine/
  index.src.html       the interactive engine every case shares: windows, chat, browser, files, images, terminal, evidence board, report
  static.css           the static edition's styles, shared by every case
  ui.zh.js, ui.zh-cn.js, ui.en.js
                       the engine's interface text; each case's goes on top
cases/01-night-heron/
  case.json            lobby card: slug, title, hook and skills; other languages under i18n.zh-cn and i18n.en
  case.js              story data and in-game sites, shared by every edition
  case.zh-cn.js        Simplified Chinese story data, same structure as case.js
  case.en.js           English story data, same structure as case.js
  web/game.js          how this case behaves in the interactive edition, plugged into the engine through HOOKS (leaked photo, EXIF, trap, report answers)
  web/ui.zh.js         this case's interface text, Chinese
  web/ui.zh-cn.js      this case's interface text, Simplified Chinese
  web/ui.en.js         this case's interface text, English
  web/sites.css        styles for the in-game sites
  web/assets/          JPEGs used in the game (the leaked photo carries crafted EXIF)
  art/                 SVG sources for the images
  solution.enc         encrypted solution
  solution.zh-cn.enc   encrypted Simplified Chinese solution, same key
  solution.en.enc      encrypted English solution, same key
  og.png, og.zh-cn.png, og.en.png
                       the case's social preview images
  print/static.mjs     this case's static edition, built with scripts/static-kit.mjs
  print/pdf.mjs        this case's PDF layout, with scripts/pdf-kit.mjs
  static.css           (optional) extra static-edition styles, after engine/static.css
cases/02-blue-magpie/  same layout; print/text.mjs holds the static and PDF text
site/                  copied to the top of the site: icons, app icons, the lobby's preview images and the web app manifest (other languages in site/zh-cn/ and site/en/)
scripts/
  build.mjs            build the site
  analytics.html       analytics for the clearnet build and the filter everything passes through
  static-kit.mjs       what every static edition shares: page shell, conversations, in-game sites, files, hints, case report
  pdf-kit.mjs          what every PDF shares: styles, cover, answer sheet, hints, upside-down solution, printing
  lobby.mjs            generate the lobby (case board)
  feedback.mjs         generate the feedback page
  case-data.mjs        load case.js in Node
  meta.mjs             icon and preview tags shared by every page
  make_og.mjs          draw the PNG icons and the preview images
  sw.js                service worker source, written to the top of the site by the build
  encrypt.mjs          encrypt a solution
  decrypt.mjs          decrypt a solution
  crypt.mjs            shared by encrypt and decrypt
  zhcn.py              Traditional to Simplified Chinese; needs `pip install opencc-python-reimplemented`
  make_images.py       convert PNG to JPEG and write EXIF
tools/
  deploy-m6.sh         automatic deployment on the anoni.net server
  systemd/             the unit and timer that run the deployment
  chrome-bwrap.sh      run Chromium in bubblewrap to print the PDF
  pdf/Dockerfile       image that Chromium comes from
  pdf/export-rootfs.sh export the image to the server
  og/                  preview image layout and the anoni.net logo
```

## Building

Requires Node.js 18 or later, with no packages to install.

```sh
CASE_KEY=<case 01 culprit's full name> CASE_KEY_02=<case 02 culprit's full name> node scripts/build.mjs
```

The output goes to `dist/mystery/`; put the whole folder under `/mystery/` on a web server. The top level is the Traditional Chinese lobby, `zh-cn/` is the Simplified Chinese edition, `en/` is the English edition, and each case lives under its slug, for example `/mystery/night-heron/`. The pages make no requests to other sites and load no web fonts, except when a player presses submit on the feedback page (see "Feedback" below).

`--target clearnet`, `--target onion` and `--target ipfs` are for the anoni.net deployment only (see "Deployment on anoni.net" below), and `--out <dir>` changes the output directory.

> [!IMPORTANT]
> Always set every case's key when deploying: `CASE_KEY` for case 01 and `CASE_KEY_<number>` for the others (such as `CASE_KEY_02`). The static edition's ending is plain HTML, so the build has to decrypt the solution. A case whose key is missing is built as the interactive edition only, and neither the lobby nor the interactive page links to its static edition or PDF. The decrypted ending only ever appears on the deployed site and is never committed.

### Building the PDF

The PDF edition is printed by Chrome, Chromium or Brave. The build finds one automatically, or you can set `CHROME_PATH`. Without a browser it skips the PDF and leaves the printable HTML source.

Build release PDFs where Noto Sans CJK and Noto Serif CJK are installed (for example `fonts-noto-cjk` on Debian or Ubuntu; TC for Traditional, SC for Simplified Chinese). Both are under the SIL OFL, which allows embedding them in a distributed PDF, and the layout prefers them. System fonts such as PingFang on macOS may not be licensed for distribution in documents. The build also sets the PDF's Creator field to a neutral name, leaving out the operating system and browser version.

### Serving behind a CDN

Image optimisation on a CDN (Cloudflare Polish, for example) strips EXIF from JPEGs, and the clues in the leaked photo go with it. Behind a CDN, serve everything under `/mystery/` with `Cache-Control: no-transform`.

The PDFs and the original files in `static/files/raw/` can't carry a `noindex` of their own. Have the web server send `X-Robots-Tag: noindex` with them, or the solution at the back of each PDF can turn up in search results.

### Installing as an app and playing offline

The site can be installed as a web app (Chrome on Android and desktop offers "Install"; on an iPhone, use "Add to Home Screen" in Safari). Each language has its own manifest, `site/manifest.webmanifest`, `site/zh-cn/manifest.webmanifest` and `site/en/manifest.webmanifest`, and `scripts/make_og.mjs` draws the app icons with the others.

The lobby and the interactive edition register a service worker (source in `scripts/sw.js`, written to `sw.js` at the top of the site by the build). It keeps the lobby, the interactive edition and the game's images for the player's language on the device, about 1 MB per language, so the case can be played without a connection. Pages are always fetched from the server first, so a new release shows up straight away, and the stored copy is used only offline. The static edition and the PDFs are not stored: the first is for browsers that do not run JavaScript, and the second is a download anyway. The service worker registers only on anoni.net and local previews; Tor Browser turns service workers off in any case.

The version of `sw.js` is a hash of the files it stores, so a deployment that changes none of them does not make players download anything again. Behind a CDN, do not let the CDN cache `sw.js` or the pages for long, or players only get a new release once that cache expires.

### Deployment on anoni.net

A systemd timer on the anoni.net server runs `tools/deploy-m6.sh` every 5 minutes: it pulls `main`, builds and switches to the new release, so a merge is live within about 5 minutes. If the build or its checks fail, the live site stays on the previous release. A build runs code from the repository and its dependencies, so it runs as an account of its own, `sitebuild`, without sudo or Docker; the unit in `tools/systemd/` limits the directories it can write to and the network it can reach. The script and the units are not updated automatically. After changing them, install them on the server again:

```bash
sudo install -m 755 tools/deploy-m6.sh /opt/sitebuild/mystery-deploy.sh
sudo install -m 644 tools/systemd/* /etc/systemd/system/
sudo systemctl daemon-reload && sudo systemctl enable --now anoni-mystery-deploy.timer
```

The keys live on the server in `/etc/anoni-mystery/case-key` (case 01) and `/etc/anoni-mystery/case-key-02` (case 02), owned by root and readable by the `sitebuild` group only (mode 640). Without case 01's key nothing is published. Until case 02's key is in place, releases go out as usual but Blue Magpie has no static edition or PDF; the next run after the key appears rebuilds with them.

The deployment builds three times:

- `--target clearnet` for `anoni.net/mystery/`, where the interactive edition, the lobby and the feedback page load analytics
- `--target onion` for the onion site, with links to anoni.net rewritten to the matching onion addresses and no analytics
- `--target ipfs` for anoni.net's IPFS mirror, which mounts the whole site at the gateway's root: links to anoni.net become root-relative (`/docs/`, `/mystery/`), the social preview URLs stay on `https://anoni.net/mystery/`, and there are no analytics. This build ignores the keys and has the interactive editions only, because what volunteers pin can't be taken back or corrected, so the plain-text endings stay off it. The gateway sits behind Cloudflare, so `/mystery/` there needs `Cache-Control: no-transform` too

The server has no browser installed, so the PDF is printed by Chromium from the image built by `tools/pdf/Dockerfile` (Debian's `chromium` plus `fonts-noto-cjk`). A maintainer exports the image to the server with `tools/pdf/export-rootfs.sh`, and `tools/chrome-bwrap.sh` runs it in bubblewrap and connects it to `scripts/pdf-kit.mjs` through `CHROME_PATH`, with no network and with only the directory being built in sight. After the Dockerfile changes, export it again; until then nothing new is published and the live site stays as it is.

### Analytics

The clearnet interactive edition, lobby and feedback page count players with anoni.net's self-hosted Umami. It sets no cookies and sends nothing when the browser has Do Not Track or Global Privacy Control turned on. Everything passes through a filter in `scripts/analytics.html`, which lets three kinds of data through:

- Page views, with the query reduced to the four `utm_` parameters and the screen size rounded down to the hundred
- `case-start`, when the opening conversation ends and the investigation begins
- `case-solved`, when the case is closed, with the rank (`0` to `2`)

Who a player accused, what they answered and which hints they read are never sent. The onion site, the static edition and builds without `--target` have no analytics. A new event must also be added to `EVENTS` in `scripts/analytics.html`, or it is dropped. The list of case numbers is filled in from `cases/` by `scripts/build.mjs`, so a new case needs no change there.

### Feedback

`/mystery/feedback/` (Simplified Chinese at `/mystery/zh-cn/feedback/`, English at `/mystery/en/feedback/`) lets players say how the case went, suggest a new case, or tell us where they got stuck or what went wrong. It is generated by `scripts/feedback.mjs`. It is linked from the solved screen, the interactive edition's menu, the lobby's "next case" card and footer, and its address is printed on the static edition's ending and the PDF's cover.

The form posts to anoni.net's self-hosted form server at `form.anoni.net`, or its onion address on the onion site. It connects only when the player presses submit, and sends no cookies and no Referer. The form records the country and browser type of each submission, not the IP address. When the player comes from the game, the link carries the case number, where they came from and, once the case is closed, the rank; the page accepts only values from fixed lists. Who the player accused and what they answered are never sent.

anoni.net sorts the feedback internally. The original text and contact details stay private, and problems players run into are rewritten as issues in this repository. The survey ids and the option labels at the top of `scripts/feedback.mjs` match the surveys on the form server, so change them together. The Simplified Chinese page has no survey of its own: it shows Simplified labels but sends the Traditional Chinese survey's labels, with the language field set to `zh-CN`. When a survey is closed, the page says so.

## Solutions and spoilers

The repository holds no plaintext solutions. Each case's solution is encrypted with that case's culprit's full Chinese name as the key into `solution.enc` (`solution.zh-cn.enc` for Simplified Chinese and `solution.en.enc` for English, with the same key), and the game decrypts it only when a player names the right person. Anyone who has solved the case therefore has the key and can help edit the solution, while people browsing the repository before solving it are not spoiled.

This only prevents accidental spoilers: there are few suspects, and trying every name opens it.

Editing a solution:

```sh
CASE_KEY=<culprit's full name> node scripts/decrypt.mjs cases/01-night-heron      # writes solution.html (in .gitignore)
# edit cases/01-night-heron/solution.html
CASE_KEY=<culprit's full name> node scripts/encrypt.mjs cases/01-night-heron      # writes solution.enc

CASE_KEY=<culprit's full name> node scripts/decrypt.mjs cases/01-night-heron en   # English: solution.en.html
CASE_KEY=<culprit's full name> node scripts/encrypt.mjs cases/01-night-heron en   # writes solution.en.enc
CASE_KEY=<culprit's full name> node scripts/encrypt.mjs cases/01-night-heron zh-cn  # writes solution.zh-cn.enc
```

For another case, use its folder, such as `cases/02-blue-magpie`, with that case's key as `CASE_KEY`.

When `CASE_KEY` is set, the build also checks that the key opens the solution. Please keep the culprit's name out of issues, pull requests and commit messages.

## Regenerating images

`art/*.svg` are the sources. Export `photo.svg` as a 4080×3072 PNG and the others as 1080×810 PNGs, name them `art_<name>.png`, then run:

```sh
pip install Pillow piexif
python3 scripts/make_images.py <folder with the PNGs> cases/01-night-heron
```

The script writes the EXIF the story needs into the leaked photo only (Pixel 7a, time zone +09:00, no GPS). The social media photos carry no camera data, as social platforms strip metadata on upload.

The Blue Magpie sources are `cases/02-blue-magpie/art/devices*.svg`. The game uses them exported as 1080×1920 JPEGs in that case's `web/assets/`.

### Icons and preview images

The icon's source is `site/favicon.svg`. The preview images follow the docs site's [share card](https://github.com/anoni-net/docs/blob/main/docs/VISUAL_GUIDE.md) layout (in Chinese), set in `tools/og/og.html`. After changing the icon, the layout, or a case's title, hook or summary in `case.json`, regenerate the PNGs:

```sh
node scripts/make_og.mjs --fonts <folder with Noto Sans TC, Noto Sans SC and Public Sans>
```

It needs Chrome, Chromium or Brave, and `--fonts` can be left out when the fonts are installed. The PNGs are committed, so neither the build nor the deployment runs this script. A new case needs its preview images generated too.

## Further reading

- [anoni.net docs: the basics](https://anoni.net/docs/en/basics/)
- [Scenario for journalists: protecting sources](https://anoni.net/docs/en/scenarios/journalist/)

## License

- Code, meaning `scripts/` and the HTML, CSS and JavaScript in the game pages, is licensed under [MIT](LICENSE).
- Content, meaning the story, characters, dialogue, hints, solutions and images, is licensed under [CC BY 4.0](LICENSE-CONTENT). When you republish or adapt it, please credit "anoni.net" with a link.
