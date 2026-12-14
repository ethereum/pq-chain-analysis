---
id: contract-30587746-signed-shortcut-lost
format: 2
title: OnETH holders whose accounts take real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals and delegation stop for such holders; approve and delegate by direct call still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  code: bytecode
  code_url: https://etherscan.io/address/0x305877466ab8fc0aaac0b7a83e9f33099f9ae865#code
  copies: 12
  family: 1d30d3438e4c752a34777e61495af237
  upgradeable: 'no'
  admin: '0x5cd98fc969864b64640d59e07329419eba363005'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit and delegateBySig stop for accounts with real code, and to call approve or delegate
  directly.
evidence_level: bytecode
checks:
- id: permit-hash
  bytecode: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: deleg-hash
  bytecode: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code holds the vote Delegation typehash
  for:
  - what
- id: sel-permit
  selector: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - what
- id: sel-dbs
  selector: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - evidence-1
  - what
- id: sel-approve
  selector: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  fn: approve(address,uint256)
  says: the code has approve, the direct call for an allowance
  for:
  - action
  - justification
  - what
- id: sel-delegate
  selector: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  fn: delegate(address)
  says: the code has delegate, the direct call for delegation
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: not-paused
  call: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: permit-tx
  tx: '0x3475525ce05942621efe5fe953c96a75abbceb201037dd5d2d6ff741ed40c0fa'
  to: '0x305877466ab8fc0aaac0b7a83e9f33099f9ae865'
  ok: true
  says: a permit call to the token succeeded in block 24,449,946
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30587746, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "50c6583dbd4eebf69fe22a6146d2d817b1706a4d02a2b7eb89cdb9288b24d320"
related: []
---

## What happens

OnETH holders can approve a spender or delegate votes by ECDSA signature (permit, delegateBySig) or by direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. The signed path is live: the token is unpaused and a permit was used in block 24,449,946.

## Evidence

- The [token's code](https://etherscan.io/address/0x305877466ab8fc0aaac0b7a83e9f33099f9ae865#code) has permit and delegateBySig and no ERC-1271 check.
- A [permit transaction](https://etherscan.io/tx/0x3475525ce05942621efe5fe953c96a75abbceb201037dd5d2d6ff741ed40c0fa) set an allowance from a holder's signature.

## Reviewer notes

### Mechanism

Unverified code (17,095 bytes, code hash 0xdb33e88b...893d, matching the dossier). Its selectors and typehashes match an OpenZeppelin ERC20 with Permit, Votes, FlashMint, Pausable, Capped and Ownable: permit (0xd505accf) with the EIP-2612 Permit typehash, delegateBySig (0xc3cda520) with the Delegation typehash, beside approve (0x095ea7b3) and delegate (0x5c19a95c). The code has one STATICCALL in all, and neither the ERC-1271 selector 0x1626ba7e nor its shifted form, so a signature is checked by ecrecover only and compared with the named owner or delegator. Under EIP-8151 a holder whose account takes real code recovers nothing and the signed paths revert for it; the direct calls stay open. Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: the ERC-1271 selector is absent from the code (no-1271).
- Ruled out: a closed path: paused() is false at the block and a permit succeeded in block 24,449,946 (transaction 0x3475525ce05942621efe5fe953c96a75abbceb201037dd5d2d6ff741ed40c0fa); the latest call in the 90 days, block 25,797,535, was a plain transfer.
- Ruled out: a fixed gas amount: the scan found no constant gas for the recovery and no replay of this code fails; the 11 other copies were not read.

### Questions

- Whose tokens are these: one holder (0x26d8db560cf2034d00c0ece5fe921d5799d0c4a7) holds 97 of the 100 tokens and signed the permit to the owner 0x5cd98fc969864b64640d59e07329419eba363005; is that holder the operator or a user?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
