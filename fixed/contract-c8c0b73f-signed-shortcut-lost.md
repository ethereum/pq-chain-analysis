---
id: contract-c8c0b73f-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  code: bytecode
  code_url: https://etherscan.io/address/0xc8c0b73f16546b63348e1fc06400b685b6e72cd2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: 'Tell holders to approve by a direct call: permit stops working once their account takes real code.'
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: rec
  bytecode: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  has: 60a43560405260c43560605260208060805f60015afa93853d51036107a557
  says: permit STATICCALLs precompile 1 with all gas and jumps to the InvalidPermit revert unless the result equals
    the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inv
  bytecode: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  has: 5b63ddafbaef5f526004601cfd
  says: the jump target reverts with InvalidPermit() (0xddafbaef)
  for:
  - evidence-1
  - what
- id: exp
  bytecode: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  has: 4283106107b257
  says: 'permit reverts PermitExpired when the deadline is before the block''s timestamp: a per-call guard'
  for:
  - notes
- id: no1271
  bytecode: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271-shifted
  bytecode: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  has: 0b135d3f
  absent: true
  says: nor its shifted form, as newer SignatureChecker builds compile it
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - evidence-2
  - what
- id: appr
  bytecode: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  has: 637f5e9f20600c52335f52806034600c2055
  says: approve stores the allowance in the slot keyed by CALLER (the sender), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  is: contract
  bytes: 8588
  says: the contract's code is in place at the block
  for:
  - what
- id: supply
  call: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  fn: totalSupply()(uint256)
  args: []
  is: '999402300204322450283513698'
  says: tokens exist at this address, so it is set up and used here
  for:
  - justification
- id: domain
  call: '0xc8c0b73f16546b63348e1fc06400b685b6e72cd2'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0x680e2d19325e0af3dec7a7232edbb01712e85ef3b629d555d022a104ae61c487'
  says: permit signs for this address on chain 1 with the EIP-712 domain the code builds
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8c0b73f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose signed permit approvals. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 1 and reverts InvalidPermit unless it equals the owner (rec, inv), no 1271 selector, approve keys the allowance on CALLER (appr); all passed at the block"
  claims: "85018869ffc98ff36fe5b8209fea9172c57eeb1326c0b8359251544a16b3bb03"
related: []
---

## What happens

This ERC-20 token lets a holder approve a spender with a signed permit, checked only by recovering the signer's ECDSA key. A holder whose account takes real code loses permit; a direct approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc8c0b73f16546b63348e1fc06400b685b6e72cd2#code) calls ecrecover and reverts unless it returns the owner; the code asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0xc8c0b73f16546b63348e1fc06400b685b6e72cd2#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified runtime (8,588 bytes) read as bytecode. permit (0xd505accf, entry 0x05cb) checks the deadline against TIMESTAMP (reverts PermitExpired), refuses a Permit2 spender with a finite value, reads the owner's nonce, builds the EIP-712 digest with a constant name hash, then STATICCALLs precompile 1 with all gas (0x075e) and reverts InvalidPermit unless the returned address equals the owner; on success it bumps the nonce, stores the allowance and logs Approval. approve (0x095ea7b3, entry 0x15ed) stores the allowance under CALLER with the same Permit2 rule and no signature. Read from the bytecode, the permit path checks no pause, flag, window, cap or owner setting; its guards are per call (deadline, the holder's nonce, the Permit2 rule), so it is live while the code is there. At the block the code is in place and DOMAIN_SEPARATOR matches this address on chain 1, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor its unshifted form 0x0b135d3f is in the code.
- Ruled out: a fixed gas amount (PQ-14): the precompile gets GAS, all remaining gas.
- Ruled out: an unused implementation: no proxy points here in the dossier, and the address holds its own token supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
