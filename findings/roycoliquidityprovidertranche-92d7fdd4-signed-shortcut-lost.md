---
id: roycoliquidityprovidertranche-92d7fdd4-signed-shortcut-lost
format: 2
title: Royco LP tranche share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92d7fdd4c4a8bf8441e0bd36bf4511b77babf1a4'
  name: RoycoLiquidityProviderTranche
  code: verified
  code_url: https://etherscan.io/address/0x83cada14b11a408b0b47a5ba8b39ed64bfbac2a2#code
  proxy_of: '0x83cada14b11a408b0b47a5ba8b39ed64bfbac2a2'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders by a direct call once their account takes real code; permit then
  fails for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x83cada14b11a408b0b47a5ba8b39ed64bfbac2a2'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x83cada14b11a408b0b47a5ba8b39ed64bfbac2a2'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: kernel-lpt
  call: '0x8794ac95f9a01bd49e6dddcecf1e3f71b79a32f4'
  fn: LIQUIDITY_PROVIDER_TRANCHE()(address)
  args: []
  is: '0x92d7fdd4c4a8bf8441e0bd36bf4511b77babf1a4'
  says: the Royco kernel names this address as its liquidity provider tranche
  for:
  - what
- id: name
  call: '0x92d7fdd4c4a8bf8441e0bd36bf4511b77babf1a4'
  fn: name()(string)
  args: []
  is: Royco Liquidity Provider Tranche srRoyUSDC
  says: the token's name
  for:
  - what
- id: supply
  call: '0x92d7fdd4c4a8bf8441e0bd36bf4511b77babf1a4'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: not-paused
  call: '0x92d7fdd4c4a8bf8441e0bd36bf4511b77babf1a4'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the tranche is not paused at the block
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
- who: r-92d7fdd4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Royco liquidity provider tranche proxy: permit ECDSA only, no isValidSignature; approve
    needs no signature or kernel check; 0 shares in supply. PQ-19 INFORMATIONAL. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer to equal the owner with no ERC-1271; approve takes no signature; supply 0 read at the block"
  claims: "eefea5034b817d406f425b29ed6b556e98bf4b05b4dfee0b5d56931df6e40058"
related: []
---

## What happens

This is the liquidity provider tranche of a Royco market: its shares are a token with permit. Permit sets an allowance only when the ECDSA signer equals the holder, so a holder whose account takes real code loses it. Approve by a direct call still works. No shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x83cada14b11a408b0b47a5ba8b39ed64bfbac2a2#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy runs RoycoLiquidityProviderTranche, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 47-70) reverts only if the deadline passed, recovers the signer with ECDSA.recover over the EIP-712 digest, reverts unless it equals owner, then calls _approve. No pause flag, role check or kernel hook sits on this path: the kernel hook is in _update, which _approve does not call. approve (ERC20Upgradeable lines 143-147) sets the caller's allowance with no signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; an EIP-7702 delegation keeps working. The kernel at 0x8794ac95 names this address as its liquidity provider tranche at the block. totalSupply is 0 at the block, so no holder is affected today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 47-70); the signer is only recovered and compared.
- Ruled out: a closed path: paused() is false at the block, and permit carries no pause check anyway.
- Ruled out: a rated issue: the recovery uses ECDSA.recover with no fixed gas amount, and no other party relies later on a permit signature; the allowance is set in the same call.
- Ruled out: an unused implementation: the proxy's EIP-1967 slot points at 0x83cada14 and the kernel names this proxy as its tranche.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
