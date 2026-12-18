---
id: sbash-605d3e1d-signed-shortcut-lost
format: 2
title: sBASH holders lose signed permits if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a direct approve call still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  name: sBASH
  code: verified
  code_url: https://etherscan.io/address/0x605d3e1de7896c29a75b4e24e42ca6d1ad703809#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 470
  has: address signer = ecrecover(_hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 471
  has: 'require(signer != address(0) && signer == owner, "ZeroSwapPermit: Invalid signature");'
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 463
  has: 'require(block.timestamp <= deadline, "Permit: expired deadline");'
  says: permit's first guard is the deadline given in the call
  for:
  - what
- id: nonce
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 473
  has: _nonces[owner].increment();
  says: each permit uses up the owner's current nonce
  for:
  - what
- id: permit-body
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  lines:
  - 454
  - 475
  has: ) public virtual override {
  says: permit has no modifier; its body (lines 454-475) checks the deadline, the nonce-bound hash and the signer,
    then approves
  for:
  - what
- id: permit-set
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 474
  has: _approve(owner, spender, amount);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-2
  - what
- id: approve-internal
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 707
  has: _allowedValue[owner][spender] = value;
  says: sBASH's _approve, which permit calls, writes the same allowance mapping approve writes
  for:
  - evidence-2
  - what
- id: approve
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 699
  has: function approve( address spender, uint256 value ) public override returns (bool) {
  says: approve is a direct call open to any holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  file: contracts/sbashERC20.sol
  line: 700
  has: _allowedValue[ msg.sender ][ spender ] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: code
  code: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  is: contract
  says: the token's code is deployed at the block
  for:
  - what
- id: staking
  call: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  fn: stakingContract()(address)
  is: '0xfd0610c109cb4e0079f801a190fd2dfc6a84ac50'
  says: the staking contract set by initialize
  for:
  - evidence-3
- id: init
  call: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  fn: initializer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'initialize ran: it clears the initializer'
  for:
  - evidence-3
- id: circ
  call: '0x605d3e1de7896c29a75b4e24e42ca6d1ad703809'
  fn: circulatingSupply()(uint256)
  is: 12947381042338
  says: 12,947.38 sBASH (9 decimals) is held outside the staking contract
  for:
  - evidence-3
- id: staking-code
  code: '0xfd0610c109cb4e0079f801a190fd2dfc6a84ac50'
  is: contract
  says: the staking contract has code at the block
  bytes: 6588
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-605d3e1d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): sBASH''s permit accepts only an ECDSA signature
    from the holder; approve writes the same allowance. Live: initialized, with sBASH held outside the staking contract
    and no pause. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (sbashERC20.sol 454-475) needs ecrecover == owner with no 1271; approve (699-703) writes the same _allowedValue as sBASH's _approve (706-709); staking, init, circ reads in brief settle use"
  claims: "ce85e3f90f90e437ba46d9b891b35c09e0b128ed0bcb04b369eaee69b29ed45b"
related: []
---

## What happens

This sBASH token sets an allowance by an ECDSA-signed permit or by a direct approve call. Permit checks only its deadline, the holder's nonce and the signature. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x605d3e1de7896c29a75b4e24e42ca6d1ad703809#code) recovers the signer with ecrecover and requires it to be the owner named in the call; it never asks ERC-1271.
- [approve](https://etherscan.io/address/0x605d3e1de7896c29a75b4e24e42ca6d1ad703809#code) sets the same allowance from the holder's own account, with no signature.
- The [token](https://etherscan.io/address/0x605d3e1de7896c29a75b4e24e42ca6d1ad703809#code) is set up at this address: its staking contract is set and part of the supply is held outside it.

## Reviewer notes

### Mechanism

permit (sbashERC20.sol 454-475, inherited by sBASH unchanged) requires block.timestamp <= deadline, hashes the EIP-712 Permit struct with the owner's current nonce, recovers with ecrecover and requires signer != 0 and signer == owner, then increments the nonce and calls _approve. sBASH overrides _approve (706-709) to write _allowedValue, the mapping that allowance() (683-685) reads and approve() (699-703) writes from msg.sender. So approve by the holder's own account is the direct twin of permit. permit has no modifier, no pause and no stored flag; its only guards are the deadline and nonce from the call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and the runtime code has neither 0x1626ba7e nor its shifted form 0x0b135d3f.
- Ruled out: a rated issue: ecrecover is the Solidity builtin with all gas forwarded (line 470), so no gas amount is fixed in the code; the signature is used in the call that checks it.
- Ruled out: the address not in use: initialize ran (initializer is zero, stakingContract set) and sBASH is held outside the staking contract at the block.
- Ruled out: an owner switch on the signed path: the manager's functions (setIndex, renounceManagement, pushManagement) do not touch permit or allowances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
