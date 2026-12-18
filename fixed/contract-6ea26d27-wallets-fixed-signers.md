---
id: contract-6ea26d27-wallets-fixed-signers
format: 2
title: Two-of-three fixed-owner wallet locks its USDT once two owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; before that, two owners can sign the funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  code: decompiled
  code_url: code/0x99692729f7989ed5d24720394ddd18d4c8efb0336d2e6d9a7e313baeaa515c3f.sol
  copies: 398
  family: d5abad91bccfe3ad6d2ca17aef71acff
  upgradeable: 'no'
value:
  usd: 10
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves to real code, have two owners sign a transfer of the 10 USDT to a wallet whose
  owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  has: 0000900463ffffffff16806301173672146100fa5780631398a5f6146101af57806385b2566a146101da578063a0e67e2b1461026f578063b7d5e564146102db578063c6a2a9f114610388578063d74f8edd146103b3575b
  says: the dispatcher lists seven functions, including the spend functions 0x85b2566a, 0x01173672 and 0xb7d5e564
  for:
  - what
- id: ecrec
  bytecode: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  has: 206040516020810390808403906000865af11580
  says: each signature is recovered by a precompile call with all remaining gas
  for:
  - evidence-1
  - what
- id: reqc
  bytecode: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  has: 0254875110151515610e3257600080fd5b
  says: fewer signatures than the threshold in slot 2 revert
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  has: 906101000a900460ff161515611376576000
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  has: ffffffffffffffffffffffffffffffffffffffff1614156113ee576000
  says: a recovered address equal to another one is rejected
  for:
  - evidence-1
  - what
- id: owners
  call: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  fn: getOwners()(address[])
  is:
  - '0x82d74445fdcbcb5c480db52d8c8299b6201053fd'
  - '0x3b883e88a4007cd76a4f7da8e3468ca793e3c4c9'
  - '0xc95947e552a458c3b54ef7b6658ca8e6021c18bb'
  says: the wallet has three owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x82d74445fdcbcb5c480db52d8c8299b6201053fd'
  is: empty
  says: owner 1 has no code
  for:
  - justification
- id: c1
  code: '0x3b883e88a4007cd76a4f7da8e3468ca793e3c4c9'
  is: empty
  says: owner 2 has no code
  for:
  - justification
- id: c2
  code: '0xc95947e552a458c3b54ef7b6658ca8e6021c18bb'
  is: empty
  says: owner 3 has no code
  for:
  - justification
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  is: 10000000
  says: the wallet holds 10 USDT
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x6ea26d27e9f560ff92839483f9da4ec13153e46f'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-6ea26d27, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet (10 USDT): three flagged owners, the only SSTORE is the nonce, no caller
    path, no ERC-1271. Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed
    with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds two owners'' signatures submits the token spend after calling each signing owner''s account first, whose code vouches for its signature; the token transfer forwards all gas and the wallet holds no ETH, so nothing else locks'
related: []
---

## What happens

This wallet spends ETH or tokens only on ECDSA signatures of two of its three stored owners; no function changes the owners. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, its 10 USDT is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x6ea26d27e9f560ff92839483f9da4ec13153e46f#code) recovers each signature with ecrecover and requires at least two distinct stored owners.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code read from the disassembly. The spend functions 0x85b2566a (ETH), 0x01173672 (ERC-20) and 0xb7d5e564 call a validation routine that requires the signature count to be at least slot 2 (getRequired, 2) and at most slot 1 (owner count, 3), recovers each signature with the precompile at address 1 with all remaining gas, and requires each recovered address to be flagged in the owner mapping (slot 0) and all to be distinct. CALLER appears only in the payable fallback's deposit event; the caller never counts as an owner. The runtime's three SSTOREs all increment slot 3 (the spend nonce) after a successful check; no SSTORE writes the owner mapping, owner count or threshold, and there is no DELEGATECALL, CALLCODE or SELFDESTRUCT. ETH payouts use a 2,300-gas transfer; the wallet holds no ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 398 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: CALLER is read only in the deposit fallback.
- Ruled out: a way to replace owners or the threshold: the only SSTOREs increment slot 3; no DELEGATECALL (disassembly).
- Ruled out: owners already with real code: all three owners are empty accounts at the block.
- Ruled out: the 397 other addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
