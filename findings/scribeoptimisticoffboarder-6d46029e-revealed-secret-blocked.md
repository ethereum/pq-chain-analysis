---
id: scribeoptimisticoffboarder-6d46029e-revealed-secret-blocked
format: 2
title: Anyone can disable this offboarder through its public feed key
status: candidate
severity: LOW
justification: The feed key is public, so anyone can void its registration; the oracles' other authed admins can still offboard.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x6d46029ed0e451044c5147fac4df9934d3b384a1"
  name: "ScribeOptimisticOffboarder"
  project: chronicle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6d46029ed0e451044c5147fac4df9934d3b384a1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Lift a feed whose key stays secret in a new offboarder before EIP-8151 activates; the oracles' other admins can offboard meanwhile.
evidence_level: source
checks:
- id: project-chronicle
  source: "0x6d46029ed0e451044c5147fac4df9934d3b384a1"
  file: "lib/chronicle-std/src/IChronicle.sol"
  line: 7
  has: "Interface for Chronicle Protocol's oracle products"
  says: "the Scribe's own chronicle-std source names Chronicle Protocol"
  for: [project]
- id: feed-key
  source: "0x6d46029ed0e451044c5147fac4df9934d3b384a1"
  file: script/offboard/ScribeOptimisticOffboarder.sol
  lines: [79, 80]
  has: "0xf067ac0350b6ab5e39cf9138ae16508404c05af8b58676e07ae14e9a510a600e"
  says: the offboarder feed's private key is a constant in the verified source
  for: [what, evidence-1, justification]
- id: key-public
  source: "0x6d46029ed0e451044c5147fac4df9934d3b384a1"
  file: script/offboard/ScribeOptimisticOffboarder.sol
  lines: [38, 39]
  has: "is therefore publicly readable"
  says: the source states that the feed key is public by design
  for: [justification, notes]
- id: step2-lifts
  source: "0x6d46029ed0e451044c5147fac4df9934d3b384a1"
  file: script/offboard/ScribeOptimisticOffboarder.sol
  lines: [171, 174]
  has: "IScribe.ECDSAData({v: LIFT_V, r: LIFT_R, s: LIFT_S})"
  says: each offboarding lifts that feed with a fixed ECDSA registration signature
  for: [what, evidence-1]
- id: lift-recovers
  source: "0x7ba120dd96ac58b76508fa3b4777f76214881dc0"
  file: src/Scribe.sol
  lines: [403, 409]
  has: "require(feed == recovered);"
  says: the oracle's lift recovers the registration signature with ecrecover and requires the feed's address
  for: [what, evidence-2, justification]
- id: key-address
  call: "0x0000000000000000000000000000000000000001"
  data: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179850940db291985399efc2e45149ca932283686a3cdb68eb079c3769685aaffcd9"
  is: "0x00000000000000000000000003da1db2b7875106395548682b068a7c7b296902"
  says: the public key's address is 0x03da1db2, the address ecrecover returns for the feed's registration signature
  for: [what, evidence-2]
- id: feed-empty
  code: "0x03da1db2b7875106395548682b068a7c7b296902"
  is: empty
  says: the feed's address holds no code, so anyone with the public key can still give it code
  for: [notes]
- id: real-step2
  tx: "0x142e89f5e5732eeac31444922ce257333fd42cdf116f2e3c850181cf568d8435"
  to: "0x6d46029ed0e451044c5147fac4df9934d3b384a1"
  ok: true
  says: a real offboarding (step 2) of a Chronicle oracle succeeded on 2026-12-08
  for: [evidence-2]
- id: replay-today
  replay: "0x142e89f5e5732eeac31444922ce257333fd42cdf116f2e3c850181cf568d8435"
  run: today
  ok: true
  says: that offboarding succeeds when replayed as it was
  for: [notes]
- id: replay-more-gas
  replay: "0x142e89f5e5732eeac31444922ce257333fd42cdf116f2e3c850181cf568d8435"
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas and no code at the feed's address it succeeds
  for: [notes]
- id: replay-feed-code
  replay: "0x142e89f5e5732eeac31444922ce257333fd42cdf116f2e3c850181cf568d8435"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the feed's address it reverts at the oracle's lift
  for: [notes]
- id: tool-auth
  call: "0x6d46029ed0e451044c5147fac4df9934d3b384a1"
  fn: authed(address)(bool)
  args: ["0xcb9b31f221d8c91316f1ad0bf54e37a1fef8b8ab"]
  is: true
  says: Chronicle's deployer 0xcb9b31f2 runs this tool
  for: [whose]
