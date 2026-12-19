---
id: bumptokenv2-785c3431-signed-shortcut-lost
format: 2
title: BUMP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x785c34312dfa6b74f6f1829f79ade39042222168'
  name: BUMPTokenV2
  code: verified
  code_url: https://etherscan.io/address/0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165#code
  proxy_of: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6ed95f17301ca0138f9bcdd54a9a919a57554977'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  fn: approve(address,uint256)
  says: the code behind the proxy has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-body
  source: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165'
  file: contracts/token/BUMPTokenV2.sol
  lines:
  - 67
  - 77
  has: return super.approve(spender, amount);
  says: approve sets the caller's own allowance when not paused and not blacklisted
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: not-paused
  call: '0x785c34312dfa6b74f6f1829f79ade39042222168'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x785c34312dfa6b74f6f1829f79ade39042222168'
  fn: totalSupply()(uint256)
  is: 250000000000000000000000000
  says: the proxy holds a supply of 250,000,000 BUMP
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-785c3431, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BUMP token proxy (BUMPTokenV2): permit accepts only an ECDSA signature from the holder (built-in
    ecrecover, no ERC-1271); a holder whose account takes real code loses permit but can still approve directly
    (not paused). PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and requires signer == owner (draft-ERC20PermitUpgradeable.sol:62-63); approve (BUMPTokenV2.sol:67-77) is direct, gated only by pause/blacklist; not paused."
  claims: "eeb1c18cb5443e30d8c0e06c5a0695f30f943863035a489c8ae9dbdf3c511162"
related: []
---

## What happens

The BUMP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call, which works while the token is not paused, as it is not at this block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2a3fbdd4e77f9be9da38f40640aa5f09ac0d7165#code) sets the caller's own allowance without a signature, while the token is not paused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy running BUMPTokenV2. permit (draft-ERC20PermitUpgradeable.sol, line 47) builds the EIP-712 digest, recovers the signer with ECDSA on line 62 and requires it to equal the holder on line 63 before setting the allowance. approve (BUMPTokenV2.sol, line 67) sets the caller's own allowance, gated by whenNotPaused and the blacklist; paused() is false at the block. Nothing calls the holder's account: no ERC-1271 selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 1626ba7e, its shifted form 0b135d3f nor the legacy 20c13b0b is in the implementation code, and permit has no such branch (lines 47-66).
- Ruled out: another signed function: permit is the only function in the source that recovers a signature.
- Ruled out: an unused address: the proxy is initialized, holds a total supply of 250,000,000 BUMP and is not paused at the block.
- Ruled out: a rated issue under EIP-8151 alone: the recovery goes through the ECDSA library with all gas forwarded; no fixed gas amount is in the path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
