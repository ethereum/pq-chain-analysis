---
id: contract-8fd56c1f-signed-shortcut-lost
format: 2
title: UNICORN holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder can still approve by a direct call, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  code: bytecode
  code_url: https://etherscan.io/address/0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8#code
  copies: 3
  family: da9c4dd68660e044cd7ab0575b112864
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops working once their accounts take real code, and that they can still call
  approve themselves.
evidence_level: bytecode
checks:
- id: name
  call: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  fn: name()(string)
  is: UNICORN
  says: the token is named UNICORN
  for:
  - what
- id: permit-sel
  selector: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  fn: approve(address,uint256)
  says: the token has an approve function
  for:
  - what
- id: typehash
  bytecode: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  has: 5afa1580156106b8573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b038116158015906106ee5750876001600160a01b0316816001600160a01b0316145b61072b
  says: permit calls the recovery precompile with all remaining gas and requires the recovered address to be non-zero
    and equal to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  has: 6d24a72b20a624a22fa9a4a3a722a960911b
  says: a failed signer check reverts with INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  has: 631626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  has: 335f8181526004602090815260408083206001600160a01b0387168085529252808320859055
  says: approve writes the caller's allowance for the spender with no other condition
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: supply
  call: '0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion tokens are in supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8fd56c1f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UNICORN token (unverified): permit recovers with ecrecover and requires the owner, no ERC-1271
    path; approve stays open by direct call. A holder that takes real code loses only permit: INFORMATIONAL PQ-19
    (re-rated from LOW), candidate (bytecode). Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and invalid show permit needs the ECDSA signer to be the holder, with no ERC-1271 path; approve-direct leaves approve open"
  claims: "97541276f99e8084adb7e90f87993b46e83352d7c46b18a7d7637010b930f300"
related: []
---

## What happens

This UNICORN token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code no longer passes the permit check; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [The code](https://etherscan.io/address/0x8fd56c1f60efff25484f28a4d0caa3c4e231c1b8#code) accepts a permit only if the signature recovers to the holder, with no ERC-1271 path; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode at the block. permit (0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), increments the owner's nonce, hashes the EIP-2612 Permit typehash with the stored domain separator, and calls the ecrecover precompile with all remaining gas (GAS STATICCALL). It then requires the recovered address to be non-zero and equal to the owner argument, else reverts INVALID_SIGNER, and writes allowance[owner][spender]. approve (0x095ea7b3) writes allowance[msg.sender][spender] with no other condition and emits Approval. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; approve is unaffected. The code has no other guard on these paths (no pause, no owner role); launchpad() and creator() only return immutable addresses.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile is called with GAS, all remaining gas (bytecode 5afa before the signer check).
- Ruled out: an ERC-1271 path for holders with code: the ERC-1271 selector 0x1626ba7e is not pushed anywhere in the code.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the code has no upgrade function; nothing needs one, since holders keep approve.
- Ruled out: this address is in use: 1e9 tokens in supply and calls in the 90 days to the block; the dossier counts 2 other addresses running this code, which could not be listed without logs and are not named here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