- id: other-admin
  call: "0x7ba120dd96ac58b76508fa3b4777f76214881dc0"
  fn: authed(address)(bool)
  args: ["0x371a53bb4203ad5d7e60e220bac1876ff3ddda5b"]
  is: true
  says: the offboarded oracle keeps other authed admins, who can drop feeds, lift and set the bar themselves
  for: [justification, action]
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
  rating: LOW
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: the feed key is a source constant, step 2's lift runs ecrecover against that feed, its address holds no code, and other authed admins remain"
  claims: "c69fbeccac17cd7cb793ff8f4f540f91198c4b67796ca4ce509ae68e9edc9d2c"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the Scribe's own chronicle-std source names Chronicle Protocol's oracle products (line 7); the lift, feed-key and replay checks settle as before."
  claims: "572577defe5d2e66965c392a1c887d3ee6c1acd95dde42ed4b665bc387103127"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims rest on running checks (ecrecover use, the real claim, the key's empty address, no upgrade path); sentences only an unrecorded replay proves are now Questions, so a candidate."
  claims: "07fa514aa110cbae388a10a3f204fe87b4dcc6f0aea75cf664d5e1837c522121"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "4be8985d2dca72adc7e66fe738486a786dcd5a1e3895bad6eff3fb11d769976e"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled in source and trace: the feed key is a public constant, offboard_Step2 lifts with the fixed signature, Scribe._lift runs ecrecover and requires the feed address, no ERC-1271 or direct path."
  claims: "62852046b56d30c83c924d99b69fc057089c74c67b90eb90bffceceb175b3542"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by re-run checks and source: public feed key constant, offboard_Step2 lifts a fixed signature, Scribe._lift requires ecrecover == feed (0x03da1db2), feed address empty, other admins remain."
  claims: "db9a19863eadf89bbd4ed9656bfc397c04b5d782cf892648d99352a32ec02540"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and node settle every mechanism claim: the feed key is a public constant, offboard_Step2 lifts it with a fixed signature the oracle ecrecover-checks against the empty feed address."
  claims: "07fa514aa110cbae388a10a3f204fe87b4dcc6f0aea75cf664d5e1837c522121"
related: []
---

## What happens

This tool retires a Chronicle oracle by lifting a feed whose private key is public in its code. Anyone can give that feed's address code: the oracle's check then fails and every offboarding reverts. No amendment helps: a griefer's code won't vouch, and the failure is from code, not gas.

## Evidence

- [The verified source](https://etherscan.io/address/0x6d46029ed0e451044c5147fac4df9934d3b384a1#code) holds the feed's
  private key as a constant and lifts that feed with a fixed ECDSA signature in each offboarding.
- [An offboarding of 2026-12-08](https://etherscan.io/tx/0x142e89f5e5732eeac31444922ce257333fd42cdf116f2e3c850181cf568d8435)
  lifted that feed with the fixed signature and succeeded.

## Reviewer notes

### Mechanism

`offboard_Step2` lifts the offboarder feed on the target `ScribeOptimistic` with `LIFT_V/R/S`; the oracle's `_lift`
requires `ecrecover(feedRegistrationMessage, v, r, s)` to equal the feed's address `0x03da1db2`. The feed's private
key is `keccak256("Chronicle.ScribeOffboarder.v1") mod Q`, a constant in the source, so anyone can sign an EIP-7702
authorization for `0x03da1db2` and run `SETSELFDELEGATE` (EIP-7851): the address then holds `0xef0101`, EIP-8151's
`ecrecover` returns nothing for it, and every later `offboard_Step2` reverts at the lift, for every oracle, from one
cheap transaction made at any time. The poke's Schnorr commitment (`_signSchnorr`, `ecrecover(0, 27, gx, k·gx)`) is a
second such point: its nonce `k = H(key ‖ message)` is computable by anyone for a predicted step-2 timestamp. If
step 1 has run, a blocked step 2 leaves the oracle with no feeds and bar 1, still serving its last value.

### Checks

- Block 26,588,000: not a proxy, no upgrade function; `auth` is `0xcb9b31f2` alone. Holds nothing.
- Use: created 2026-11-27; offboarded the oracle `0x7ba120dd` on 2026-12-08 (step 1 at 26,585,728, step 2 at
  26,585,730). The older `ScribeOffboarder` (`0x967a51a9`, its own entry) lifts the same feed.
- Another path: the oracle's other authed admins (six at the block, e.g. `0x371a53bb`) can drop feeds, lift a feed
  whose key they keep, poke and set the bar themselves.

### Questions

- Rests on replays of tx 0x142e89f5e5732eeac31444922ce257333fd42cdf116f2e3c850181cf568d8435, which the published record lacks: that step 2, replayed, succeeds today; under EIP-8151 as sent runs out of gas (its sender's limit); with 300,000 more gas succeeds, reverts at the lift with ordinary code or `0xef0101` at `0x03da1db2`, and succeeds with `0xef0100` there.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282, sweep of task #465).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)).
- 2026-12-13: claims resting on unrecorded replays moved to Questions (#2320)
- 2026-12-18: rewritten for the amended EIP-8151.
