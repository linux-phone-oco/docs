# The reply posted on jmpsec/osctrl#1294 (2026-12-22)

Posted by grenudi on 2026-12-22 at 01:56 UTC, as [issuecomment-7933679636](https://github.com/jmpsec/osctrl/issues/1294#issuecomment-7933679636), answering javuto's questions of 2026-12-20 on his Arch packages (#1319). The author chose this short reply over draft 6; the text below is the comment as GitHub returns it. The research behind it: [research/osctrl-upstream-packaging/2026-12-21](../../../research/osctrl-upstream-packaging/2026-12-21/README.md) and [2026-12-22](../../../research/osctrl-upstream-packaging/2026-12-22/README.md). The four branches in this folder's neighbours wait for a later need: no fork, no push.

```markdown
Thanks, this looks right to me from an Arch user's side: initdb, the `chgrp`, `pre_remove`, the dependencies, and the `.sig` files are all fine as far as I can tell. One small thing I noticed: pacman warns `directory permissions differ on /opt/osctrl/config/`, because the packages ship that folder `0755` and `pre_install` makes it `0750`. Looking forward to the release ping.

```
