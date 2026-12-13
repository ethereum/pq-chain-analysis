---
id: ethereumcontrollertokenv2-1-0-38d22bd6-signed-shortcut-lost
format: 2
title: Monerium ISKe holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a holder moves its account to real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38d22bd604c4549e2cc15e94b8e22e6fe4ae82b4'
  name: EthereumControllerTokenV2_1_0
  project: monerium
  code: verified
  code_url: https://etherscan.io/address/0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35#code
  proxy_of: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell ISKe holders moving to real code to approve spenders directly, or add ERC-1271 to permit by an upgrade.
evidence_level: source
checks:
- id: permit
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: inherits
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: src/Token.sol
  line: 22
  has: ERC20PermitUpgradeable,
  says: the token inherits the ECDSA-only permit
  for:
  - what
- id: approve
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x38d22bd604c4549e2cc15e94b8e22e6fe4ae82b4'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ISKe exists at the block
  for:
  - evidence-2
  - what
- id: project
  call: '0x38d22bd604c4549e2cc15e94b8e22e6fe4ae82b4'
  fn: name()(string)
  is: Monerium ISKe
  says: the token names Monerium on chain
  for:
  - project
  - what
- id: upgrade
  source: '0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35'
  file: src/Token.sol
  line: 67
  has: ) internal override onlyOwner {}
  says: the owner can upgrade the implementation
  for:
  - action
- id: owner
  call: '0x38d22bd604c4549e2cc15e94b8e22e6fe4ae82b4'
  fn: owner()(address)
  is: '0x5591a6495d726c7efafb9a9dad32695d137b4d9f'
  says: the owner at the block is set, not zero
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38d22bd6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Monerium''s ISKe controller proxy (supply 0; the owner Safe can upgrade it): permit checks only
    an ECDSA signature against the holder; approve stays open. A PQ-19 migration notice, INFORMATIONAL (added at
    LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ECDSA.recover only (ERC20PermitUpgradeable.sol:66-67, not overridden in src/) while approve (ERC20Upgradeable.sol:155-157) stays signature-free; supply 0 and owner read on node"
  claims: "71d5841d373784a2e75378a2863f0517d4091e56248aea741d8b06446dd1d578"
related: []
---

## What happens

Monerium's ISKe token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No ISKe is in circulation: the supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x763701a6ce1d8e4de678d2c8d9f2bca3fd089c35#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- The [token](https://etherscan.io/address/0x38d22bd604c4549e2cc15e94b8e22e6fe4ae82b4) has a total supply of zero.

## Reviewer notes

### Mechanism

The proxy runs EthereumControllerTokenV2_1_0, which extends Token, which inherits ERC20PermitUpgradeable (Token.sol line 22). permit (ERC20PermitUpgradeable.sol lines 66-67) calls ECDSA.recover on the EIP-712 digest and reverts unless the recovered address equals owner, then approves. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts. ERC20 approve (ERC20Upgradeable.sol lines 155-157) approves for msg.sender with no signature, and the v1 frontend 0xC6425497 (the ISK frontend named by getFrontend, lines 68-70) reaches approve_withCaller (lines 105-110), also without a signature. The ticker at the block is ISK and totalSupply is 0. Upgrades go through _authorizeUpgrade, onlyOwner (Token.sol line 67); owner() is 0x5591a649, a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: there is none; ERC20PermitUpgradeable lines 66-67 use ECDSA.recover only.
- Ruled out: burn and recover use SignatureChecker.isValidSignatureNow (Token.sol lines 81, 100), which asks a signer with code through ERC-1271; they are system-account functions and are not this notice.
- Ruled out: a lost act: the same approval stays open by a direct approve call (ERC20Upgradeable lines 155-157) and through the v1 frontend's approve_withCaller.
- Ruled out: an unused address: the ISK frontend's getController() returns this proxy at the block, and the proxy is initialized (ticker ISK, name Monerium ISKe), though its supply is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
