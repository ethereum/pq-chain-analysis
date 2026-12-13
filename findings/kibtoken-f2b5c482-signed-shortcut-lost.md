---
id: kibtoken-f2b5c482-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed approvals (permit)
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code can no longer sign a permit; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2b5c482358dbaa495d442b57c163dbedbf7868e'
  name: KIBToken
  code: verified
  code_url: https://etherscan.io/address/0x94abc2880f0205ff170d0e6e20a2d9e35a851ab3#code
  proxy_of: '0x94abc2880f0205ff170d0e6e20a2d9e35a851ab3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders: set allowances with approve from the account itself, not permit, before moving the account to
  real code.'
evidence_level: source
checks:
- id: permit
  source: '0x94abc2880f0205ff170d0e6e20a2d9e35a851ab3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the owner, with no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x94abc2880f0205ff170d0e6e20a2d9e35a851ab3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x94abc2880f0205ff170d0e6e20a2d9e35a851ab3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets an allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-guard
  source: '0x94abc2880f0205ff170d0e6e20a2d9e35a851ab3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 74
  has: _approve(owner, spender, value);
  says: permit's signature line has no modifier and the function ends by calling _approve
  for:
  - notes
- id: impl
  storage: '0xf2b5c482358dbaa495d442b57c163dbedbf7868e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000094abc2880f0205ff170d0e6e20a2d9e35a851ab3'
  says: the proxy runs the implementation 0x94abc2880f...
  for:
  - notes
- id: proxy-supply
  call: '0xf2b5c482358dbaa495d442b57c163dbedbf7868e'
  fn: totalSupply()(uint256)
  is: '2665181458593113007592999'
  says: the proxy answers totalSupply
  for:
  - notes
- id: impl-supply
  call: '0x94abc2880f0205ff170d0e6e20a2d9e35a851ab3'
  fn: totalSupply()(uint256)
  reverts: true
  says: the implementation address called directly reverts on totalSupply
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
- who: r-f2b5c482, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit recovers the signer with ECDSA only, no ERC-1271 branch;
    approve stays a direct call; corrected after a reviewer asked for the implementation-alone claim to be backed.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires signer == owner via ecrecover (ERC20PermitUpgradeable.sol:71-72), no ERC-1271, no pause or override; plain approve (ERC20Upgradeable.sol:141) remains, matching PQ-19."
  claims: "81874e9eca137be7cc29f6e3d7b3abd8e8f6481c6d2c20a92e027ac6f30b0ed3"
related: []
---

## What happens

The token lets a holder set an allowance with a signed permit. The signature is recovered with ecrecover and must match the holder; no ERC-1271 path. A holder whose account takes real code fails permit; an EIP-7702 delegation keeps working. Direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xf2b5c482358dbaa495d442b57c163dbedbf7868e#code) recovers the signer and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xf2b5c482358dbaa495d442b57c163dbedbf7868e#code) sets an allowance with no signature.

## Reviewer notes

### Mechanism

permit (check permit) requires the recovered signer to equal the owner; ecrecover (check ecrecover) recovers it; approve (check approve) takes no signature; permit ends in _approve with no modifier on it (check permit-guard); the proxy's implementation slot names the code read here (check impl).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: the permit lines cited have none (check permit).
- Ruled out: a direct path: approve exists (check approve).
- Ruled out: the implementation address alone is not the token in use: its totalSupply call reverts (check impl-supply) and the proxy answers (check proxy-supply).
- Ruled out: no fixed-gas recovery here: recovery is the Solidity ecrecover builtin, not a staticcall with fixed gas (check ecrecover).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
