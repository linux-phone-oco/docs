#!/bin/sh
# One run of the example procedure against a real ntfy server on 127.0.0.1; all topics local, no token.
set -eu
D=$1; SRC=$2; NTFY=$3; PORT=18471
rm -rf "$D"; mkdir -p "$D/phone/bin" "$D/cache"
U=lpoco-ntfy-proof-$$
systemd-run --user --collect --unit "$U" -p RuntimeMaxSec=600 -- "$NTFY/bin/ntfy" serve \
  --listen-http "127.0.0.1:$PORT" --base-url "http://127.0.0.1:$PORT" \
  --cache-file "$D/cache/cache.db" --attachment-cache-dir "" --config /dev/null >/dev/null 2>&1
trap 'systemctl --user stop "$U" 2>/dev/null || true' EXIT
i=0; until curl -sf "http://127.0.0.1:$PORT/v1/health" >"$D/health.json"; do i=$((i+1)); [ $i -lt 50 ]; sleep 0.2; done
printf '[device]\ncodename = "xiaomi-surya"\n' >"$D/device.toml"
sed "s|^//! lpoco-attended = { git.*|//! lpoco-attended = { path = \"$SRC/attended\" }|" "$SRC/attended/examples/attended.rs" >"$D/attended.rs"
grep -q 'path = ' "$D/attended.rs"
printf '#!/bin/sh\necho 6.1.0-pmicwdt\n' >"$D/phone/bin/uname"
printf "#!/bin/sh\necho 'pmicwdt 16384 0'\n" >"$D/phone/bin/lsmod"
printf '#!/bin/sh\nPATH=%s:$PATH exec sh -s\n' "$D/phone/bin" >"$D/devlab"
chmod +x "$D/devlab" "$D/phone/bin/uname" "$D/phone/bin/lsmod"
printf 'server: http://127.0.0.1:%s\ntopic: proof-author\nreply_topic: proof-reply\n' "$PORT" >"$D/notify"; chmod 600 "$D/notify"
cd "$D"
LPOCO_ATTENDED_NOTIFY="$D/notify" LPOCO_ATTENDED_DEVLAB="$D/devlab" LPOCO_ATTENDED_PROMPT_DIR="$D/prompts" \
  LPOCO_ATTENDED_ANSWER_LIMIT=120 timeout -k 10s 400s rust-script "$D/attended.rs" --log "$D/run.log" \
  </dev/null >"$D/stdout.txt" 2>"$D/stderr.txt" &
RUN=$!
i=0; until grep -q '^id: ' "$D/prompts/xiaomi-surya/prompt" 2>/dev/null; do i=$((i+1)); [ $i -lt 3000 ]; kill -0 $RUN; sleep 0.1; done
ID=$(sed -n 's/^id: //p' "$D/prompts/xiaomi-surya/prompt"); echo "prompt id: $ID"
cp "$D/prompts/xiaomi-surya/prompt" "$D/prompt.txt"
sleep 2
curl -sS "http://127.0.0.1:$PORT/proof-author/json?poll=1&since=all" >"$D/published.jsonl"
curl -sS -d "0-0 a blank screen" "http://127.0.0.1:$PORT/proof-reply" >"$D/reply-other.json"
sleep 8
kill -0 $RUN && echo "still waiting after the reply for another id"
# what the phone's button does: POST the body the Actions header names
curl -sS -d "$ID ok" "http://127.0.0.1:$PORT/proof-reply" >"$D/reply-own.json"
set +e; wait $RUN; echo "run exit: $?"
curl -sS "http://127.0.0.1:$PORT/proof-reply/json?poll=1&since=all" >"$D/replies.jsonl"
curl -sS "http://127.0.0.1:$PORT/proof-author/json?poll=1&since=all" | wc -l | sed 's/^/publishes on the topic: /'
