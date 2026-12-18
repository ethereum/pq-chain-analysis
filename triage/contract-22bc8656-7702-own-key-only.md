---
id: contract-22bc8656-7702-own-key-only
format: 2
title: Account's own-key-only sweep logic stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8#code
  proxy_of:
  copies: 1
  family:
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
  code: '0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8'
  is: delegation
  target: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  says: the account's code is an EIP-7702 delegation to unverified token sweep logic
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8'
  is: 8
  says: 'the account''s transaction nonce is 8: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: sel-1
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 6388c6138614
  says: the dispatcher compares the call's selector with 0x88c61386, a signed entry
  for:
  - what
- id: sel-2
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 63a6a0123314
  says: the dispatcher compares the call's selector with 0xa6a01233, a signed entry
  for:
  - what
- id: sel-3
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 63c763d86614
  says: the dispatcher compares the call's selector with 0xc763d866, a signed entry
  for:
  - what
- id: own
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 306001600160a01b0390911603610358
  says: ADDRESS is subtracted from a value masked to 20 bytes and the code jumps to 0x0358 when they differ; the sequence
    occurs three times
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  has: 5b638baa579f60e01b60005260046000fd
  says: the code at 0x0358 reverts with InvalidSignature() (0x8baa579f)
  for:
  - evidence-1
  - what
- id: sel-nonce
  selector: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
  fn: getNonce(address,address)
  says: the logic keeps nonces by two addresses
  for:
  - notes
- id: no-1271
  selector: '0xbcdb2f1b56ecad1a366866941df2092a7c74a149'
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

This account delegates to token sweep logic whose three signed entries run only when the signature recovers the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds nothing.

## Evidence

- The [logic](https://etherscan.io/address/0xbcdb2f1b56ecad1a366866941df2092a7c74a149#code) (unverified) compares the recovered signer with the address the code runs at in each signed entry, and reverts with InvalidSignature otherwise.
- The [account](https://etherscan.io/address/0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8) delegates to this logic, has nonce 8 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xbcdb2f1b (unverified, 4,145 bytes), with IMPLEMENTATION() (itself), MAX_TOKENS(), getNonce(address,address), incrementNonce(address) and three signed entries 0x88c61386, 0xa6a01233, 0xc763d866. Each signed entry hashes a digest that includes CALLER and a nonce read from the singleton (getNonce through IMPLEMENTATION when ADDRESS differs from it, pc 0x0d76), recovers the 65-byte signature (helper 0x0dd6, ecrecover) and requires the result to equal ADDRESS (pc 0x0298, 0x04f8, 0x08d4), else InvalidSignature (0x8baa579f). incrementNonce only bumps a nonce. No stored signer, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xbcdb2f1b56ecad1a366866941df2092a7c74a149)
- the delegate 0xbcdb2f1b56ecad1a366866941df2092a7c74a149 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x22bc8656b9e2725fb08f173d5e3c3bc5983cc9e8: not verified
- Sourcify/Blockscout/Routescan for 0xbcdb2f1b56ecad1a366866941df2092a7c74a149: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly of the delegate's runtime code at block 26,650,000.
- Ruled out: a stored signer: the only storage is the nonce mapping, read through the singleton.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The names and the token moves of the three signed entries were not traced; only their signer comparisons were read.
