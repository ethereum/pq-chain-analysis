---
id: contract-307d6d73-signed-shortcut-lost
format: 2
title: PSHIB holders whose accounts take real code lose permit; approve stays
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  code: bytecode
  code_url: https://etherscan.io/address/0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0418efd9a7b207592024c206989557978a9e642d'
value:
  usd: 23
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  fn: name()(string)
  is: PuppyShibaInu
  says: the token's name on chain is PuppyShibaInu
  for:
  - what
- id: permit-sel
  selector: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches EIP-2612 permit
  for:
  - what
- id: permit-ok
  call: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  data: '0xd505accf000000000000000000000000fa44664ee4874b62497f5b91a654c52a71d45f3d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be1740b3b4d7179f53d37021d73315525e06ece8ec00ea995fe9d157673ba27ac4a691dfab065f31b6a8bea35f4bd00429cd90bfa04dd2e7a86fb6890c9623923'
  is: 0x
  says: a permit signed with ECDSA by a fresh key for its own address succeeds at the block, so the signed path
    is live
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  data: '0xd505accf0000000000000000000000000418efd9a7b207592024c206989557978a9e642d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be1740b3b4d7179f53d37021d73315525e06ece8ec00ea995fe9d157673ba27ac4a691dfab065f31b6a8bea35f4bd00429cd90bfa04dd2e7a86fb6890c9623923'
  reverts_with: '0x4b800e46'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  has: 4b800e46
  says: the code holds the ERC2612InvalidSigner error of OpenZeppelin 5.x ERC20Permit
  for:
  - what
- id: ecdsa-error
  bytecode: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  has: f645eedf
  says: the code holds the ECDSAInvalidSignature error of OpenZeppelin 5.x ECDSA
  for:
  - what
- id: no-1271
  bytecode: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector does not appear in the code
  for:
  - evidence-2
  - what
- id: approve-ok
  call: '0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xfa44664ee4874b62497f5b91a654c52a71d45f3d'
  is: true
  says: a holder can set the same allowance by calling approve directly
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
- who: r-307d6d73, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PuppyShibaInu (PSHIB), unverified: ERC20Permit (OpenZeppelin 5.x errors) recovers with ecrecover
    only, no ERC-1271; approve stays direct; live. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate
    (bytecode). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit succeeds for a fresh key and reverts for another holder, no ERC-1271 (permit-ok, permit-bad, no-1271); approve works directly (approve-ok)"
  claims: "809c4c54e44b0010970df1556f88d98e52abcc827c10f0c27c0ab61ae9bc681f"
related: []
---

## What happens

The PuppyShibaInu token lets a holder approve a spender by calling approve or by signing a permit. Permit accepts only an ECDSA signature that recovers to the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- [Permit](https://etherscan.io/address/0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc#code) succeeds with a fresh key's signature and reverts when the recovered address is not the named holder.
- [The code](https://etherscan.io/address/0x307d6d73a5b803ec2a9f611a37bd33aa76427bfc#code) has no ERC-1271 call, and approve succeeds as a direct call by the holder.

## Reviewer notes

### Mechanism

The code is unverified on Etherscan, Sourcify and Blockscout. Its errors match OpenZeppelin 5.x ERC20Permit (ERC2612InvalidSigner 0x4b800e46, ERC2612ExpiredSignature, ECDSAInvalidSignature 0xf645eedf, OwnableUnauthorizedAccount) and it exposes eip712Domain; the exact minor version is not visible in the bytecode. OpenZeppelin's ERC20Permit uses ECDSA.recover only (no SignatureChecker, no ERC-1271 in any 5.x release), so it does not try ECDSA before ERC-1271: it tries ECDSA alone. permit checks the deadline, recovers the signer of the EIP-712 Permit digest and reverts with ERC2612InvalidSigner unless it equals the owner argument, then sets the allowance. At the block an eth_call of permit with a signature by a fresh key (owner 0xfa44664ee4874b62497f5b91a654c52a71d45f3d, spender 0xdead, value 1, nonce 0, deadline max) returns success, so the signed path is live and nothing (pause, phase flag) guards it; the same signature with another owner reverts with ERC2612InvalidSigner. approve(spender, 1) called from that same holder returns true, so the direct path is open. Under EIP-8151 a holder whose account has real code recovers to nothing and loses only permit; nothing is locked. PQ-19 step 3 holds: the holder can do the same act (set an allowance) by calling approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the 4-byte value 0x1626ba7e is absent from the runtime code.
- Ruled out: a guard that closes permit (pause, ICO phase): a permit signed by a fresh key succeeds in an eth_call at the block, and the selector list has no pause function.
- Ruled out: a rated issue (fixed gas, re-checked signature): the signature is checked in the same call that uses it, and no replay is listed for this code; the dossier lists no copies or dependents.
- Ruled out: verified source: Sourcify returns no match and Blockscout reports the contract unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
