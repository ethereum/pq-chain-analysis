---
id: pendleaurawethwstethsy-8267fdab-signed-shortcut-lost
format: 2
title: Yield token holders lose permit if their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'A notice: a holder loses permit only by moving its account to real code, and approve stays open
  to it.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  name: PendleAuraWethWstethSY
  code: verified
  code_url: https://etherscan.io/address/0x8267fdabd1b8c8645138f2de5b0fe24988dc9820#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts move to real code.
evidence_level: source
checks:
- id: permit-entry
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 44
  has: ) public virtual override {
  says: permit is public and carries no modifier such as a pause
  for:
  - what
- id: permit-deadline
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the signer's own deadline is the only time limit on permit
  for:
  - what
- id: permit-nonce
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 48
  has: abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)
  says: the signed message includes the owner's nonce, which permit consumes
  for:
  - what
- id: permit-recover
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 54
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner, whose allowance is then set
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a call to the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 145
  - 147
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 277
  - 287
  has: _allowances[owner][spender] = amount;
  says: _approve, shared by permit and approve, only rejects zero addresses and stores the allowance
  for:
  - action
  - evidence-2
  - what
- id: permit-selector
  selector: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: no-1271
  bytecode: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no-1271-shl
  bytecode: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector in its one-bit-shifted form
  for:
  - evidence-1
  - what
- id: supply
  call: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  fn: totalSupply()(uint256)
  is: 800673439464782366
  says: shares are outstanding at the block, so the address is in use
  for:
  - notes
- id: paused
  call: '0x8267fdabd1b8c8645138f2de5b0fe24988dc9820'
  fn: paused()(bool)
  is: false
  says: the owner's pause is off at the block (it does not act on permit in any case)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8267fdab, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Yield token holders lose permit if their
    accounts move to real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:36-57) needs only deadline, nonce and ECDSA signer == owner, no 1271 in code; approve (PendleERC20.sol:145-149) does the same act directly; pause only hooks transfers"
  claims: "858ab281f3db2ab182e074cc8166a01c8ede70635173249b6f3dcd29fa2523db"
related: []
---

## What happens

Holders of this yield token can set an allowance by an ECDSA-signed permit or by calling approve. Permit checks only the signature, its deadline and the holder's nonce, so it is live. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x8267fdabd1b8c8645138f2de5b0fe24988dc9820#code) recovers the signer with ECDSA and requires it to be the owner; it never asks an owner with code via ERC-1271.
- [approve](https://etherscan.io/address/0x8267fdabd1b8c8645138f2de5b0fe24988dc9820#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline (line 45), hashes the EIP-712 Permit with the owner's nonce, which it consumes (line 48), recovers the signer with OpenZeppelin ECDSA.recover (line 53, which calls ecrecover at ECDSA.sol line 157) and requires signer == owner (line 54), then calls _approve (PendleERC20.sol, lines 277-287), which only rejects zero addresses and stores the allowance. Neither function carries a modifier: the owner's pause (SYBase.sol, lines 192-204) acts on the transfer hook, not on approvals. approve (PendleERC20.sol, lines 145-149) does the same act for msg.sender with no signature. The contract is deployed with a constructor marked initializer (SYBase.sol, line 28); it is not a proxy implementation and has no external initializer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: none in the source, and neither 0x1626ba7e nor its one-bit shift appears in the runtime code.
- Ruled out: a guard that stops permit at the block: permit and _approve have no modifier, flag, window or cap; pause applies to transfers only.
- Ruled out: an unused implementation: the address is deployed with a constructor and runs its own state; it is not behind a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
