---
id: xpokt-764a726d-signed-shortcut-lost
format: 2
title: xPOKT permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their own account to real code lose permit; approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x764a726d9ced0433a8d7643335919deb03a9a935'
  name: xPOKT
  code: verified
  code_url: https://etherscan.io/address/0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105#code
  proxy_of: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0197a01a7a64a215efefb06268a6fe939068edef'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their account runs real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x764a726d9ced0433a8d7643335919deb03a9a935'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  says: the proxy's EIP-1967 implementation slot points to the xPOKT code
  for:
  - what
- id: supply
  call: '0x764a726d9ced0433a8d7643335919deb03a9a935'
  fn: totalSupply()(uint256)
  args: []
  is: 16777985696614
  says: the token behind the proxy is initialized and has about 16.78 million tokens (6 decimals) in supply at the
    block
  for:
  - what
- id: inherits-permit
  source: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  file: src/xPOKT/xPOKT.sol
  line: 15
  has: ERC20PermitUpgradeable,
  says: xPOKT inherits the OpenZeppelin permit extension
  for:
  - what
- id: permit-open
  source: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit is public with no pause modifier; its only guards are the caller's deadline and the holder's nonce
  for:
  - what
- id: permit-recover
  source: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile that EIP-8151 changes
  for:
  - what
- id: approve-direct
  source: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl-locked
  source: '0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105'
  file: src/xPOKT/xPOKT.sol
  lines:
  - 31
  - 33
  has: _disableInitializers();
  says: the implementation cannot be initialized at its own address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-764a726d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 proxy running xPOKT (the removed implementation 0x0384e7a8), about 16.78M supply: permit
    checked by ECDSA only, approve the direct twin; the pause covers mint and burn, not permit, so it is live. PQ-19
    migration notice, INFORMATIONAL, impact liveness. Row added in review from the implementation''s removal. Refuter
    agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner, approve direct; implementation slot names xPOKT; supply read; pause covers mint and burn only"
  claims: "33e45677f9e4d66401493bccc2b2b48833b7ac4c70bc75c9522171cf8ad7b3f0"
related: []
---

## What happens

This token proxy runs xPOKT code and has supply; its permit sets an allowance when the holder signs with ECDSA, with no pause on that path. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0x0384e7a82b7a9cf1788a782fdccc775bfc8c8105#code) sets the same allowance for the caller, with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to xPOKT, which inherits ERC20PermitUpgradeable. permit checks the deadline, builds the EIP-712 hash with the holder's nonce (consumed), recovers the signer with ECDSAUpgradeable.recover (ecrecover) and requires it to equal the owner argument, then calls _approve. No pause modifier, cap or window sits on permit or _approve; the pause guards only mint, burn and some admin functions. The direct twin is ERC20 approve, which calls the same _approve for msg.sender. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it, while approve keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address with the owner and asks no contract (lines 71-72); the verified source has no isValidSignature.
- Ruled out: a pause on the signed path: permit has no whenNotPaused (line 64), and xPOKT's _beforeTokenTransfer hook is not called by _approve.
- Ruled out: the implementation 0x0384e7a8 as the address in use: its constructor disables initializers; this proxy points to it and is the token users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
