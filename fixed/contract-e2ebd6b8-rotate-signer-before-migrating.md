---
id: contract-e2ebd6b8-rotate-signer-before-migrating
format: 2
title: Monkai staking claims stop if the claim signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account moves to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  code: bytecode
  code_url: https://etherscan.io/address/0xe2ebd6b835d4284190ef55c884de1632b6de8a52#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
value:
  usd: 289
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the claim signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  fn: signer()(address)
  is: '0x056956a2e776c85abb3f8ebf08d18b2e7bea5acc'
  says: the stored claim signer at the block
  for:
  - evidence-1
- id: signer-slot
  storage: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  slot: '0xb'
  is: '0x000000000000000000000000056956a2e776c85abb3f8ebf08d18b2e7bea5acc'
  says: the signer is kept in storage slot 11
  for:
  - notes
- id: signer-code
  code: '0x056956a2e776c85abb3f8ebf08d18b2e7bea5acc'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: owner
  call: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  fn: owner()(address)
  is: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xf312133fe779fe8a2e2e66198fa3075dbab66b27'
  is: 394
  says: the owner account has sent 394 transactions, so it is live
  for:
  - evidence-2
  - justification
- id: token
  call: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  fn: token()(address)
  is: '0x19d5d2e92815861bae47b2862ca2f6f14936bc05'
  says: the reward token, MONKAI
  for:
  - what
- id: sel-claim
  selector: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  fn: claim(uint256[],uint256[],bytes)
  says: the contract has the signed claim function
  for:
  - what
- id: sel-set
  selector: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  fn: setSigner(address)
  says: the contract has a setSigner function
  for:
  - action
  - evidence-2
- id: cmp
  bytecode: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  has: 600b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166117c7
  says: claim loads the signer from slot 11 to compare it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  has: 5b6000600187878787604051600081526020016040526040516137409493929190614520565b6020604051602081039080840390855afa15
  says: the signature is recovered by a STATICCALL to precompile 1 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: invalid
  bytecode: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  has: 496e76616c6964207369676e61747572652e
  says: the code holds the revert reason 'Invalid signature.'
  for:
  - evidence-1
- id: pay
  bytecode: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  has: 5b50600d60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663a9059cbb33
  says: after the signer check, claim calls transfer on the token in slot 13 to pay the caller
  for:
  - what
- id: set
  bytecode: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  has: 5b611505612a70565b73ffffffffffffffffffffffffffffffffffffffff16611523611b00565b73ffffffffffffffffffffffffffffffffffffffff1614611579576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161157090614742565b60405180910390fd5b80600b60006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner requires the caller to be the owner and then writes the new signer to slot 11
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: claim-tx
  tx: '0x6f277f0ad206d99d27b3e962b451e4dc285e3cc34cda202d2a31a11995b9e685'
  to: '0xe2ebd6b835d4284190ef55c884de1632b6de8a52'
  ok: true
  says: a claim to this contract succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2ebd6b8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Monkai NFT staking contract that pays rewards only on claims ECDSA-signed by the
    stored signer, which the owner (a live key) replaces with setSigner; unstaking needs no signature: INFORMATIONAL
    under PQ-17 (was LOW). Bytecode, so a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks confirm signer() in slot 11, the ECDSA recover compare and 'Invalid signature.' revert, owner-only setSigner with live owner (nonce 394), and claim tx 0x6f27\u2026 calling 0x762f6b38"
  claims: "d003e972c0d075d018d2b012a8deb5c6df372ab39891ac9576b4d285cb515c57"
related: []
---

## What happens

This Monkai NFT contract pays staking rewards in its MONKAI token when a claim carries an ECDSA signature from one stored signer key. If that signer's account moves to real code, claims stop; an EIP-7702 delegation keeps working, and the owner can set a new signer.

## Evidence

- [The code](https://etherscan.io/address/0xe2ebd6b835d4284190ef55c884de1632b6de8a52#code) recovers the claim signature and reverts with "Invalid signature." unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0xe2ebd6b835d4284190ef55c884de1632b6de8a52#code) lets the owner, an account that has sent 394 transactions, replace the signer.
- [A successful claim](https://etherscan.io/tx/0x6f277f0ad206d99d27b3e962b451e4dc285e3cc34cda202d2a31a11995b9e685) shows the signed path in use.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. claim(uint256[],uint256[],bytes) (selector 0x762f6b38, body at 0x16fe) hashes its arguments, loads the signer from slot 11 (0x1730), recovers the signature with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all remaining gas, 0x3751) and reverts with 'Invalid signature.' unless they match (0x17de). It then checks each NFT's owner is the caller and that it is staked, updates the staking timestamps in slot 14's mapping, and transfers MONKAI (token in slot 13) to the caller with transfer (0x19e2). Selector 0xe5482675 (same argument types, body at 0x2426) does the same comparison with slot 11 (0x2458) and also pays with transfer. setSigner(address) (0x14fd) requires owner() (slot 8) == msg.sender, then writes slot 11 (0x157b-0x15b9). At the block the signer is 0x056956a2e776c85abb3f8ebf08d18b2e7bea5acc, an account with no code; the owner is 0xf312133fe779fe8a2e2e66198fa3075dbab66b27, an account with no code and nonce 394.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final isValidSignature selector 0x1626ba7e is not in the code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas (GAS before STATICCALL at 0x3750).
- Ruled out: unstake(uint256[]) and stake(uint256[]) take no signature argument, so staked NFTs do not depend on the signer; only the reward claims do.

### Questions

- Who holds the claim signer key 0x056956a2e776c85abb3f8ebf08d18b2e7bea5acc (it has sent no transaction), and does the team still issue claim signatures? The latest recovery a public table shows is in block 18,975,304.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
