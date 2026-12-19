---
id: contract-64fe10c3-signed-shortcut-lost
format: 2
title: Signed trade path refuses senders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a whitelisted sender moves to real code; it can still trade through the unsigned function.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  code: bytecode
  code_url: https://etherscan.io/address/0x64fe10c3c12c9db8d97fad572283bc4703db292a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2856
impact: liveness
action: Trade through the unsigned function before moving a whitelisted sender's account to real code.
evidence_level: bytecode
checks:
- id: sel-signed
  says: the signed trade function's selector (PUSH4 e8b5901f) is in the dispatcher
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 63e8b5901f
  for:
  - what
- id: sel-direct
  says: the unsigned trade function's selector (PUSH4 cd0dd49a) is in the dispatcher
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 63cd0dd49a
  for:
  - action
  - evidence-2
  - what
- id: wl-signed
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b61027c326106b056
  says: the signed function first checks tx.origin against the whitelist routine at 0x6b0
  for:
  - what
- id: whitelist
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b6001600160a01b03811660009081526002602052604090205460ff1661061c
  says: the whitelist routine reads the boolean mapping at slot 2 for the address it is given
  for:
  - notes
- id: sig-origin
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b60006106f732868686866112da565b9050326001600160a01b0382161461072157
  says: the signed function recovers a signature over tx.origin and the arguments and continues only if the result
    equals tx.origin
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b600184828585604051
  says: the recovery routine calls address 0x01, the ecrecover precompile
  for:
  - evidence-1
  - what
- id: routine-signed
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b6102c881898961072856
  says: after the signature check the signed function jumps to the trade routine at 0x728
  for:
  - evidence-2
  - what
- id: wl-direct
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 610628326106b056
  says: the unsigned function checks only tx.origin against the whitelist routine
  for:
  - action
  - evidence-2
  - justification
  - what
- id: routine-direct
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b61063b81858561072856
  says: the unsigned function then jumps to the same trade routine at 0x728
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-check
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b6000546001600160a01b038281169116148061060057506001546001600160a01b038281169116145b
  says: the owner routine accepts only the address in slot 0 or slot 1
  for:
  - whose
- id: withdraw-owner
  bytecode: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  has: 5b6104ba336105d7
  says: the withdraw function first runs the owner routine on msg.sender
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: slot0
  storage: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  slot: '0x0'
  is: '0x000000000000000000000000506a1003c66d943dfee90b1173634ab62c296666'
  says: slot 0 holds 0x506a…6666, one of the two owners
  for:
  - notes
- id: sender-listed
  storage: '0x64fe10c3c12c9db8d97fad572283bc4703db292a'
  slot: '0x943fbd443dd346f62641aed52f155942e6be69c3420fd3b9fa78e56db54bea8a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x506a…6666 is whitelisted at the block
  for:
  - notes
- id: sender-eoa
  code: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: empty
  says: that whitelisted sender has no code at the block, so its signature counts today
  for:
  - notes
- id: sender-live
  nonce: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: 221
  says: that sender has sent 221 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64fe10c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x64fe10c3 is an unverified whitelist-gated trading contract (judged from disassembly): e8b5901f
    requires an ECDSA signature recovering to tx.origin, with no ERC-1271 path; cd0dd49a runs the same trade routine
    for the same whitelist with no signature, so a sender whose account takes real code loses only the signed entry.
    PQ-19, INFORMATIONAL (re-rated from LOW), candidate. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: signed path recovers only to tx.origin (sig-origin, ecrecover) while cd0dd49a runs the same routine 0x728 on the whitelist alone (wl-direct, routine-direct): PQ-19 holds"
  claims: "084b20d30f906f012277c03875fc6c5dc0dfdfd471cad15ef88aae008eacab35"
related: []
---

## What happens

This trading contract runs one trade function only for whitelisted transaction senders that also sign the call with ECDSA. A sender whose account takes real code loses that path; another function runs the same trade routine on the whitelist alone.

## Evidence

- The [bytecode](https://etherscan.io/address/0x64fe10c3c12c9db8d97fad572283bc4703db292a#code) compares the address recovered from the signature with the transaction sender and reverts when they differ.
- In the [bytecode](https://etherscan.io/address/0x64fe10c3c12c9db8d97fad572283bc4703db292a#code), a second function checks only the sender's whitelist entry and runs the same trade routine.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0xe8b5901f (dispatch at 0xe3, body 0x26b): checks tx.origin against the mapping at slot 2 (0x6b0), checks a deadline against block.timestamp (0x27c), then 0x6e8 hashes tx.origin with the call's arguments (0x12da), recovers it with the ecrecover precompile (0x13ae, call at 0x13e2 forwarding all gas; 65-byte and 64-byte signatures) and reverts unless the result equals tx.origin (0x6fa-0x709). It then runs the trade routine at 0x728. Selector 0xcd0dd49a (0xc3 -> 0x258 -> 0x61f): checks tx.origin against the same whitelist and runs the same routine at 0x728 (0x630), with no signature. Under EIP-8141 a migrated account sends its own frame transactions and is tx.origin, so the whitelist check still passes for it. Withdrawals (0xf3fef3a3 -> 0x4b1) and the owner call (0x4d33678a -> 0x132) require msg.sender to be the address in slot 0 or slot 1 (0x5d7).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery call passes GAS (all remaining gas) at 0x13e1-0x13e2, so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for a sender with code: the recovered address is compared only with tx.origin (0x6fa-0x709); none exists, which is why the direct function is the way out.
- Ruled out: the dossier's old note (zkLink ChangePubKey) describes other code: this address runs a whitelist-gated trading contract, not zkLink.
- Ruled out: a closed path: the whitelisted sender in slot 0 (0x506a1003c66d943dfee90b1173634ab62c296666) is an account without code at the block, whitelisted, with 221 transactions sent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
