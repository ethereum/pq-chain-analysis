---
id: zklinktoken-fc385a1d-signed-shortcut-lost
format: 2
title: ZKL holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc385a1df85660a7e041423db512f779070fcede'
  name: ZkLinkToken
  code: verified
  code_url: https://etherscan.io/address/0xe1eb6407c155296b215c3aaaabc916da4253bc9d#code
  proxy_of: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use a direct approve call instead of permit once your account takes real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfc385a1df85660a7e041423db512f779070fcede'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  says: the proxy runs implementation 0xe1eb6407
  for:
  - upgradeable
- id: permit-fn
  selector: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: no-1271
  bytecode: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 56
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 67
  has: require(block.timestamp <= deadline
  says: permit has no modifier; its only checks before the recovery are the signer's deadline and nonce
  for:
  - what
- id: recover
  source: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: authorize
  source: '0xe1eb6407c155296b215c3aaaabc916da4253bc9d'
  file: contracts/dev-contracts/ZkLinkToken.sol
  line: 26
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner
  says: only the owner may upgrade the token
  for:
  - admin
  - evidence-3
  - upgradeable
  - what
- id: owner-zero
  call: '0xfc385a1df85660a7e041423db512f779070fcede'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the token''s owner is the zero address: ownership is renounced'
  for:
  - admin
  - evidence-3
  - upgradeable
  - what
- id: supply
  call: '0xfc385a1df85660a7e041423db512f779070fcede'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply of 1,000,000,000 ZKL at this address
  for:
  - what
  - whose
- id: symbol
  call: '0xfc385a1df85660a7e041423db512f779070fcede'
  fn: symbol()(string)
  is: ZKL
  says: the token's symbol is ZKL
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
- who: r-fc385a1d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: ZKL token proxy''s permit is ECDSA only, no ERC-1271 path; approve stays open.
    Live at the block: deadline and nonce only, no pause. Owner slot zero and no proxy admin, so it cannot be upgraded
    (overrides backed by checks). LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and match the holder, approve-body direct, no pause; step 6: live; owner renounced so the code cannot change"
  claims: "7707040fd1ea8572a8d813f31cce0a3b023617e5f85eb7eb26f0b10ac8838253"
related: []
---

## What happens

The ZKL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Nothing pauses permit, and its owner is renounced, so the code cannot change.

## Evidence

- [permit](https://etherscan.io/address/0xe1eb6407c155296b215c3aaaabc916da4253bc9d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe1eb6407c155296b215c3aaaabc916da4253bc9d#code) sets the caller's own allowance without a signature.
- [owner()](https://etherscan.io/address/0xfc385a1df85660a7e041423db512f779070fcede#readProxyContract) returns the zero address, and only the owner may upgrade the token.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot holds 0xe1eb6407 (ZkLinkToken). permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline the signer chose (line 65), builds the digest with the holder's next nonce, recovers the signer with ECDSA (line 71, ecrecover in ECDSAUpgradeable line 139), requires it to equal the holder (line 72) and sets the allowance through _approve, which only refuses zero addresses (lines 313-318). Guards on the path at the block: the deadline and the nonce are the caller's own inputs; there is no pause, no window and no stored flag (no paused() selector in the code); ZkLinkToken (lines 18-36) overrides only initialize, _authorizeUpgrade, mint and _mint, so the permit and approve that run are the OpenZeppelin bodies cited. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance. The path is open. No setter can close or change it: upgradeTo and upgradeToAndCall go through _authorizeUpgrade, which is onlyOwner (ZkLinkToken line 26), and owner() reads the zero address at the block, so nobody can call them. Neither isValidSignature selector is in the code, so a holder with real code is never asked through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: no stored guard on permit; deadline and nonce are the signer's own inputs; owner() is zero, so nothing can pause or upgrade it, and the path stays open.
- Ruled out: erc1271: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: unused-implementation: the row's address is the proxy itself, with a supply of 1,000,000,000 ZKL (equal to the cap) at the block; the implementation 0xe1eb6407 has a zero supply on its own.
- Ruled out: direct-path: approve exists and takes no signature (ERC20Upgradeable lines 141-145).
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin's ecrecover call with all the gas; no fixed gas amount.
- Ruled out: project: no @author or copyright line names a team in the verified source; project left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
