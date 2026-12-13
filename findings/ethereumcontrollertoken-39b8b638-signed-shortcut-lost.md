---
id: ethereumcontrollertoken-39b8b638-signed-shortcut-lost
format: 2
title: Monerium EURe permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost for holders who move to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  name: EthereumControllerToken
  project: monerium
  code: verified
  code_url: https://etherscan.io/address/0x6f916c6eaa99073dfafeb7f210235acb6028f437#code
  proxy_of: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell EURe holders to approve directly once their accounts take real code, or upgrade permit to ask such
  accounts via ERC-1271.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-revert
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the owner, and only then approves
  for:
  - evidence-1
- id: approve
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ticker
  call: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  fn: ticker()(bytes3)
  is: '0x455552'
  says: this proxy's ticker is EUR
  for:
  - what
- id: controller
  call: '0x3231cb76718cdef2155fc47b5286d82e6eda273f'
  fn: getController()(address)
  is: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  says: the EURe frontend names this proxy as its controller
  for:
  - what
- id: supply
  call: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  fn: totalSupply()(uint256)
  is: '3904651361953915841249861'
  says: about 3.9 million EURe are held in this proxy's balances
  for:
  - what
  - whose
- id: name
  call: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  fn: name()(string)
  is: Monerium EURe
  says: the token's on-chain name is Monerium EURe
  for:
  - project
- id: validator-id
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: src/Token.sol
  line: 59
  has: keccak256("monerium.validator")
  says: the verified token code requires a Monerium validator contract
  for:
  - project
- id: upgrade
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: src/Token.sol
  lines:
  - 65
  - 67
  has: internal override onlyOwner {}
  says: the owner can upgrade the implementation
  for:
  - action
- id: owner
  call: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  fn: owner()(address)
  is: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
  is: contract
  says: the owner is a contract, not a zero or dead address
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39b8b638, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Monerium''s live EURe controller proxy (named by the EURe frontend''s getController, about 3.9M
    EURe held): OpenZeppelin''s permit checks only an ECDSA signature against the owner; approve stays open. burn
    and recover fall back to ERC-1271 and only system accounts call them. A PQ-19 migration notice, INFORMATIONAL
    (added at LOW as the proxy running a removed implementation). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only ECDSA.recover == owner (ERC20PermitUpgradeable.sol:66-71), no override in src/; approve (ERC20Upgradeable.sol:155-158) stays open to the holder"
  claims: "7f51b753212c6ccc08da3528f4affcd0682f224b4d9eb571492b36988d202eab"
related: []
---

## What happens

This proxy runs Monerium's EURe token, named as controller by the EURe frontend; it keeps the holders' balances. Its permit accepts only the holder's ECDSA signature, so a holder whose account takes real code loses it; an EIP-7702 delegation and a direct approve keep working.

## Evidence

- [permit](https://etherscan.io/address/0x6f916c6eaa99073dfafeb7f210235acb6028f437#code) recovers the signer with ECDSA and reverts unless it is the owner; there is no ERC-1271 branch.
- [approve](https://etherscan.io/address/0x6f916c6eaa99073dfafeb7f210235acb6028f437#code) sets an allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) delegates to EthereumControllerToken, which inherits Token and OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol lines 49-72) hashes the EIP-712 Permit struct, calls ECDSA.recover and reverts with ERC2612InvalidSigner unless the recovered address equals owner; nothing asks the owner's code. Under EIP-8151 ecrecover returns nothing for an account with real code, so such an owner's permit reverts. approve (ERC20Upgradeable.sol lines 155-159) sets the caller's allowance directly, and the v1 frontend's approve reaches approve_withCaller (EthereumControllerToken.sol lines 105-112) with the frontend's caller. ticker() is EUR, so getFrontend() is 0x3231Cb76...273f, whose getController() returns this proxy. Upgrades go through _authorizeUpgrade, onlyOwner (Token.sol lines 65-67); owner() is 0x5591a649..., which holds code (a proxy).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: burn and recover (Token.sol lines 74-108) check signatures with SignatureChecker.isValidSignatureNow, which falls back to ERC-1271 for an account with code (SignatureChecker.sol lines 22-27), so they do not lose holders with code that answer ERC-1271; both are restricted to system accounts.
- Ruled out: burnFrom_withCaller and recover_withCaller revert with 'deprecated' (EthereumControllerToken.sol lines 144-166): no signed path there.
- Ruled out: an unused address: the EURe frontend's getController() names this proxy and its totalSupply is about 3.9 million EURe at the block.
- Ruled out: a fixed gas amount: ECDSA.recover uses the precompile through Solidity's ecrecover with all gas forwarded; no constant gas in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
