---
id: aynitoken-9d70bae2-signed-shortcut-lost
format: 2
title: AYNI holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves to real code; approve and delegate by direct call keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d70bae2944ffa477f37bae227fd981e6eb31982'
  name: AYNIToken
  code: verified
  code_url: https://etherscan.io/address/0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7#code
  proxy_of: '0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell AYNI holders to approve and delegate by direct call once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: delbysig
  source: '0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 177
  - 184
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - what
- id: approve
  source: '0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 160
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9d70bae2944ffa477f37bae227fd981e6eb31982'
  fn: totalSupply()(uint256)
  args: []
  is: '806451613000000000000000000'
  says: the proxy is initialized and its whole supply is minted to holders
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
- who: r-9d70bae2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it is addressed to holders, not to the token''s team; it should read, for example, ''Tell
    AYNI holders to approve and delegate by direct call once their accounts take real code.'' (the card was edited
    after this answer)'
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Ayni Gold (AYNI) proxy (verified AyniToken, fully minted): permit and delegateBySig accept
    only ECDSA, with no ERC-1271 path; approve and delegate stay open by direct call. A PQ-19 migration notice,
    INFORMATIONAL (added at LOW). Correction after the refuter''s objection: the action now addresses the token
    team (tell holders to use direct calls) instead of the holders.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig use ECDSA.recover only (ERC20PermitUpgradeable:66, VotesUpgradeable:177); approve (ERC20Upgradeable:150) and delegate (VotesUpgradeable:158) stay direct"
  claims: "781564261ab28d5ca8380c40083285ec4e450861fa3a1b0853da99e1af057e4f"
related: []
---

## What happens

The Ayni Gold token lets a holder approve a spender or delegate votes with an ECDSA signature instead of a call. A holder whose account takes real code can no longer sign these; an EIP-7702 delegation keeps working. Direct approve and delegate calls still work.

## Evidence

- [permit](https://etherscan.io/address/0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve and delegate](https://etherscan.io/address/0x4a13a71d29b4e678497efd4d230c5e324cb9e5c7#code) act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

The proxy runs AYNIToken (EIP-1967 slot points at 0x4a13a71d...). permit (ERC20PermitUpgradeable lines 66-71) recovers the signer with ECDSA.recover, reverts unless it equals owner, then sets the allowance. delegateBySig (VotesUpgradeable lines 177-184) recovers the signer and delegates its votes. Under EIP-8151 recovery returns nothing for an account with real code, so both revert for such a holder. approve (ERC20Upgradeable 150-153) and delegate (VotesUpgradeable 158-161) do the same acts for msg.sender. The proxy is initialized and in use: totalSupply equals MAX_SUPPLY, 806,451,613 AYNI.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call ECDSA.recover only (lines 66 and 177).
- Ruled out: an unused implementation: the proxy itself answers name() 'Ayni Gold' and totalSupply() 806,451,613e18 at the block.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile with all gas, so nothing breaks with nobody migrating.
- Ruled out: a rated issue: nobody else holds a signature that the contract re-checks later; a permit is used when submitted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
