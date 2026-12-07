# Sending a kernel series: the author's one command

Set up with the author on 2026-11-29/30. His decisions:
2026-11-29-established-python-tools-b4-patatt, 2026-11-29-real-name-not-hidden-from-github and
2026-11-29-kernel-send-identity-and-brain-key (`tad q decided`). No secret is written here: no passphrase,
salt or private key. They stay with him, on paper, or in files that only he can read.

## What is set up

| Piece | Where | State |
|---|---|---|
| Send clone | `~/kernel-send` (clone of linux-phone-oco/linux, depth 50, fetches every branch) | push disabled (`pushurl = no-push-send-clone-only`). Local config: his name, `grenudi@gmail.com` |
| Signing key | OpenPGP `BE108B810C249539A73700B0B81624403236590D`, ed25519. Identity key expires 2028-11-28 | `user.signingKey` and `patatt.signingkey = openpgp:BE10…590D`, `patatt.selector = default` (send clone only) |
| On the lab machine | gpg holds only the signing subkey `253706E0A9839D12` (`gpg -K` shows `sec#`) | the identity key is rebuilt from his memory when needed (below) |
| Public key | keys.openpgp.org, email verified; `~/signing-tools/public-BE108B81.asc` | |
| Revocation certificate | `~/signing-tools/revoke-BE108B81.asc` (mode 600), and his USB stick | private: it can cancel the key |
| Key rebuild tool | `~/signing-tools/passphrase2pgp-1.3.0/` (binary plus Go module sources; rebuilt offline 2026-11-30), and his USB stick | |
| His procedure | `~/signing-tools/kernel-signing.sh check\|setup\|restore\|extend\|certify`, `kernel-signing-revoke.sh` (revoke the whole identity for good if the words are compromised) (asks before each step; builds the tool from git or the offline copy) and `passphrase2pgp-algorithm.md` (the derivation, with check values), also in his KeePass | no secret in either |
| Sending | b4 0.15.2, patatt 0.8.0 (distro packages). `b4.send-endpoint-web = https://lkml.kernel.org/_b4_submit` | web auth verified for grenudi@gmail.com 2026-11-30 |

Proven on 2026-11-30:
- `patatt sign | patatt validate` gives PASS for grenudi@gmail.com.
- `b4 send --reflect` through the endpoint delivered a test patch to his own inbox only.
- The identity key re-derived from the passphrase gives the same Key ID (`passphrase2pgp -c`).

## The agents' part, before each send

In `~/kernel-send`, on a `b4/ITEM` branch made with `b4 prep -n ITEM -f BASE` from the topic branch:

1. **Author and sign-off.** Every commit is re-authored to him and signed off. This uses the clone's local
   identity: `git rebase --exec 'git commit --amend --no-edit --reset-author -s' BASE`.
2. **Cover letter.** `b4 prep --edit-cover`. It says what the series does, how it was tested, which tree takes which
   patch, and that an AI assistant was used (submitting-patches/generated-content).
3. **Recipients.** `b4 prep --auto-to-cc`, which runs `get_maintainer.pl`. Read the result against the SEND-NOTES.
4. **Checks.** `b4 prep --check` (checkpatch --strict). Also `lpoco-bringup dt-check binding|dtbs` for dt patches,
   and a W=1 build. Each must be clean, apart from what SEND-NOTES explains.
5. **Look.** `git format-patch --cover-letter -o DIR BASE..` of the b4 branch (agents may not run any `b4 send`, not even `-o`), then read every message: From, Signed-off-by, To/Cc, `base-commit:`, `change-id:`.
6. **His dry run.** He runs `b4 send --reflect`, so the series reaches only his inbox.
7. **The record.** The SEND-NOTES of the item name the branch and the command. After the send, record the
   message-id and lore link with `ikb upstream-state`.

