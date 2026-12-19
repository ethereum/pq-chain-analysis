---
id: scribeoffboarder-967a51a9-revealed-secret-blocked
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
  address: "0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d"
  name: "ScribeOffboarder"
  project: chronicle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d#code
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
  source: "0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d"
  file: "lib/chronicle-std/src/IChronicle.sol"
  line: 7
  has: "Interface for Chronicle Protocol's oracle products"
  says: "the Scribe's own chronicle-std source names Chronicle Protocol"
  for: [project]
- id: feed-key
  source: "0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d"
  file: script/offboard/ScribeOffboarder.sol
  lines: [53, 54]
  has: "0xf067ac0350b6ab5e39cf9138ae16508404c05af8b58676e07ae14e9a510a600e"
  says: the offboarder feed's private key is a constant in the verified source
  for: [what, evidence-1, justification]
- id: key-public
  source: "0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d"
  file: script/offboard/ScribeOffboarder.sol
  lines: [21, 22]
  has: "is therefore publicly readable"
  says: the source states that the feed key is public by design
  for: [justification, notes]
- id: offboard-lifts
  source: "0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d"
  file: script/offboard/ScribeOffboarder.sol
  lines: [122, 125]
  has: "IScribe.ECDSAData({v: LIFT_V, r: LIFT_R, s: LIFT_S})"
  says: each offboarding lifts that feed with a fixed ECDSA registration signature
  for: [what, evidence-1]
- id: lift-recovers
  source: "0x376d995fa69a1aaf90f641feedd6dd42cd9bd726"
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
- id: real-offboard
  tx: "0x9da93ab56c43d1621e8b4d94ecee6aef0badac414fa3aafc479a579efa444a93"
  to: "0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d"
  ok: true
  says: a real offboarding of a Chronicle oracle succeeded on 2026-12-08
  for: [evidence-2]
- id: replay-today
  replay: "0x9da93ab56c43d1621e8b4d94ecee6aef0badac414fa3aafc479a579efa444a93"
  run: today
  ok: true
  says: that offboarding succeeds when replayed as it was
  for: [notes]
- id: replay-eip8151
  replay: "0x9da93ab56c43d1621e8b4d94ecee6aef0badac414fa3aafc479a579efa444a93"
  run: eip8151
  ok: true
  says: under EIP-8151 with no code at the feed's address it still succeeds
  for: [notes]
- id: replay-feed-code
  replay: "0x9da93ab56c43d1621e8b4d94ecee6aef0badac414fa3aafc479a579efa444a93"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the feed's address it reverts at the oracle's lift
  for: [notes]
- id: tool-auth
  call: "0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d"
  fn: authed(address)(bool)
  args: ["0xcb9b31f221d8c91316f1ad0bf54e37a1fef8b8ab"]
  is: true
  says: Chronicle's deployer 0xcb9b31f2 runs this tool
  for: [whose]
- id: other-admin
  call: "0x376d995fa69a1aaf90f641feedd6dd42cd9bd726"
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
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: the feed key is a source constant, the lift's ecrecover requires that feed, its address holds no code, and other authed admins remain"
  claims: "9fb189f81476541657d3a89589b48d24970cb81ac0cc9baae061882a63ce473c"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team line holds: the Scribe's own chronicle-std source names Chronicle Protocol's oracle products (line 7); the lift, feed-key and replay checks settle as before."
  claims: "14bff95c1f6f2faaafed05978079f88f49e99fcfff70c612585a43dc13e9b886"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Kept claims rest on running checks (ecrecover use, the real claim, the key's empty address, no upgrade path); sentences only an unrecorded replay proves are now Questions, so a candidate."
  claims: "3c1545ef76dc58e2132396bb57dc1adf08cebb3fcf34bfc314d8795893ca5c99"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "68ce3b9c19922366d0b376da1b2a3b9a8272f5c479762c4eff0ca3665ea23065"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks settle it: the feed key is a public source constant, each offboard lifts feed 0x03da1db2 with a fixed signature the oracle's _lift checks by ecrecover, and that address held no code."
  claims: "6b047c5a2d413de76c8bffc92f6cc491487f61023f1415461f1a940b113b1602"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled by re-run checks and the source: the feed key is a public constant, the fixed-signature lift recovers to 0x03da1db2 through ecrecover, and that address held no code at the block."
  claims: "8fc6775375099126e69ad6468625d80c64932fa1d35a7ac748ceae2944c6594d"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks settle it: the feed key is a public source constant, each offboard lifts feed 0x03da1db2 with a fixed signature the oracle's lift checks by ecrecover, and that address held no code."
  claims: "3c1545ef76dc58e2132396bb57dc1adf08cebb3fcf34bfc314d8795893ca5c99"
related: []
---

## What happens

This tool retires a Chronicle oracle by lifting a feed whose private key is public in its code. Anyone can give that feed's address code: the oracle's check then fails and every offboarding reverts. No amendment helps: a griefer's code won't vouch, and the failure is from code, not gas.

## Evidence

- [The verified source](https://etherscan.io/address/0x967a51a9628285b94e5cef437bfd2a6bef1a0d2d#code) holds the feed's
  private key as a constant and lifts that feed with a fixed ECDSA signature in each offboarding.
- [An offboarding of 2026-12-08](https://etherscan.io/tx/0x9da93ab56c43d1621e8b4d94ecee6aef0badac414fa3aafc479a579efa444a93)
  lifted that feed with the fixed signature and succeeded.

## Reviewer notes

### Mechanism

`offboard` drops the target `Scribe`'s feeds, sets bar 1 and lifts the offboarder feed with `LIFT_V/R/S`; the
oracle's `_lift` requires `ecrecover(feedRegistrationMessage, v, r, s)` to equal the feed's address `0x03da1db2`.
The feed's private key is `keccak256("Chronicle.ScribeOffboarder.v1") mod Q`, a constant in the source, so anyone
can sign an EIP-7702 authorization for `0x03da1db2` and run `SETSELFDELEGATE` (EIP-7851): the address then holds
`0xef0101`, EIP-8151's `ecrecover` returns nothing for it, and every later `offboard` reverts at the lift, for every
oracle, from one cheap transaction made at any time. The whole offboarding is one transaction, so a revert leaves
the oracle as it was. The poke's Schnorr commitment (`_signSchnorr`) is a second such point: its nonce
`k = H(key ‖ message)` is computable by anyone for a predicted timestamp.

### Checks

- Block 26,588,000: not a proxy, no upgrade function; `auth` is `0xcb9b31f2`. Holds nothing.
- Use: created at block 24,934,463; 21 events, the last an offboarding of the oracle `0x376d995f` on 2026-12-08
  (block 26,585,708). The newer `ScribeOptimisticOffboarder` (`0x6d46029e`, its own entry) lifts the same feed.
- Another path: the oracle's other authed admins (five at the block, e.g. `0x371a53bb`) can drop feeds, lift a feed
  whose key they keep, poke and set the bar themselves.

### Questions

- Rests on replays of tx 0x9da93ab56c43d1621e8b4d94ecee6aef0badac414fa3aafc479a579efa444a93, which the published record lacks: that this offboarding, replayed, succeeds today and under EIP-8151, reverts at the oracle's signature check with ordinary code or `0xef0101` at `0x03da1db2`, and succeeds with `0xef0100` there.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282); among the codes holding the generator's x at the study's block, set
- 2026-12-18: rewritten for the amended EIP-8151.
  aside in a first pass and read again once its newer sibling showed the public feed key.
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)).
- 2026-12-13: claims resting on unrecorded replays moved to Questions (#2320)
