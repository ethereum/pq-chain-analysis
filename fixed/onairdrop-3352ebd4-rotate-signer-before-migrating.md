---
id: onairdrop-3352ebd4-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if a future operator's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator moves its account to real code; the owner can add a fresh operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  name: ONAirdrop
  project: orochi-network
  code: verified
  code_url: https://etherscan.io/address/0x3352ebd401b621b4171846a3367e16fbc3efc7b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add operators with fresh keys; replace any operator with addOperator and removeOperator before its account
  takes real code.
evidence_level: source
checks:
- id: team
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  line: 3704
  has: '@title Orochi Network Airdrop'
  says: the verified source names Orochi Network as its author
  for:
  - project
  - what
- id: claim
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  lines:
  - 3730
  - 3735
  has: _claim(ecdsaProof, msg.sender, amount);
  says: claim pays the caller through _claim
  for:
  - what
- id: recover
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  lines:
  - 3622
  - 3624
  has: .recover(ecdsaProof);
  says: the signer of a claim is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: opcheck
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  lines:
  - 3627
  - 3629
  has: if (!operatorMap[signer]) {
  says: the claim reverts unless the recovered signer is a stored operator
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  line: 3632
  has: _getToken().transfer(beneficiary, amount)
  says: a valid claim transfers ON tokens to the beneficiary, the caller
  for:
  - what
  - whose
- id: add
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  line: 3744
  has: function addOperator(address[] calldata listOperator) external onlyOwner {
  says: the owner can add operators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  lines:
  - 3752
  - 3755
  has: _removeOperator(listOperator);
  says: the owner can remove operators
  for:
  - action
  - evidence-2
- id: owner
  call: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  fn: owner()(address)
  is: '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: token
  call: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  fn: getToken()(address)
  is: '0x33f6be84becff45ea6aa2952d7ef890b44bfb59d'
  says: the token the airdrop pays
  for:
  - notes
- id: bal
  call: '0x33f6be84becff45ea6aa2952d7ef890b44bfb59d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  is: '0'
  says: the airdrop holds no ON tokens at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  is: '0'
  says: the airdrop holds no ETH at the block
  for:
  - notes
- id: tge
  call: '0x059ae3e163aba361e6c4a0beec4891bd36eb19e3'
  fn: isTGE()(bool)
  is: 'true'
  says: the vesting contract reports the TGE started, so claims are open
  for:
  - notes
- id: noadd
  logs: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  topic: '0x4c141abccf173677929dea054f218ed87362117834a8869ec9f68d8bdaaea1dc'
  from: 23595515
  count: 0
  says: 'no AddOperator event from the deployment to the block: no operator was ever set'
  for:
  - evidence-3
  - justification
  - what
- id: emit
  source: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  file: ONAirdrop.sol
  lines:
  - 3590
  - 3594
  has: emit AddOperator(listOperator[i]);
  says: every operator set emits AddOperator
  for:
  - evidence-3
  - justification
  - what
- id: ownerop
  call: '0x3352ebd401b621b4171846a3367e16fbc3efc7b2'
  fn: isOperator(address)(bool)
  args:
  - '0x3cd986f0756cf2c1a401487222c177ff963f27a0'
  is: 'false'
  says: the owner is not an operator
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-110, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Orochi Network ONAirdrop: claims pay ON only on an ECDSA signature from an owner-set operator
    (no ERC-1271 path); the owner, an account without code, can add and remove operators. A migration notice: LOW
    re-rated INFORMATIONAL, impact liveness. Corrections by the reader: the refuters objected that the card did
    not say whether any operator exists. A logs check of AddOperator from deployment (23,595,515) to the block shows
    none was ever set, so the card now says no claim can pass today and the airdrop is dormant until the owner adds
    one; the dormancy question was dropped. What happens was shortened to fit. It holds 0 ON and 0 ETH.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: _claim (ONAirdrop.sol:3622-3629) recovers an ECDSA signer and requires operatorMap[signer]; owner-only addOperator (3744) can replace it. No operator was set (deploy block 23,595,515 has only OwnershipTransferred)."
  claims: "2dd0196b78e21f234917fcd6aaa6d88b62f332d625f1f2ba16dba56259b6fbd2"
related: []
---

## What happens

Orochi Network's airdrop pays ON tokens to a caller only with an ECDSA signature from an operator the owner sets. No operator has been set since deployment, so no claim can pass today. If the owner adds one whose account later takes real code, claims stop; an EIP-7702 delegation keeps working.

## Evidence

- [_claim](https://etherscan.io/address/0x3352ebd401b621b4171846a3367e16fbc3efc7b2#code) recovers the signer with ECDSA and reverts unless it is a stored operator.
- [addOperator and removeOperator](https://etherscan.io/address/0x3352ebd401b621b4171846a3367e16fbc3efc7b2#code) let the owner replace the operators.
- [No AddOperator event](https://etherscan.io/address/0x3352ebd401b621b4171846a3367e16fbc3efc7b2#events) from deployment to the block: no operator was ever set.

## Reviewer notes

### Mechanism

claim (line 3730) requires the TGE of the vesting contract 0x059ae3e1... (isTGE true at the block) and calls _claim with msg.sender as beneficiary. _claim (lines 3616-3641) hashes beneficiary, amount, nonce, this address and chain id, recovers the signer with OpenZeppelin ECDSA.recover (which reverts on a zero result, lines 3481-3483 and 3516), and reverts with InvalidProofSigner unless operatorMap[signer] is true. It then transfers ON to the caller. Under EIP-8151 an operator whose account has real code recovers to nothing, so its signatures revert. addOperator and removeOperator (lines 3744-3756) are onlyOwner; the owner at the block is an EOA with no code and nonce 61. There is no ERC-1271 path and no owner withdraw of tokens. _addOperator emits AddOperator for every operator it sets (lines 3590-3593); no AddOperator log exists from the deploy block 23,595,515 to the pinned block, so no operator was ever set and the airdrop is dormant until the owner adds one. The airdrop holds 0 ON and 0 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an operator with code: _claim calls only ECDSA.recover (lines 3622-3628).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call in Solidity, lines 3481.
- Ruled out: a proxy or upgrade path: the scaffold found none; the operators are a storage mapping with owner setters.
- Ruled out: a dead owner: owner() is an EOA with no code and 61 transactions at the block.

### Questions

- Has the contract ever held any token other than ON or ETH? At the block it holds 0 ON and 0 ETH; no transfer scan was run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
