---
id: ufragments-79f32b67-signed-shortcut-lost
format: 2
title: Holders lose this token's signed approvals once they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79f32b67aee0cd40cb8b1e84bffa90f65ffae85d'
  name: UFragments
  code: verified
  code_url: https://etherscan.io/address/0xf9643c824dd8ed6b7e998216224a27e0827c1baa#code
  proxy_of: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  copies: 2
  family: e059b968e6dc5da0af05a3260afbff75
  upgradeable: 'yes'
  admin: '0xd263a4583d531b433a3bbe5e9e91fe74e8e94897'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code; approve by direct call keeps
  working.
evidence_level: source
checks:
- id: permit-fn
  source: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  file: contracts/UFragments.sol
  line: 364
  has: function permit(
  says: the token has a permit function
  for:
  - what
- id: permit-public
  source: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  file: contracts/UFragments.sol
  line: 372
  has: ) public {
  says: permit is public and carries no modifier
  for:
  - what
- id: permit-recover
  source: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  file: contracts/UFragments.sol
  line: 383
  has: require(owner == ecrecover(digest, v, r, s));
  says: permit accepts the signature only when ecrecover returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  file: contracts/UFragments.sol
  line: 387
  has: _allowedFragments[owner][spender] = value;
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve-fn
  source: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  file: contracts/UFragments.sol
  line: 315
  has: function approve(address spender, uint256 value) external override returns (bool) {
  says: approve is an external function any holder calls directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-set
  source: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  file: contracts/UFragments.sol
  line: 316
  has: _allowedFragments[msg.sender][spender] = value;
  says: approve sets the caller's allowance in the same mapping permit writes
  for:
  - evidence-1
  - justification
  - what
- id: impl-slot
  storage: '0x79f32b67aee0cd40cb8b1e84bffa90f65ffae85d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  says: the proxy's EIP-1967 implementation slot points at the UFragments implementation
  for:
  - what
- id: permit-selector
  selector: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code has permit
  for:
  - what
- id: no-1271
  bytecode: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  has: 1626ba7e
  absent: true
  says: the implementation's code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xf9643c824dd8ed6b7e998216224a27e0827c1baa'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-79f32b67, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the DVO token proxy runs UFragments, whose
    permit checks ECDSA only against the holder; approve does the same directly. Live: permit''s only guard is the
    deadline. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (UFragments.sol:383), no 1626ba7e/0b135d3f in code; approve (315-316) sets the same allowance by direct call; impl slot read live"
  claims: "6b538b9bf3fa87714136f46b8600a5313aa7d5849282779d233110ffc581e8e5"
related: []
---

## What happens

This token's permit sets an allowance when the holder signs with ECDSA; approve sets the same allowance by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. At the block the proxy runs this code, so permit is live.

## Evidence

- [permit](https://etherscan.io/address/0xf9643c824dd8ed6b7e998216224a27e0827c1baa#code) accepts only an owner equal to ecrecover's result, with no ERC-1271 path; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation slot holds UFragments (read 1). permit (UFragments.sol 364-389) is public with no modifier; it requires block.timestamp <= deadline (373), builds the EIP-712 digest with the holder's nonce (375-381), requires owner == ecrecover(digest, v, r, s) (383), bumps the nonce (385) and sets the allowance (387). approve (315-316) and increaseAllowance (329-331) set the same allowance for msg.sender. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve still works by a direct call. The proxy admin can replace the code; that is an upgrade, not a guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders with code: permit has none (line 383), and the implementation's code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: A pause on permit: rebasePausedDeprecated and tokenPausedDeprecated (lines 52-53) are written only in initialize (149-150) and read nowhere; permit has no modifier.
- Ruled out: A signature another party acts on later: permit is checked in the same call that sets the allowance, so it is not a recheck.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