Agents run b4 and patatt for everything except sending: `prep`, `prep --check`, `prep --auto-to-cc`, `trailers`,
`am`, `shazam`, `diff`, `mbox`. The guard refuses `b4 send` with any options, `b4 ty -S` and `b4 pr -s` (ideal-agent
0.3.72, decision 2026-11-30-b4-patatt-for-agents-never-send, on the author's word: "yes, allow b4 and patatt for
agents, never b4 send"). He sends.

## His part

```
cd ~/kernel-send && git switch b4/ITEM && b4 send
```

b4 shows the recipients and asks for Enter. The pinentry popup asks for his everyday passphrase, which signs
the series. Afterwards b4 tags the sent version and moves the branch to vN+1.

## Fallback: Gmail through git send-email

When the endpoint is down, or the list is not kernel.org's (sxmo: `~/sxmo-send`), use git send-email (Perl)
with the same patches:

```
git -c sendemail.smtpServer=smtp.gmail.com -c sendemail.smtpServerPort=587 \
  -c sendemail.smtpEncryption=tls -c sendemail.smtpUser=grenudi@gmail.com \
  send-email --from='Vladimir Kanishchev <grenudi@gmail.com>' --suppress-cc=misc-by \
  --to=... --cc=... DIR/*.eml
```

The `-c` options go before `send-email`; git refuses them after it. `--from` is explicit because agent
shells set `GIT_AUTHOR_*`, and a dry run without it showed a wrong From. `--suppress-cc=misc-by` stops
his own Tested-by/Reviewed-by lines from cc'ing him. Gmail asks for an app password, and he types it at the
prompt. Keep the `sendemail.*` settings out of `~/kernel-send`'s config: b4 prefers SMTP whenever a
`sendemail` section is present.

## Replies (Tested-by, Reviewed-by) to others' threads

A reply is not a series, so it goes by git send-email, not `b4 send`. Agents prepare one file per thread in
`~/kernel-send/replies/NAME.eml`: From his identity, To the series' author, Cc the thread's lists and
maintainers, `Subject: Re: <the cover letter's subject>`, and `In-Reply-To:` and `References:` naming the
cover letter's message-id. The body is the trailer and only what the phone run showed. Its upstream item stays
`draft` until he sends it. He dry-runs, then sends, each file on its own:

```
cd ~/kernel-send/replies && git -c sendemail.smtpServer=smtp.gmail.com -c sendemail.smtpServerPort=587 \
  -c sendemail.smtpEncryption=tls -c sendemail.smtpUser=grenudi@gmail.com \
  send-email --from='Vladimir Kanishchev <grenudi@gmail.com>' --suppress-cc=misc-by --dry-run NAME.eml
```

Then the same without `--dry-run`. The To, Cc and In-Reply-To come from the file's headers. Afterwards the
item is recorded sent with its date: `ikb upstream-state --id ITEM --state sent --sent-on DATE`.

**Every send command given to him is dry-run first, and its `RCPT` lines are read**: they must name exactly
the recipients meant, nobody else.

**A self-test copy to himself** must strip the file's To: and Cc: headers first. git send-email always adds
the file's To: header, and `--suppress-cc` drops only Cc. On 2026-11-30 a self-test with `--to=self
--suppress-cc=all` on the unstripped icc-rpm reply reached Konrad Dybcio privately. Strip, then send:

```
sed '/^To:/d;/^Cc:/,/^[A-Z][a-zA-Z-]*:/{/^Cc:/d;/^[[:space:]]/d}' NAME.eml > /tmp/self.eml
git -c sendemail.smtpServer=smtp.gmail.com -c sendemail.smtpServerPort=587 \
  -c sendemail.smtpEncryption=tls -c sendemail.smtpUser=grenudi@gmail.com \
  send-email --from='Vladimir Kanishchev <grenudi@gmail.com>' --to=grenudi@gmail.com \
  --suppress-cc=all --dry-run /tmp/self.eml
```

Its dry run must show one `RCPT`: him. Then he sends it without `--dry-run`. The Gmail path was proven
on 2026-11-30 (250).

## Keeping the identity alive

- **Rebuild the identity key** when it is needed (to extend expiry, or to replace a subkey):
  `passphrase2pgp -v -u SALT -t EPOCH --protect=2 | gpg --import`. He types the 8 words and the salt; the Key ID
  must read BE10…590D. Afterwards delete the identity key's file from `~/.gnupg/private-keys-v1.d/` again (find it
  with `gpg -K --with-keygrip`).
- **Expiry:** before 2028-11-28, rebuild the identity key, then run
  `gpg --quick-set-expire BE10…590D 2y` and `gpg --quick-set-expire BE10…590D 2y '*'`. Re-upload the
  public key to keys.openpgp.org.
- **Lost laptop or token:** rebuild the identity key, revoke that subkey (`gpg --edit-key`, `revkey`), add a new
  one (`gpg --quick-add-key FPR ed25519 sign 2y`), and re-upload the public key. The endpoint ties its
  authorization to the key, so set a new `patatt.selector` (e.g. the date) and run `b4 send --web-auth-new`
  again.
- **A Nitrokey 3C NFC later** (OpenPGP; not the FIDO-only Yubico Security Key): move the signing subkey to it
  with `gpg --edit-key`, `keytocard`. The identity does not change.
- **Certify another key** (a package repository key, e.g. one `conveyor init-repo` makes):
  `bash ~/signing-tools/kernel-signing.sh certify FINGERPRINT FILE.asc`. It rebuilds the identity key from the words,
  and refuses unless it is BE10…590D. It checks that FILE holds FINGERPRINT, runs `gpg --quick-sign-key`, writes the
  key back over FILE, and stops unless `--check-sigs` shows a good certification from B81624403236590D. Then it
  removes the identity key again, and an exit trap removes it on any stop. The signing subkey stays, and `gpg -K`
  must show `sec#`. Tested end to end on 2026-12-07 with a throwaway keyring and test words. Wrong words, and a file
  holding another key, both stop it with the identity key off disk.
- **New email or name:** `gpg --quick-add-uid`, re-upload the public key, and verify the new address with
  keys.openpgp.org and with the endpoint (`--web-auth-new`). The kernel's `.mailmap` joins the old and new
  identity.
