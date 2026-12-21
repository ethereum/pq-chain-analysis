---
id: tbsp-0db8d240-signed-shortcut-lost
format: 2
title: TBSP token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  name: TBSP
  code: verified
  code_url: https://etherscan.io/address/0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell TBSP holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  file: project/contracts/SplitERC20Permit.sol
  lines:
  - 38
  - 41
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature, which recover turns into ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: approve
  source: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  file: project/contracts/SplitERC20.sol
  lines:
  - 158
  - 162
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  file: project/contracts/TBSP.sol
  lines:
  - 51
  - 53
  has: function mint(address to, uint256 amount) public virtual onlyRole(MINTER_ROLE) {
  says: holders of MINTER_ROLE can mint TBSP to any address
  for:
  - what
- id: name
  call: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  fn: name()(string)
  is: TBSP
  says: the token's name is TBSP
  for:
  - what
- id: supply
  call: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  fn: totalSupply()(uint256)
  is: '0'
  says: no TBSP exists at the block
  for:
  - what
- id: minter-deployer
  call: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x931200afcba9df65356dfad4cba65be8926907e2'
  is: 'true'
  says: the deployer holds keccak256("MINTER_ROLE")
  for:
  - what
- id: minter-second
  call: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1bcf55cd0448a157ccca14aa03d8dcd19b2cf2e4'
  is: 'true'
  says: 0x1bcf...f2e4 also holds keccak256("MINTER_ROLE")
  for:
  - what
- id: deployer-eoa
  code: '0x931200afcba9df65356dfad4cba65be8926907e2'
  is: empty
  says: the deployer is an account without code
  for:
  - what
- id: second-eoa
  code: '0x1bcf55cd0448a157ccca14aa03d8dcd19b2cf2e4'
  is: empty
  says: the second minter is an account without code
  for:
  - what
- id: deployer-nonce-then
  nonce: '0x931200afcba9df65356dfad4cba65be8926907e2'
  is: 4
  at: 24884827
  says: the deployer had sent four transactions by block 24,884,827
  for:
  - notes
- id: deployer-nonce-now
  nonce: '0x931200afcba9df65356dfad4cba65be8926907e2'
  is: 4
  says: the deployer has sent nothing since block 24,884,827
  for:
  - notes
- id: second-nonce
  nonce: '0x1bcf55cd0448a157ccca14aa03d8dcd19b2cf2e4'
  is: 0
  says: the second minter has never sent a transaction
  for:
  - notes
- id: not-paused
  call: '0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: nonce1-empty
  code: '0x7d74353b1d2b428ec0b42d75c6642b7819829d37'
  is: empty
  says: the deployer's nonce-1 address holds no code
  for:
  - notes
- id: nonce2-empty
  code: '0x7f9df46a0409a9eab33536c135683d9e06d94d44'
  is: empty
  says: the deployer's nonce-2 address holds no code
  for:
  - notes
- id: nonce3-empty
  code: '0x7117022eb7a9cb8a139a6db9b7cbbeae733c4bee'
  is: empty
  says: the deployer's nonce-3 address holds no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0db8d240, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TBSP token 0x0db8: permit is ECDSA only (ECDSAInvalidSignature on a zero recovery); approve stays
    open. Dormant: total supply 0, not paused; two keys without code hold the minter role and can mint. No later
    copy by the deployer found. whose empty. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit and surviving direct approve; pinned checks establish zero supply, live minters and unpaused state; no duplicate exists."
  claims: "0919c003a28fc789669a1e2c61124f45c7ca5e082c17ebcabdc7d6ede6d942f1"
related: []
---

## What happens

TBSP is a token whose holders can approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No TBSP exists at the block; the deployer and a second key both hold the minter role.

## Evidence

- [permit](https://etherscan.io/address/0x0db8d240352ab9ba9afe46cb6d49bf5869d90e47#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (SplitERC20Permit, lines 21-44) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with OpenZeppelin 5.6.1 ECDSA.recover and requires the recovered address to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; ECDSA.recover then reverts with ECDSAInvalidSignature() (ECDSA.sol lines 191-192 and 276-277), so that owner's permits fail. approve (SplitERC20, lines 158-162) sets the same allowance for the caller with no signature, so the act stays open by a direct call. There is no ERC-1271 branch. At the block totalSupply is 0, so no holder has anything to approve yet; mint (TBSP, lines 51-53) is open to MINTER_ROLE, held by the deployer 0x9312...07e2 and by 0x1bcf...f2e4, both accounts without code, so a mint reopens the path. The deployer's nonce is 4 at block 24,884,827 and at the pinned block, so it has sent nothing since; the second minter's nonce is 0. The contract is not paused, and permit's approval does not pass the pause guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (SplitERC20Permit lines 38-41).
- Ruled out: a rated issue: the recovery uses all gas and no party holds a signature the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: two minter keys without code can still mint, and permit needs no other guard.
- Ruled out: a later deployment of the same token by its deployer: the addresses of the deployer's nonces 1 to 3 hold no code, and its nonce is 4.
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
