---
id: afcvx-8668a15b-signed-shortcut-lost
format: 2
title: afCVX holders lose signed permit approvals once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8668a15b7b023dc77b372a740fcb8939e15257cf'
  name: AfCvx
  project: asymmetry-finance
  code: verified
  code_url: https://etherscan.io/address/0x56664ffccff6bb282cca96808af03d9042e1f799#code
  proxy_of: '0x56664ffccff6bb282cca96808af03d9042e1f799'
  copies: 1
  upgradeable: 'yes'
  admin: '0x263b03bba0bbbc320928b6026f5eaafad9f1ddeb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x8668a15b7b023dc77b372a740fcb8939e15257cf'
  fn: name()(string)
  is: Asymmetry Finance afCVX
  says: the token names Asymmetry Finance on chain
  for:
  - project
  - what
- id: asset
  call: '0x8668a15b7b023dc77b372a740fcb8939e15257cf'
  fn: asset()(address)
  is: '0x4e3FBD56CD56c3e72c1403e103b45Db9da5B9D2B'
  says: the vault's underlying asset is CVX
  for:
  - what
- id: supply
  call: '0x8668a15b7b023dc77b372a740fcb8939e15257cf'
  fn: totalSupply()(uint256)
  is: '438082908439394025194466'
  says: holders hold vault shares at the block
  for:
  - what
  - whose
- id: paused
  call: '0x8668a15b7b023dc77b372a740fcb8939e15257cf'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: permit-recover
  source: '0x56664ffccff6bb282cca96808af03d9042e1f799'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x56664ffccff6bb282cca96808af03d9042e1f799'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 68
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0x56664ffccff6bb282cca96808af03d9042e1f799'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: a holder can set an allowance by calling approve directly
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  selector: '0x56664ffccff6bb282cca96808af03d9042e1f799'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the vault code has no ERC-1271 path
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x56664ffccff6bb282cca96808af03d9042e1f799'
  has: 20c13b0b
  absent: true
  says: the vault code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8668a15b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: afCVX: ECDSA-only permit, direct approve stays. PQ-19 migration notice, INFORMATIONAL (was LOW):
    nothing breaks unless a holder moves its account to real code; the direct call stays. Refuter agreed; check
    accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is bare ecrecover and reverts unless the owner, no ERC-1271 path, approve needs no signature; the vault is in use and not paused"
  claims: "e67fcd541f7734b6e852cfb03f7e9899fcb3c55ad636e966a938ecaacbcd5675"
related: []
---

## What happens

afCVX is Asymmetry Finance's CVX vault share token, and its permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. That holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x56664ffccff6bb282cca96808af03d9042e1f799#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (SimpleProxy) whose implementation is AfCvx 0x56664ffccff6bb282cca96808af03d9042e1f799, an ERC-4626 vault over CVX with OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover, which calls the ecrecover builtin with all remaining gas (ECDSA.sol line 142), reverts with ERC2612InvalidSigner unless the recovered address equals owner (lines 66-69), then sets the allowance. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol line 155) sets an allowance for msg.sender with no signature. At the block the vault is in use and not paused: total supply 438082908439394025194466 shares, totalAssets 582765563576966644066243 CVX units (held in Convex and CLever strategies, not at this address). The owner, who can upgrade through _authorizeUpgrade, is 0x263b03bba0bbbc320928b6026f5eaafad9f1ddeb.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 142), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path: the implementation code holds neither the final nor the legacy isValidSignature selector.
- Ruled out: an unused address: the proxy is initialized and in use, with a total supply of 438082908439394025194466 shares and paused false at the block.
- Ruled out: a signature checked later on behalf of another party: permit only sets an allowance at once; no stored signature is checked again.
- Ruled out: the implementation address itself: its constructor calls _disableInitializers, and this card covers the proxy users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
