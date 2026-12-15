---
id: frxeth-0000000000da-signed-shortcut-lost
format: 2
title: frxETH permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  name: frxETH
  code: verified
  code_url: https://etherscan.io/address/0x0000000000da9e0e8c2a40510f991cef596ab682#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: recover
  source: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit message with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 65
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call, and then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 58
  - 60
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only guards before the recovery are the signer's own deadline and the holder's nonce
  for:
  - what
- id: ecrecover
  source: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: code
  code: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  is: contract
  says: the token's code is at the address at the block
  for:
  - what
- id: permit-sel
  selector: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - what
- id: no-paused
  selector: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  fn: paused()
  absent: true
  says: the deployed code has no paused() function
  for:
  - what
- id: no-1271
  bytecode: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  has: 1626ba7e
  absent: true
  says: the deployed code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  has: 2c4d74fc
  absent: true
  says: nor in the shifted form some compilers emit for the ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x0000000000da9e0e8c2a40510f991cef596ab682'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'no frxETH exists at the block: the total supply is zero'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-116, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: frxETH at this address is a plain ERC-20 set up at its own address (supply 0 at the block); its
    permit recovers the holder with ECDSA only and approve is the direct twin, so a holder that moves its own account
    to real code loses only permit: PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Action: move
    holders to approve before migrating. Refuter agreed; no corrections. Reader correction after the card check:
    the note''s line range for the owner''s and timelock''s functions in ERC20PermitPermissionedMint.sol was wrong
    (98-131 in a 103-line file) and now reads 62-95; the refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder (recover, match); approve is the direct twin (approve); no pause or ERC-1271 in code; supply read 0"
  claims: "f29146186bf076bffb4ed2ebab25d237147f4e1423752a7d66369e93f9736718"
related: []
---

## What happens

frxETH lets a holder set an allowance by a signed permit, checked with ECDSA against the holder's address. Permit has no pause and runs at the block; the supply is zero. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x0000000000da9e0e8c2a40510f991cef596ab682#code) recovers the signer with ECDSA and requires the holder; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 49-68) checks the deadline, hashes the EIP-712 message with the holder's nonce (consumed in the same call), recovers the signer with ECDSA.recover (ECDSA.sol line 171 calls ecrecover) and requires it to equal the holder named in the call, then calls _approve. No ERC-1271 call exists on this path. The guards are the per-call deadline, the holder's nonce and the non-zero holder and spender in _approve (ERC20.sol lines 315-316); there is no pause, flag or cap. approve (ERC20.sol lines 136-140) sets the same allowance for the caller by a direct call, as do increaseAllowance and decreaseAllowance. The owner and timelock control only minters and the timelock (ERC20PermitPermissionedMint.sol lines 62-95), not permit. At the block the total supply is zero, so no allowance set by permit can move tokens yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares only the ECDSA result (ERC20Permit.sol line 65), and the runtime has neither 0x1626ba7e nor its one-bit-shifted form.
- Ruled out: a pause or switch on permit: no such guard in the source (permit lines 58-67), and no paused() selector in the runtime.
- Ruled out: a proxy or an implementation used by others: the verified contract is a plain token with no delegatecall in its source; the dossier lists no copies and no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
