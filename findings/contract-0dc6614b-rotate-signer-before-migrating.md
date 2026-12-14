---
id: contract-0dc6614b-rotate-signer-before-migrating
format: 2
title: Claim signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  code: bytecode
  code_url: https://etherscan.io/address/0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 56
  basis: held
activity:
  txs_90d: 14
impact: liveness
evidence_level: executed
checks:
- id: claim
  selector: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  fn: claim((address,address,uint256,uint256,uint256),bytes)
  says: the contract has a claim function taking a request and a signature
  for:
  - what
- id: ecdsa
  bytecode: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  has: f645eedf
  says: the code carries the ECDSAInvalidSignature error of the standard ECDSA library
  for:
  - evidence-2
  - what
- id: role-const
  bytecode: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the code holds the hash of SIGNER_ROLE
  for:
  - what
- id: role-held
  call: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x952797f9bb812728f62e6d9fe578c3ef3c5dda9b'
  is: true
  says: the account recovered in the claim transaction holds the role with this hash
  for:
  - evidence-1
  - what
- id: signer-plain
  code: '0x952797f9bb812728f62e6d9fe578c3ef3c5dda9b'
  is: empty
  says: that signer account has no code
  for:
  - what
- id: paused
  call: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused
  for:
  - what
- id: no1271
  selector: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-2
  - what
- id: claimtx
  tx: '0xa9eb90c42af50ba7ba9a27e28b2c8c353e50680080f6b0212d956ee420df68cb'
  to: '0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05'
  ok: true
  says: a claim call succeeded
  for:
  - evidence-1
  - what
- id: replay-code
  replay: '0xa9eb90c42af50ba7ba9a27e28b2c8c353e50680080f6b0212d956ee420df68cb'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the claim reverts
  for:
  - justification
  - what
- id: replay-deleg
  replay: '0xa9eb90c42af50ba7ba9a27e28b2c8c353e50680080f6b0212d956ee420df68cb'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the claim passes
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0dc6614b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action is empty although grantRole/revokeRole exist for rotating the signer (admin not established);
    not false, only incomplete'
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Claim signer key must be rotated before its account takes real code. PQ-17 INFORMATIONAL (a migration
    notice), was LOW. Filed as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim 0x7c49b901 recovers via ECDSA (f645eedf present), checks hasRole(SIGNER_ROLE) for a codeless signer, unpaused, no 1271 selector; fits PQ-17 INFORMATIONAL as a live candidate."
  claims: "8283cba2eb01974152e118ac72bf15e672939f47dc0227171e2ddc6f1e7b6b7f"
related: []
---

## What happens

Its claim function recovers the signer of a signed request with ECDSA; that signer must hold the signer role. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. A plain account holds the role in a real claim; the contract is not paused.

## Evidence

- [Claim transaction](https://etherscan.io/tx/0xa9eb90c42af50ba7ba9a27e28b2c8c353e50680080f6b0212d956ee420df68cb) signed by an account that holds the signer role.
- [Contract code](https://etherscan.io/address/0x0dc6614bf66f557f296ec2e7a5f112d009cc8d05#code) has no ERC-1271 call and recovers with ECDSA.

## Reviewer notes

### Mechanism

claim(...) (selector 0x7c49b901) builds an EIP-712 digest, recovers the signer with the ECDSA library (staticcall to precompile 1 forwarding all gas, ECDSAInvalidSignature errors present) and checks hasRole(SIGNER_ROLE, recovered). Code is unverified; read from bytecode and the replay. No ERC-1271 selector in the code. Under EIP-8151 recovery of a signer with real code returns nothing, so the claim reverts (replay run eip8151_signer_code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: fixed gas: the recovery call forwards all gas (GAS before STATICCALL), the replay under eip8151 passes.
- Ruled out: holds nothing: not claimed; the contract holds USDT and has ownerWithdraw.

### Questions

- Who holds the default admin role that can grant or revoke the signer role? Role members cannot be listed without logs; the action stays empty until it is known.
- Is every signer a plain account? Only the signer seen in the claim transaction was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
