#!/data/data/com.termux/files/usr/bin/bash
# RTX Helper installer — Termux এ একবার চালালেই সব সেটআপ হয়ে যাবে
main() {
G='\033[1;32m'; Y='\033[1;33m'; N='\033[0m'
say(){ printf "\n${G}▶ %s${N}\n" "$*"; }
warn(){ printf "${Y}! %s${N}\n" "$*"; }
REPO="https://raw.githubusercontent.com/piyal2545/rtx-helper/main"
DIR="$HOME/.rtxhelper"
SRC="$(cd "$(dirname "$0")" 2>/dev/null && pwd)"
export DEBIAN_FRONTEND=noninteractive

say "ধাপ ১/৪: Termux আপডেট হচ্ছে (কয়েক মিনিট লাগতে পারে)"
pkg update -y -o Dpkg::Options::="--force-confold"
pkg upgrade -y -o Dpkg::Options::="--force-confold"

say "ধাপ ২/৪: দরকারি প্যাকেজ ইনস্টল হচ্ছে"
pkg install -y python unzip curl termux-tools

say "ধাপ ৩/৪: RTX Helper ইনস্টল হচ্ছে"
mkdir -p "$DIR/web"
if [ -f "$SRC/index.html" ]; then
  cp "$SRC/index.html" "$DIR/web/index.html"
elif ! curl -fsSL "$REPO/index.html" -o "$DIR/web/index.html"; then
  warn "ডাউনলোড ব্যর্থ। ইন্টারনেট ঠিক আছে কিনা দেখে আবার চালান।"; return 1
fi
cat > "$PREFIX/bin/rtxhelper" <<'EOL'
#!/data/data/com.termux/files/usr/bin/bash
PORT=8765
if ! (echo > /dev/tcp/127.0.0.1/$PORT) 2>/dev/null; then
  (cd "$HOME/.rtxhelper/web" && nohup python3 -m http.server $PORT --bind 127.0.0.1 >/dev/null 2>&1 &)
  sleep 1
fi
termux-open-url "http://127.0.0.1:$PORT" 2>/dev/null || echo "ব্রাউজারে খুলুন: http://127.0.0.1:$PORT"
EOL
chmod +x "$PREFIX/bin/rtxhelper"

say "ধাপ ৪/৪: rish সেটআপ হচ্ছে"
setup_rish(){
  rm -rf "$DIR/tmp"; mkdir -p "$DIR/tmp"
  if [ -f "$SRC/rish" ] && [ -f "$SRC/rish_shizuku.dex" ]; then
    cp "$SRC/rish" "$SRC/rish_shizuku.dex" "$DIR/tmp/"
  else
    APK=$(pm path moe.shizuku.privileged.api 2>/dev/null | head -1 | cut -d: -f2)
    [ -z "$APK" ] && return 1
    unzip -oq "$APK" '*rish*' -d "$DIR/tmp" 2>/dev/null || return 1
    R=$(find "$DIR/tmp" -type f -name rish | head -1)
    D=$(find "$DIR/tmp" -type f -name rish_shizuku.dex | head -1)
    { [ -z "$R" ] || [ -z "$D" ]; } && return 1
    cp "$R" "$DIR/rish.new"; cp "$D" "$DIR/dex.new"
    rm -rf "$DIR/tmp"; mkdir -p "$DIR/tmp"
    mv "$DIR/rish.new" "$DIR/tmp/rish"; mv "$DIR/dex.new" "$DIR/tmp/rish_shizuku.dex"
  fi
  rm -f "$DIR/rish" "$DIR/rish_shizuku.dex"
  mv "$DIR/tmp/rish" "$DIR/rish"; mv "$DIR/tmp/rish_shizuku.dex" "$DIR/rish_shizuku.dex"
  rm -rf "$DIR/tmp"
  sed -i 's/"PKG"/"com.termux"/' "$DIR/rish"
  chmod 700 "$DIR/rish"; chmod 400 "$DIR/rish_shizuku.dex"
  printf '#!/data/data/com.termux/files/usr/bin/bash\nexec "%s/rish" "$@"\n' "$DIR" > "$PREFIX/bin/rish"
  chmod +x "$PREFIX/bin/rish"
}
if setup_rish; then
  printf "${G}✔ rish তৈরি হয়েছে${N}\n"
else
  warn "rish বসানো যায়নি। Shizuku অ্যাপ ইনস্টল করে এই কমান্ড আবার চালান।"
fi
printf "\n${G}✔ সব শেষ!${N} এখন Termux-এ লিখুন:\n\n    rtxhelper\n\n"
}
main "$@"
