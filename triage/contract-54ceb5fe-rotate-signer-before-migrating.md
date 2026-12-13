---
id: contract-54ceb5fe-rotate-signer-before-migrating
format: 2
title: Accounts' signatures stop counting if their root owner key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the root owner moves its account to real code; it can still act directly and set another owner.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4#code
  proxy_of:
  copies: 441
  family: "0xaf10138b72a2cf76ac622b14396f2bc099e90702944d871d30cb4d6969607221"
  upgradeable:
  admin:
value:
  usd: 29
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set another root owner with setRootOwner on each account before the current root owner's account takes real code.
evidence_level: bytecode
checks:
- id: delegation
  code: '0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4'
  is: delegation
  target: '0x1ae22049f8d14b73098f392670c1d264a6adf2f4'
  says: the account's code is an EIP-7702 delegation to 0x1ae22049
  for:
  - what
- id: root-owner
  storage: '0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4'
  slot: '0x76194bb3a7274ff8d2a2cea0bcaee0ea66b96734f919ad02bec6b3edd9161600'
  is: '0x0000000000000000000000002272ecf43a7481088fa2d4ba9109804ed5a31901'
  says: the account stores its root owner, 0x2272...1901, in the delegate's namespaced slot
  for:
  - what
  - evidence-1
- id: root-slot-in-code
  bytecode: '0x1ae22049f8d14b73098f392670c1d264a6adf2f4'
  has: 76194bb3a7274ff8d2a2cea0bcaee0ea66b96734f919ad02bec6b3edd9161600
  says: the delegate reads that slot
  for:
  - what
- id: root-code
  code: '0x2272ecf43a7481088fa2d4ba9109804ed5a31901'
  is: empty
  says: the root owner is a plain account today
  for:
  - justification
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6622
  says: the post-snapshot bytecode sweep found the delegate comparing an ecrecover result with a stored address, on 441 new accounts
  for:
  - what
  - evidence-1
- id: root-owner-second
  storage: '0x010a85403ddb9b5432a9c19c2ff388de13ec74cd'
  slot: '0x76194bb3a7274ff8d2a2cea0bcaee0ea66b96734f919ad02bec6b3edd9161600'
  is: '0x0000000000000000000000002272ecf43a7481088fa2d4ba9109804ed5a31901'
  says: a second account of the fleet stores the same root owner in the same slot
  for:
  - evidence-3
- id: root-relay
  tx: '0x3727aa6b59d80d45d5fbbc0d70ee20c829c8ba76563ed2955b101ddcf036c387'
  to: '0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4'
  ok: true
  says: the fleet owner itself sent this account's type-4 delegation to 0x1ae22049
  for:
  - notes
- id: execute-root
  call: '0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 0x
  from: '0x2272ecf43a7481088fa2d4ba9109804ed5a31901'
  is: 0x
  says: the root owner runs calls on the account directly, with no signature
  for:
  - justification
  - evidence-2
- id: execute-other
  call: '0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4'
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x1291d40c'
  says: anyone else is refused
  for:
  - evidence-2
- id: set-root
  call: '0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4'
  fn: setRootOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x2272ecf43a7481088fa2d4ba9109804ed5a31901'
  is: []
  says: the root owner can hand the account to another key
  for:
  - justification
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates to logic that stores a root owner key, 0x2272...1901, and answers isValidSignature for its
ECDSA signatures. If the root owner's account takes real code, those signatures stop counting; it can still act on
the account directly and set another owner.

## Evidence

- The account stores root owner 0x2272...1901, and its [delegate](https://etherscan.io/address/0x1ae22049f8d14b73098f392670c1d264a6adf2f4#code) compares an ecrecover result with it.
- The root owner calls execute on the [account](https://etherscan.io/address/0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4) directly; others are refused.
- A [second fleet account](https://etherscan.io/address/0x010a85403ddb9b5432a9c19c2ff388de13ec74cd) stores the same root owner in the same slot.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to unverified 0x1ae22049. The delegate keeps a root owner in a
namespaced slot (0x76194bb3...1600) and session keys with expiries beside it. isValidSignature (0x1626ba7e) recovers
a 65-byte signature and returns the magic value if it is the root owner or an unexpired session key. execute,
setRootOwner, setManager, revokeSessionKey and sweepTokens answer only the root owner as msg.sender. Under EIP-8151
a root owner whose account has real code is not recovered; its direct calls still work.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x1ae22049f8d14b73098f392670c1d264a6adf2f4)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x54ceb5fee14f4d0b1a864593b92e36a79308f4b4: not verified
- Sourcify/Blockscout for 0x1ae22049f8d14b73098f392670c1d264a6adf2f4: not verified
- value at block 26,590,000: 0.02 ETH + 0 priced tokens = $29
- Block 26,590,000: the account holds about 0.0205 ETH, the most of the 441 accounts delegating to 0x1ae22049 (type-4 authorizations from 2026-10-20 to 2026-12-07, read by the #557 task); the next richest hold nothing priced.
- All 1,007 accounts the fleet owner relayed type-4 delegations for (1,016 txs listed on Blockscout, back to 2026-04-28) store 0x2272...1901 in the slot at block 26,590,000: 1007/1007, read one account at a time. The sweep's 441 count the accounts still running the code at the block; the 1,007 are all that ever delegated through these txs.
- The fleet owner (no code, nonce 7,954) sent the type-4 delegation txs itself (e.g. 0x3727aa6b...c387: from the fleet owner, to the account, one authorization naming 0x1ae22049) and sweeps tokens from the accounts.
- Read from the decompiled delegate (heimdall); no signed call was traced.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 180; also #557 row 95).
- 2026-12-10: #1146 task (Zhipu (GLM)): enumerated the fleet — 1,007 accounts the owner relayed delegations for all store the same root owner; the owner relayed each tx itself. Question narrowed to who controls the owner.
- 2026-12-11: second reading for #1640: every check re-read at the block; only the off-chain question of who controls the fleet owner remains.

### Questions

- Who controls fleet owner 0x2272...1901? It is a plain key (no code, nonce 7,954) that relayed every delegation tx of the fleet itself and sweeps tokens; control is off-chain.
