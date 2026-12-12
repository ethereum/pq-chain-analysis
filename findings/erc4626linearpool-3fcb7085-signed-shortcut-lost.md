---
id: erc4626linearpool-3fcb7085-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344'
  name: ERC4626LinearPool
  label: Balancer Morpho Aave v3 Boosted Pool (WETH)
  code: verified
  code_url: https://etherscan.io/address/0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344#code
  copies: 22
  family: a701a8e3969821e3082e3076d198e0d5
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell pool token holders to call approve directly instead of signing a permit once their account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  lines:
  - 88
  - 91
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover and must equal the named account
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  lines:
  - 51
  - 53
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit approves only after the owner's signature is validated
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 150
  has: _approve(msg.sender, spender, amount);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recovery
  call: '0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344'
  fn: inRecoveryMode()(bool)
  is: true
  says: the pool is in recovery mode at the block
  for:
  - what
- id: supply
  call: '0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344'
  fn: getVirtualSupply()(uint256)
  is: 853510202110748040
  says: about 0.85 pool tokens are outstanding, held by users
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3fcb7085, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer ERC4626LinearPool (bb-ma3-weth) pool token, in recovery mode at the block with about
    0.85 BPT of virtual supply outstanding. permit checks only ecrecover == owner with no ERC-1271 path; approve
    stays open by direct call. A signed shortcut only: PQ-19, re-rated LOW to INFORMATIONAL as a migration notice.
    Fix: holders moving to real code approve directly. Author and refuter agree; project left empty (only the token''s
    own name points to a team); no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit approves only after _isValidSignature's ecrecover equals owner (EOASignaturesValidator.sol:88-91, ERC20Permit.sol:51-53), no ERC-1271; approve (ERC20.sol:148-150) stays"
  claims: "72930475d8c22f958279d3f11528aaa1f9252b6088325b13f6cd608e47fc1c18"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit approves only after ecrecover equals the owner (EOASignaturesValidator.sol:88-91 via ERC20Permit.sol:51-53) with no ERC-1271 branch, and approve sets the caller's allowance unsigned (ERC20.sol:148-150)"
  claims: "72930475d8c22f958279d3f11528aaa1f9252b6088325b13f6cd608e47fc1c18"
related: []
---

## What happens

This Balancer linear pool token lets a holder grant an allowance by a permit, checked only with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The pool is in recovery mode, with tokens outstanding.

## Evidence

- [permit](https://etherscan.io/address/0x3fcb7085b8f2f473f80bf6d879cae99ea4de9344#code) sets an allowance only when ecrecover returns the named owner; approve sets one for the caller without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) hashes the request with the owner's nonce and calls _ensureValidSignature, which in EOASignaturesValidator._isValidSignature (lines 69-92) runs ecrecover and requires the result to be non-zero and equal to the owner, then approves. There is no ERC-1271 branch and no code-size check. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; ERC20.approve (lines 148-151) still sets an allowance for msg.sender. ecrecover is called through Solidity with all remaining gas, so no fixed gas amount is involved. At the block the pool is in recovery mode (inRecoveryMode true), not paused, with a virtual supply of about 0.85 BPT, so holders still hold and can move pool tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _isValidSignature has none (lines 69-92).
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call that forwards all gas.
- Ruled out: unused address: the pool has an outstanding virtual supply at the block (getVirtualSupply), so its tokens are held.
- Ruled out: other signed paths: permit is the only caller of _ensureValidSignature in this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
