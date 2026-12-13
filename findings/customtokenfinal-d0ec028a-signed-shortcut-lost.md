---
id: customtokenfinal-d0ec028a-signed-shortcut-lost
format: 2
title: NEWT holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve() still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0ec028a3d21533fdd200838f39c85b03679285d'
  name: CustomTokenFinal
  code: verified
  code_url: https://etherscan.io/address/0x1f064066068f837598b35796ca9f177863915846#code
  proxy_of: '0x1f064066068f837598b35796ca9f177863915846'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to set allowances with approve() instead of permit signatures once their accounts take real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1f064066068f837598b35796ca9f177863915846'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1f064066068f837598b35796ca9f177863915846'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0x1f064066068f837598b35796ca9f177863915846'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xd0ec028a3d21533fdd200838f39c85b03679285d'
  fn: name()(string)
  is: Newton
  says: the proxy is initialized as the Newton token
  for:
  - what
- id: supply
  call: '0xd0ec028a3d21533fdd200838f39c85b03679285d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion NEWT are minted and held by token holders
  for:
  - whose
- id: no-upgrade
  source: '0x1f064066068f837598b35796ca9f177863915846'
  file: contracts/token.sol
  lines:
  - 51
  - 57
  has: revert("Upgrades disabled");
  says: _authorizeUpgrade always reverts, so upgradeToAndCall can never change the implementation
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d0ec028a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The Newton (NEWT) token proxy runs CustomTokenFinal,
    whose permit checks the signer with plain ecrecover and no ERC-1271 path, while approve sets the caller''s allowance
    directly. It breaks only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL
    migration notice. The author set upgradeable no against the tool''s yes, backed by a source check that _authorizeUpgrade
    always reverts; I read the EIP-1967 admin slot at the block, which is empty, so no transparent-proxy admin can
    upgrade it either. project stays empty. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ECDSA.recover\u2192ecrecover with no ERC-1271 (ECDSA.sol:148) while approve() sets the same allowance directly (ERC20Upgradeable.sol:150)"
  claims: "110ab60e3afc35f3323eb94a839ea44445fa539243f206d31ffcf021dbeda023"
related: []
---

## What happens

The Newton (NEWT) token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve() directly. A holder whose account takes real code can no longer use permit; approve() still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x1f064066068f837598b35796ca9f177863915846#code) recovers the signer with ECDSA and requires it to equal the owner; approve() sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy 0xd0ec…285d delegates to CustomTokenFinal (0x1f06…5846), an OpenZeppelin upgradeable ERC-20 with ERC20Permit. permit (ERC20PermitUpgradeable lines 49-72) hashes the EIP-712 struct, calls ECDSA.recover, which calls ecrecover (ECDSA.sol line 148), reverts unless the result equals owner, then calls _approve. approve (ERC20Upgradeable lines 150-152) sets the same allowance for msg.sender without a signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so only the permit path is lost. The token is initialized (name Newton, supply 1e27 equal to the cap) and _authorizeUpgrade always reverts, so the code cannot be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit uses only ECDSA.recover (lines 66-69).
- Ruled out: an unused implementation: the proxy answers name() Newton and totalSupply() 1e27, so it is initialized and in use.
- Ruled out: a rated issue: no fixed gas amount is given to the precompile, and nobody else holds and acts on a permit later; nothing breaks without a holder migrating.
- Ruled out: an upgrade fix: _authorizeUpgrade reverts with Upgrades disabled (token.sol lines 51-57).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
