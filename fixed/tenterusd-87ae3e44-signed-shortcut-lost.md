---
id: tenterusd-87ae3e44-signed-shortcut-lost
format: 2
title: Tenter token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost, for holders moving to real code; a direct approve call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87ae3e44d77f902b9b77bfc449ce5daa9b7a3468'
  name: TenterUSD
  code: verified
  code_url: https://etherscan.io/address/0x480b5badd72bde78bc814d691e49ddf977fb53cb#code
  proxy_of: '0x480b5badd72bde78bc814d691e49ddf977fb53cb'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call, not a signed permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x480b5badd72bde78bc814d691e49ddf977fb53cb'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x480b5badd72bde78bc814d691e49ddf977fb53cb'
  file: ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: impl
  storage: '0x87ae3e44d77f902b9b77bfc449ce5daa9b7a3468'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000480b5badd72bde78bc814d691e49ddf977fb53cb'
  says: the proxy runs the TenterUSD implementation
  for:
  - evidence-1
  - evidence-2
  - what
- id: supply
  call: '0x87ae3e44d77f902b9b77bfc449ce5daa9b7a3468'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: paused
  call: '0x87ae3e44d77f902b9b77bfc449ce5daa9b7a3468'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: admin-role
  call: '0x87ae3e44d77f902b9b77bfc449ce5daa9b7a3468'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb4af54323d7eb9491e6b7642dc181e9afd7d49d1'
  is: 'true'
  says: 0xb4af5432 holds the default admin role, so the proxy is initialized
  for:
  - notes
- id: upgrader
  call: '0x87ae3e44d77f902b9b77bfc449ce5daa9b7a3468'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xb4af54323d7eb9491e6b7642dc181e9afd7d49d1'
  is: 'true'
  says: 0xb4af5432 holds UPGRADER_ROLE
  for:
  - notes
- id: upgrade-auth
  source: '0x480b5badd72bde78bc814d691e49ddf977fb53cb'
  file: TenterUSD.sol
  line: 176
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: upgrades need UPGRADER_ROLE
  for:
  - notes
- id: admin-code
  code: '0xb4af54323d7eb9491e6b7642dc181e9afd7d49d1'
  is: delegation
  says: the role holder is an account with an EIP-7702 delegation
  for:
  - notes
- id: admin-nonce
  nonce: '0xb4af54323d7eb9491e6b7642dc181e9afd7d49d1'
  min: 112
  says: the role holder has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-87ae3e44, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Tenter USD proxy permit is ECDSA only, approve direct; live (not
    paused, minter live), supply 0. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA only, approve direct; state stated: supply 0, not paused, minter live"
  claims: "5333f48dfab11716cc7986c1264bf2c8af628e64a5fd983c0840e2f35dbd47ab"
related: []
---

## What happens

Tenter USD lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Its supply is zero: no holder has any tokens.

## Evidence

- [permit](https://etherscan.io/address/0x480b5badd72bde78bc814d691e49ddf977fb53cb#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x480b5badd72bde78bc814d691e49ddf977fb53cb#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x480b5bad (TenterUSD, verified). permit in ERC20PermitUpgradeable (lines 57-71) recovers the signer with ECDSA.recover (line 66), reverts unless it equals owner (lines 67-69) and then sets the allowance. There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve in ERC20Upgradeable (lines 155-158) sets the caller's own allowance without a signature, so the same act stays open by a direct call. The proxy was initialized: DEFAULT_ADMIN_ROLE and UPGRADER_ROLE are held by 0xb4af5432 (an account with an EIP-7702 delegation), and _authorizeUpgrade requires UPGRADER_ROLE (TenterUSD line 176). totalSupply is 0 and the token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 57-71).
- Ruled out: path closed: the token is not paused and the admin role is held by a live account; pausing would not affect approve or permit, which do not move tokens.
- Ruled out: unused implementation: this address is the initialized proxy (roles granted at block 26,172,004); the implementation 0x480b5bad is not the card's address.
- Ruled out: breaks by itself: permit forwards all gas to the recovery; no fixed gas amount is in this code, and the dossier has no replays.
- Ruled out: no other copy of this code is listed in the dossier; the row's note names 0x6368ecb4 as another copy, which is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
