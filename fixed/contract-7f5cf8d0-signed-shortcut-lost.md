---
id: contract-7f5cf8d0-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its own account to real code; approve and delegate stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f5cf8d005bee9333818c7a2fe73debe08a105e3#code
  copies: 16
  family: c03ad8b12b6748f9d36e5fd591071c68
  upgradeable: 'no'
  admin: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: code
  code: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  is: contract
  bytes: 11455
  says: the address runs 11,455 bytes of real code at the block
  for:
  - what
- id: permit
  selector: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the permit selector
  for:
  - evidence-1
- id: dbs
  selector: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the delegateBySig selector
  for:
  - evidence-2
- id: approve
  selector: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  fn: approve(address,uint256)
  says: the code dispatches approve, the direct call beside permit
  for:
  - action
  - justification
  - what
- id: delegate
  selector: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  fn: delegate(address)
  says: the code dispatches delegate, the direct call beside delegateBySig
  for:
  - evidence-2
- id: no1271
  selector: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: name
  call: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  fn: name()(string)
  is: LA Weather Test2
  says: the token's name as the chain returns it
  for:
  - what
- id: ecrecover
  bytecode: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  has: 82805260015afa15611b0e57
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: permittype
  bytecode: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash for permit
  for:
  - evidence-1
  - what
- id: permitcmp
  bytecode: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  has: 5b946001600160a01b03861603611ca957611954939450612421565b6325c0072360e11b
  says: permit approves only when the recovered address equals the owner, else reverts ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbstype
  bytecode: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  has: 7fe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code hashes the Delegation typehash used by delegateBySig
  for:
  - action
  - evidence-2
  - what
- id: dbsnonce
  bytecode: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  has: 5b90506301d4b62360e61b
  says: delegateBySig reverts InvalidAccountNonce when the nonce is not the signer's next one
  for:
  - evidence-2
- id: delegatecaller
  bytecode: '0x7f5cf8d005bee9333818c7a2fe73debe08a105e3'
  has: 5b3361232b56
  says: delegate passes the caller to the same internal delegation step
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f5cf8d0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it addresses holders, not the contract''s team; it should read like ''Tell holders that
    permit and delegateBySig stop once their account takes real code; direct approve and delegate calls keep working.''
    Everything else on the card holds.'
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token LA Weather Test2, read from its bytes: permit and delegateBySig recover with
    ECDSA only, beside approve and delegate for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; a candidate at bytecode level. The refuter disagreed only on the action, which addressed holders. Correction
    by the reader: the action now tells the team what to tell holders; no claim changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show permit and delegateBySig comparing the recovered signer (permitcmp, dbstype), no ERC-1271; approve and delegate take the caller (approve, delegatecaller)"
  claims: "6de5bb24676d314ee7cd6d2d63cd0e5e7eb0a564d3c6ac9c196aa6262296f896"
related: []
---

## What happens

The token LA Weather Test2 lets a holder approve a spender or delegate votes by an ECDSA signature, or by calling approve or delegate directly. The signed paths never ask a signer through ERC-1271, so a holder whose account takes real code loses them; an EIP-7702 delegation keeps working.

## Evidence

- In the [unverified code](https://etherscan.io/address/0x7f5cf8d005bee9333818c7a2fe73debe08a105e3#code), permit recovers the signer with ecrecover and reverts unless it equals the owner.
- In the [same code](https://etherscan.io/address/0x7f5cf8d005bee9333818c7a2fe73debe08a105e3#code), delegateBySig moves the votes of whoever signed; delegate does it for the caller.

## Reviewer notes

### Mechanism

Read from the runtime code at the block (unverified; the shape is OpenZeppelin 5 ERC20Permit and ERC20Votes). permit (0xd505accf, entry 0x1300, body 0x1be9) reverts past the deadline, bumps nonces[owner] (slot 8), hashes the Permit typehash under the EIP-712 domain and calls tryRecover (0x2821): s-range check, then STATICCALL to precompile 1 with all gas. At 0x1c8e a recovered address other than owner reverts ERC2612InvalidSigner; otherwise _approve (0x2421) sets the allowance. delegateBySig (0xc3cda520, body 0x11d4) reverts past the expiry, hashes the Delegation typehash, recovers the signer, requires nonce == nonces[signer]++ (InvalidAccountNonce otherwise) and calls _delegate(signer, delegatee) at 0x232b. delegate(address) calls the same _delegate with CALLER (0x0a0c). A zero recovery reverts ECDSAInvalidSignature. The guards are the deadline or expiry the signer chose, the signer's own nonce and the signature; no owner setting gates either path. The token's name() returns LA Weather Test2.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path, the isValidSignature selector is absent and the code's only STATICCALL goes to precompile 1 (disassembly of the code at the block).
- Ruled out: a pause or owner guard on the signed paths, neither _approve (0x2421) nor _delegate (0x232b) reads the pause flag in slot 5 or the owner.
- Ruled out: a fixed gas amount for the recovery, the STATICCALL forwards all remaining gas (GAS opcode), so this is not a gas fault.
- Ruled out: a proxy or 7702 delegation, the tool read none (proxy_of null, delegation null, upgradeable no).
- Ruled out: verified source at Sourcify (no match) and Etherscan (not verified), asked 2026-12-14; the 15 other addresses of this code were not read for this row.

### Questions

- Is the address in use? The dossier's 90-day read shows no call to it, while the study's row says 2 transactions in 90 days, last on 2026-08-24; only a transaction list or logs can settle which is right.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
