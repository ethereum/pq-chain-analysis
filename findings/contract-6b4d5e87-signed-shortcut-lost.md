---
id: contract-6b4d5e87-signed-shortcut-lost
format: 2
title: Dtest token holders lose signed permit approvals once accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b4d5e87cad16579141ecab7fa19929f0c774088#code
  copies: 1
  upgradeable: 'no'
  admin: '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  is: contract
  bytes: 15146
  says: the address holds 15,146 bytes of real code
  for:
  - what
- id: permit-sel
  selector: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit
  for:
  - what
- id: approve-sel
  selector: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - what
- id: permit-typehash
  bytecode: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit(owner,spender,value,nonce,deadline) type
  for:
  - what
- id: recover
  bytecode: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  has: 60208060805f60015afa93853d5103610a3057
  says: permit calls the ecrecover precompile with all remaining gas and jumps to the revert unless the returned
    address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-permit
  bytecode: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  has: 63ddafbaef5f526004601cfd
  says: the mismatch branch reverts with InvalidPermit()
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  bytecode: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  has: 602052637f5e9f20600c52335f52
  says: approve stores the allowance keyed by the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no ERC-1271 path
  for:
  - what
- id: no-1271-legacy
  selector: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the token has no legacy ERC-1271 path
  for:
  - what
- id: symbol
  call: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  fn: symbol()(string)
  is: Dtest
  says: the token's symbol is Dtest
  for:
  - what
- id: supply
  call: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  fn: totalSupply()(uint256)
  is: '2208069'
  says: the token has a supply of 2,208,069 raw units
  for:
  - what
- id: self-balance
  call: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  is: '0'
  says: the contract holds none of its own supply
  for:
  - what
- id: code-here-notes
  code: '0x6b4d5e87cad16579141ecab7fa19929f0c774088'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b4d5e87, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified token read from bytecode (candidate); supply held outside the contract, holders not identified,
    whose empty. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks pass: permit recovers via precompile 1 and reverts InvalidPermit on mismatch, no 1271 selector; approve stores the allowance for CALLER, so the direct path stays."
  claims: "a572c79f51ca2ea8337a0fc3d0e2d8945d9e729ca9736fb887e23bea0649bdbb"
related: []
---

## What happens

Dtest is an ERC-20 token whose permit sets an allowance only when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. That holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x6b4d5e87cad16579141ecab7fa19929f0c774088#code) recovers the signer with ecrecover and reverts unless it equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. The dispatcher holds a Solady-style ERC-20 (permit 0xd505accf, approve 0x095ea7b3, nonces, DOMAIN_SEPARATOR), Ownable with ownership handover, initialized(), and hook callback selectors (beforeSwap, afterSwap, unlockCallback, poolManager). permit (entry 0x0891) checks the deadline (PermitExpired 0x1a15a3cc), builds the EIP-712 digest with the Permit typehash and the owner's nonce, and calls precompile 1 with gas() (offset 0x09e8). It compares the returned address with owner and reverts InvalidPermit (0xddafbaef) on a mismatch; otherwise it bumps the nonce and stores the allowance under seed 0x7f5e9f20. Under EIP-8151 an owner with real code recovers nothing, the comparison fails and permit reverts. approve (entry 0x2225) stores the same allowance for CALLER with no signature. There is no code-size branch and no ERC-1271 selector. At the block the symbol is Dtest, the total supply is 2,208,069 raw units and the contract holds none of it itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: permit forwards GAS to the precompile (bytes 60208060805f60015afa), so nothing breaks with nobody migrating.
- Ruled out: other recoveries: the runtime has seven STATICCALLs; only the one in permit targets address 1, the others call decimals() and balanceOf(this) on other contracts.
- Ruled out: an ERC-1271 path or code-size branch in permit: neither isValidSignature selector is in the code, and no EXTCODESIZE lies between the permit entry and its recovery.
- Ruled out: an unused address: the total supply is 2,208,069 raw units at the block and the contract holds none of it, so the supply sits with other accounts; who they are is not read, so whose stays empty.
- Ruled out: use: the dossier records no call in the 90 days to the block and no recovery on record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
