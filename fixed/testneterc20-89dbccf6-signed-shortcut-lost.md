---
id: testneterc20-89dbccf6-signed-shortcut-lost
format: 2
title: AAA test token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  name: TestnetERC20
  code: verified
  code_url: https://etherscan.io/address/0x89dbccf620c78de2edacb556c0e98377895b5f8c#code
  copies: 2
  family: 1014c12f80d1685bb00e7ebb554c291d
  upgradeable: 'no'
  admin: '0x69df62ccfabc8cda75c895ab19184a93f5e76344'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: contract-name
  source: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  file: contracts/TetherToken.sol
  line: 12
  has: contract TestnetERC20 is IERC20WithPermit, ERC20, Ownable {
  says: the verified contract is named TestnetERC20
  for:
  - what
- id: symbol
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: symbol()(string)
  is: AAA
  says: the token's symbol is AAA
  for:
  - what
- id: permit-recover
  source: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  file: contracts/TetherToken.sol
  line: 67
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit recovers the signer with ecrecover and requires it to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  file: contracts/TetherToken.sol
  line: 56
  has: require(owner != address(0), 'INVALID_OWNER');
  says: permit refuses a zero owner, so a zero recovery never matches
  for:
  - what
- id: zero-revert
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xbe4d0eab5ff6d1beec30abe6e55c5d6ce71777ec'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNATURE
  says: a permit whose signature recovers to zero (v = 0) reverts with INVALID_SIGNATURE
  for:
  - what
- id: approve
  source: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  file: '@aave/core-v3/contracts/dependencies/openzeppelin/contracts/ERC20.sol'
  lines:
  - 139
  - 140
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: totalSupply()(uint256)
  is: '9990000000000000000000000'
  says: 9.99e24 units exist at the block
  for:
  - what
- id: holder-bal
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe4d0eab5ff6d1beec30abe6e55c5d6ce71777ec'
  is: '9990000000000000000000000'
  says: one account holds all 9.99e24 units at the block
  for:
  - what
- id: supply-then
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: totalSupply()(uint256)
  at: 22730961
  is: '9990000000000000000000000'
  says: the supply was the same 9.99e24 units at block 22,730,961
  for:
  - what
- id: holder-bal-then
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe4d0eab5ff6d1beec30abe6e55c5d6ce71777ec'
  at: 22730961
  is: '9990000000000000000000000'
  says: that account held all 9.99e24 units at block 22,730,961
  for:
  - what
- id: holder-bal-before
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe4d0eab5ff6d1beec30abe6e55c5d6ce71777ec'
  at: 22730960
  is: '0'
  says: that account held none at block 22,730,960
  for:
  - what
- id: holder-nonce
  nonce: '0xbe4d0eab5ff6d1beec30abe6e55c5d6ce71777ec'
  is: 0
  says: the holder has sent no transaction, so it has not transferred or approved directly
  for:
  - what
- id: holder-code
  code: '0xbe4d0eab5ff6d1beec30abe6e55c5d6ce71777ec'
  is: empty
  says: the holder's account has no code
  for:
  - notes
- id: holder-permit-nonce
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: nonces(address)(uint256)
  args:
  - '0xbe4d0eab5ff6d1beec30abe6e55c5d6ce71777ec'
  is: '0'
  says: the holder has used no permit
  for:
  - what
- id: owner
  call: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  fn: owner()(address)
  is: '0x69DF62CCfABC8CdA75C895ab19184a93f5e76344'
  says: the owner is 0x69df...6344
  for:
  - notes
- id: owner-eoa
  code: '0x69df62ccfabc8cda75c895ab19184a93f5e76344'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x69df62ccfabc8cda75c895ab19184a93f5e76344'
  is: 17
  says: the owner has sent 17 transactions, so its key is live
  for:
  - notes
- id: mint-to
  source: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  file: contracts/TetherToken.sol
  lines:
  - 88
  - 91
  has: function mint(address account, uint256 value) public virtual onlyOwner returns (bool) {
  says: the owner can mint to any account
  for:
  - notes
- id: mint-tx
  tx: '0x1f4701b4d64397ca44c1acb5450d65a93e9d7ad671250d1a0b10d84e48cf6da7'
  to: '0x89dbccf620c78de2edacb556c0e98377895b5f8c'
  ok: true
  says: a mint call to this token in block 22,730,427 succeeded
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
- who: r-89dbccf6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestnetERC20 (AAA): permit accepts only when ecrecover returns the owner, so a holder with code
    gets INVALID_SIGNATURE; approve stays open; no ERC-1271. Live: a fresh-key permit succeeds. The owner (EOA,
    nonce 17) can mint. The whole supply has sat at one no-code account since block 22,730,961; no price, so value
    bash. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit guards and approve confirm PQ-19's live signed shortcut and surviving direct approval; pinned reads support supply and holder claims, and no duplicate is listed."
  claims: "c2a0d8d04ef149ab9f088f51c7ad403fc55283bb0e36b7da77b5b9fb5e3cecb9"
related: []
---

## What happens

This AAA test token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. All its supply has sat at one account since block 22,730,961.

## Evidence

- [permit](https://etherscan.io/address/0x89dbccf620c78de2edacb556c0e98377895b5f8c#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (TestnetERC20, lines 47-70) requires a non-zero owner (line 56) and an unexpired deadline (line 58), builds the EIP-712 digest with the owner's nonce, and requires ecrecover to return the owner (line 67) before it bumps the nonce and sets the allowance. It has no pause or other guard, so the signed path is live at the block. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; since the owner cannot be zero, permit then reverts with INVALID_SIGNATURE, the same revert a zero recovery gives today. approve (ERC20, lines 139-140) sets the same allowance for the caller with no signature, so the act stays open by a direct call. There is no ERC-1271 branch. The contract is not a proxy. Its owner 0x69df...6344 is an account without code that has sent 17 transactions; it can mint to any account (lines 88-91). totalSupply is 9.99e24 units at the block and was the same at block 22,730,961; 0xbe4d...77ec held none at block 22,730,960, held all of it at block 22,730,961 and holds all of it at the block. That account has no code, has sent no transaction and has used no permit, so none of the supply has moved since.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 47-70).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and permit is checked in the same call that uses it; nothing breaks with nobody migrating.
- Ruled out: a closed or dormant path: permit has no pause, phase or signer to unset, and the owner is a live account that can mint to new holders.
- Ruled out: a fake recovery for the zero address: permit refuses a zero owner (line 56).
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
