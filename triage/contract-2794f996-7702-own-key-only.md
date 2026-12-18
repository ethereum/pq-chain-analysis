---
id: contract-2794f996-7702-own-key-only
format: 2
title: Account's own-key-only signed logic stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x2794f9962d909316fae43c83376e5b7fe9c05b22"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2794f9962d909316fae43c83376e5b7fe9c05b22#code
  proxy_of:
  copies: 2
  family: '0x6d09e074c6aa55748d65808f2910da99cdd013949bc1c42e5735d0197560e0bf'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2794f9962d909316fae43c83376e5b7fe9c05b22'
  is: delegation
  target: '0xd5cf29d8832997b736bf2b3314ff327dc708a7a3'
  says: the account's code is an EIP-7702 delegation to unverified signed executor
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x2794f9962d909316fae43c83376e5b7fe9c05b22'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2794f9962d909316fae43c83376e5b7fe9c05b22'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: sel-signed
  bytecode: '0xd5cf29d8832997b736bf2b3314ff327dc708a7a3'
  has: 6325ba5f6d14
  says: the dispatcher compares the call's selector with 0x25ba5f6d, the signed entry
  for:
  - what
- id: own
  bytecode: '0xd5cf29d8832997b736bf2b3314ff327dc708a7a3'
  has: 5b3090848060a01b03161461027656
  says: ADDRESS is compared (EQ) with a value masked to 20 bytes, and the result goes to the check at 0x0276
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  bytecode: '0xd5cf29d8832997b736bf2b3314ff327dc708a7a3'
  has: 5b1561027d57565b60405162461bcd
  says: the check at 0x0276 reverts with an error string when the result is false
  for:
  - evidence-1
  - what
- id: msg
  bytecode: '0xd5cf29d8832997b736bf2b3314ff327dc708a7a3'
  has: 6c626164207369676e6174757265
  says: that error string is 'bad signature'
  for:
  - evidence-1
- id: no-caller
  bytecode: '0xd5cf29d8832997b736bf2b3314ff327dc708a7a3'
  has: '3330'
  absent: true
  says: the code has no CALLER-then-ADDRESS sequence
  for:
  - notes
- id: no-1271
  selector: '0xd5cf29d8832997b736bf2b3314ff327dc708a7a3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates to an executor that runs a call only on an EIP-712 signature recovering the account itself, with a stored nonce. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds nothing.

## Evidence

- The [logic](https://etherscan.io/address/0xd5cf29d8832997b736bf2b3314ff327dc708a7a3#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'bad signature' otherwise.
- The [account](https://etherscan.io/address/0x2794f9962d909316fae43c83376e5b7fe9c05b22) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xd5cf29d8 (unverified, 2,225 bytes), with selectors 0x25ba5f6d, nonce() and domainSeparator(). The EIP-712 domain includes ADDRESS (pc 0x01fa). The signed entry requires its nonce to equal slot 0 ('bad nonce', pc 0x040e), recovers the signer with ECDSA (65-byte signature, ecrecover at pc 0x05d3), compares it with ADDRESS (EQ at pc 0x0444) and reverts 'bad signature' otherwise, then bumps the nonce and runs the call. The code reads CALLER nowhere. No stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xd5cf29d8832997b736bf2b3314ff327dc708a7a3)
- the delegate 0xd5cf29d8832997b736bf2b3314ff327dc708a7a3 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x2794f9962d909316fae43c83376e5b7fe9c05b22: not verified
- Sourcify/Blockscout/Routescan for 0xd5cf29d8832997b736bf2b3314ff327dc708a7a3: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly and text constants of the delegate's runtime code at block 26,650,000.
- Ruled out: an unsigned path for the account itself: CALLER appears only in the metadata bytes after the code.
- Copies: 2 accounts delegate to 0xd5cf29d8832997b736bf2b3314ff327dc708a7a3 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
