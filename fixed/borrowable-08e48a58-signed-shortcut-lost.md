---
id: borrowable-08e48a58-signed-shortcut-lost
format: 2
title: Tarot pool permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop for holders who move to real code; approve and borrowApprove still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  name: Borrowable
  project: tarot
  code: verified
  code_url: https://etherscan.io/address/0x08e48a587595122f4f4589ea31e5fe88c2910c50#code
  copies: 10
  family: bf00e566a69d89f0cfff58198a03931b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: approve or borrowApprove by direct call, not by signed permit, once your account takes real code.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  file: contracts/TarotERC20.sol
  lines:
  - 137
  - 141
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the signature is recovered with ecrecover and must equal the owner named in the call; there is no ERC-1271
    path
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  file: contracts/TarotERC20.sol
  lines:
  - 148
  - 168
  has: _approve(owner, spender, value);
  says: permit sets the token allowance after the signature check
  for:
  - what
- id: borrow-permit
  source: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  file: contracts/BAllowance.sol
  lines:
  - 46
  - 66
  has: _borrowApprove(owner, spender, value);
  says: borrowPermit sets the borrow allowance after the same signature check
  for:
  - what
- id: approve
  source: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  file: contracts/TarotERC20.sol
  lines:
  - 84
  - 87
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's token allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: borrow-approve
  source: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  file: contracts/BAllowance.sol
  lines:
  - 22
  - 28
  has: _borrowApprove(msg.sender, spender, value);
  says: borrowApprove sets the caller's borrow allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  file: contracts/PoolToken.sol
  lines:
  - 52
  - 70
  has: _mint(minter, mintTokens);
  says: deposits of the underlying mint pool shares to the depositor, so what the pool holds is its lenders'
  for:
  - whose
- id: supply
  call: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  fn: totalSupply()(uint256)
  is: '52390905699157'
  says: pool shares are outstanding at the block
  for:
  - whose
- id: weth
  call: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  fn: underlying()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's underlying token is WETH
  for:
  - what
- id: factory
  call: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  fn: factory()(address)
  is: '0x1cafcb9f3b5a152b1553bc2c688ba6a18054b653'
  says: the pool was initialized by its factory
  for:
  - notes
- id: name
  call: '0x08e48a587595122f4f4589ea31e5fe88c2910c50'
  fn: name()(string)
  is: Tarot Borrowable
  says: the contract names itself a Tarot pool on chain
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08e48a58, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tarot Borrowable (WETH): permit and borrowPermit check plain ecrecover against the named owner,
    no ERC-1271; approve and borrowApprove stay direct; live. LOW to INFORMATIONAL signed-shortcut notice (PQ-19).
    Refuter agrees; verify_card accepted. Project tarot from the on-chain name; nine other copies of this code were
    not judged.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature requires the ecrecover result to equal the owner, no ERC-1271 (ecdsa); approve and borrowApprove are direct (approve, borrow-approve)"
  claims: "e7fe7a8a3322ad8e51762ebac86e8e2bd27bc6a4432bc25e302f2e070a05181b"
related: []
---

## What happens

This Tarot pool lends WETH and lets a holder grant a token allowance or a borrow allowance by a signed permit, checked with plain ecrecover against the owner named in the call. A holder whose account takes real code loses the signed permits; approve and borrowApprove by direct call still work.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x08e48a587595122f4f4589ea31e5fe88c2910c50#code) requires the ecrecover result to equal the owner, with no ERC-1271 path.
- [approve and borrowApprove](https://etherscan.io/address/0x08e48a587595122f4f4589ea31e5fe88c2910c50#code) set the same allowances for the caller without a signature.

## Reviewer notes

### Mechanism

permit (TarotERC20.sol 148-168) and borrowPermit (BAllowance.sol 46-66) call _checkSignature (TarotERC20.sol 109-142), which requires deadline >= block.timestamp, builds the EIP-712 digest with the owner's nonce, calls ecrecover and requires the result to be non-zero and equal to the owner named in the call; then it sets allowance or borrowAllowance. No pause, owner or factory flag guards these functions, so the signed path is live at the block. approve (84-87) and borrowApprove (BAllowance.sol 22-28) set the same mappings for msg.sender. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the signed permits fail for that owner only; an EIP-7702 delegation still recovers. Nothing is locked: redeem, transfer and the direct approvals take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: _checkSignature uses raw ecrecover only, no signature library (TarotERC20.sol 137-141), so no OpenZeppelin or Solady checker is involved.
- Ruled out: an unused implementation: the address is initialized, with factory, WETH underlying and a non-zero totalSupply at the block (calls factory, weth, supply).
- Ruled out: a fixed gas amount: ecrecover is called as the Solidity builtin, which forwards the gas it needs; no replay is listed for this family.
- Ruled out: a signature re-checked later (PQ-15): the permit is checked in the same call that sets the allowance.
- Ruled out: the nine other addresses with this code are separate rows and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
