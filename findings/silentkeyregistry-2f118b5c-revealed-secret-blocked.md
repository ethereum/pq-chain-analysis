---
id: silentkeyregistry-2f118b5c-revealed-secret-blocked
format: 2
title: Whoever sees a keeper's revealed key can block its delivery and get it slashed
status: confirmed
severity: CRITICAL
justification: A blocked delivery leaves the keeper's bond to be slashed as late, and nothing can change the registry.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  name: "SilentKeyRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2f118b5cb1920b0366d96e5754dc94367580329a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Check delivered keys without ecrecover in a new registry before EIP-8151 activates, and move switches to it.
evidence_level: source
checks:
- id: key-address
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  lines: [614, 617]
  has: "return ecrecover(bytes32(0), 27, bytes32(GX), bytes32(mulmod(privateKey, GX, N)));"
  says: a key's address is computed as the address of key times G with ecrecover
  for: [what, evidence-1, justification]
- id: deliver-check
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  line: 416
  has: "if (_keyAddress(privateKey) != sh.keyAddress) revert WrongKey();"
  says: a delivery publishes the share's private key and is accepted only if its address is the share's key address
  for: [what, evidence-1, justification]
- id: window
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  line: 56
  has: "uint256 public constant DELIVERY_WINDOW = 3 days;"
  says: a keeper has three days after release to deliver
  for: [evidence-2]
- id: late-slash
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  lines: [452, 463]
  has: "_slash(owner, epoch, slot, sh.keeper, ShareStatus.Late, LATE_REPORTER_BPS);"
  says: after the window anyone can report a share not delivered, and the keeper's bond is slashed
  for: [what, evidence-2, justification]
- id: late-split
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  line: 58
  has: "uint256 public constant LATE_REPORTER_BPS = 1_000; // 10% reporter / 90% burned"
  says: a late report pays the reporter 10% of the bond and burns the rest
  for: [evidence-2]
- id: bond
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  line: 51
  has: "uint256 public constant BOND_PER_SHARE = 10_000 ether;"
  says: each share a keeper holds locks a bond of 10,000 of the registry's token
  for: [whose, justification]
- id: no-admin
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  line: 44
  has: "There is no admin, no upgrade path and no parameter that can be changed."
  says: the source declares no admin and no upgrade path
  for: [justification, action]
- id: no-proxy
  storage: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [upgradeable, justification]
- id: no-upgrade
  selector: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: leak-ecdsa
  source: "0x2f118b5cb1920b0366d96e5754dc94367580329a"
  file: contracts/SilentKeyRegistry.sol
  lines: [441, 443]
  has: "(address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature);"
  says: a leak proof is an ECDSA signature by the share key, with no ERC-1271 path
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: deliver's key check is ecrecover (614-617, 416), reportLate slashes after the 3-day window (452-463), and no admin, proxy or upgrade exists"
  claims: "1de9a51b85ab448313c45133af6ff56e8f08caa09e156fcf9a3ec2b0c3edcf15"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: each share a keeper holds locks a bond of 10,000 of the registry's token, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "ef06b0584758d1c5bfad131b66fa233032c75a9be42c11bf85aeaf7cdc9f8332"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "b0797167fa01a1bc0178eec074c2265d4b0cc18c9ff31771af5e8825b715d644"
related: []
---

## What happens

Keepers stake a bond and, once a switch is released, publish each share's private key, checked with ecrecover. Whoever sees it first can give its address code: delivery fails and the keeper can be slashed. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The verified source](https://etherscan.io/address/0x2f118b5cb1920b0366d96e5754dc94367580329a#code) checks a delivered
  key as `ecrecover(0, 27, gx, key·gx)` against the share's key address and reverts `WrongKey` otherwise.
- [A share](https://etherscan.io/address/0x2f118b5cb1920b0366d96e5754dc94367580329a#code) not delivered within three days
  of release can be reported late: 10% of its bond goes to the reporter, the rest is burned.

## Reviewer notes

### Mechanism

A dead man's switch: once an owner stays silent past its period, anyone calls `release`, and each keeper must call
`deliver(owner, slot, privateKey)` within `DELIVERY_WINDOW`. `deliver` requires `_keyAddress(privateKey)`, the
address of key·G from `ecrecover(0, 27, gx, key·gx mod n)`, to equal the share's key address. The delivery transaction
carries the key; under EIP-7851 whoever sees it first (anyone reading the public mempool, a builder) gives that
address `0xef0101||delegate` with one authorization and one call, EIP-8151's `ecrecover` then returns nothing for it,
and every later delivery of that share reverts `WrongKey`. After the window anyone calls `reportLate`: the keeper's
10,000-token bond is slashed, 10% to the reporter, who can be the blocker. The key itself still reaches the heirs, in
the calldata of the failed delivery. Leak proofs (`reportLeak`) are ECDSA signatures by the share key with no
ERC-1271 path, so whoever holds a leaked key can also give its address code first and make every leak proof fail.

### Checks

- Block 26,588,000: not a proxy, no upgrade function; the source says no admin and no changeable parameter. Held
  nothing; its token is `0xd06b9608`.
- Use: none by 26,591,968, the registry created at 26,543,823 (no transaction to it on Blockscout, no log on the node).
  The later deployment `0xb67c702d` (created at 26,580,397, its own entry) differs from it only by a constant with the
  project's X address.
- Found by a scan of every block from 24,700,000 to 26,589,000 for transactions whose input holds the generator's x
  (task #282): this registry was created after the study's code snapshot.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282); filed as its own entry on the owner's request (one per version).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)). Which
- 2026-12-18: rewritten for the amended EIP-8151.
  deployment the project sends users to decides neither filing nor rating (the owner's rule of 2026-12-07: "file
  everything we find"; both deployments stand as their own entries). The leak-proof question is a separate issue of
  the same contract (`reportLeak`'s ECDSA check, voidable the same way), left for its own entry under a signature
  pattern; not part of this card's check.
- 2026-12-12: value.whose set to users and backed by the source line where each keeper share locks a bond (task #2225).
