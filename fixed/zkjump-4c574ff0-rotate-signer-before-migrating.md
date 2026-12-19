---
id: zkjump-4c574ff0-rotate-signer-before-migrating
format: 2
title: Signed call accepts the recovered address if it holds a role
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: the recovered address must hold a role; grantRole and revokeRole use its admin
  role.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c574ff0aa0cacb33142cbd7435ae5132ca1f66a'
  name: ZkJump
  code: verified
  code_url: https://etherscan.io/address/0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626#code
  proxy_of: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: impl-slot
  storage: '0x4c574ff0aa0cacb33142cbd7435ae5132ca1f66a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: bridge-hdr
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: contracts/ZkJump.sol
  line: 113
  has: function bridgeERC20(
  says: bridgeERC20 is declared here
  for:
  - what
- id: bridge-paused
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: contracts/ZkJump.sol
  line: 119
  has: external nonReentrant whenNotPaused {
  says: bridgeERC20 carries the whenNotPaused modifier
  for:
  - what
- id: bridge-check
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: contracts/ZkJump.sol
  line: 130
  has: _checkBridgeSignature(_token, _msgSender()
  says: bridgeERC20 calls _checkBridgeSignature
  for:
  - what
- id: sig-call
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: contracts/ZkJump.sol
  line: 222
  has: _checkSignature(signatureHash, signature);
  says: _checkBridgeSignature calls _checkSignature
  for:
  - notes
- id: recover
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: contracts/ZkJump.sol
  line: 244
  has: address witnessAddress = ECDSAUpgradeable.recover(_hashTypedDataV4(signatureHash), signature);
  says: _checkSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: role-check
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: contracts/ZkJump.sol
  line: 245
  has: _checkRole(WITNESS_ROLE, witnessAddress);
  says: the recovered address must hold the witness role
  for:
  - evidence-1
  - justification
  - what
- id: role-decl
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: contracts/ZkJump.sol
  line: 26
  has: bytes32 public constant WITNESS_ROLE = keccak256("WITNESS_ROLE");
  says: the witness role is declared here
  for:
  - what
- id: role-id
  call: '0x4c574ff0aa0cacb33142cbd7435ae5132ca1f66a'
  fn: WITNESS_ROLE()(bytes32)
  is: '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  says: the witness role id
  for:
  - what
- id: grant-log
  logs: '0x4c574ff0aa0cacb33142cbd7435ae5132ca1f66a'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  from: 20361021
  to: 20361021
  count: 1
  has: 000000000000000000000000f3396bee8bfcb27db77fef8456585666151aba3f
  says: the witness role was granted to 0xf3396bee8bfcb27db77fef8456585666151aba3f in block 20361021
  for:
  - what
- id: holder-role
  call: '0x4c574ff0aa0cacb33142cbd7435ae5132ca1f66a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  - '0xf3396bee8bfcb27db77fef8456585666151aba3f'
  is: true
  says: that account holds the witness role at the block
  for:
  - what
- id: holder-code
  code: '0xf3396bee8bfcb27db77fef8456585666151aba3f'
  is: empty
  says: that account has no code
  for:
  - what
- id: holder-nonce
  nonce: '0xf3396bee8bfcb27db77fef8456585666151aba3f'
  is: 0
  says: that account has sent no transaction
  for:
  - what
- id: paused
  call: '0x4c574ff0aa0cacb33142cbd7435ae5132ca1f66a'
  fn: paused()(bool)
  is: false
  says: the paused flag reads false
  for:
  - what
- id: grant-hdr
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - justification
- id: revoke-hdr
  source: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is guarded by the role's admin role
  for:
  - justification
- id: no-1271
  bytecode: '0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the implementation's runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4c574ff0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A migration notice: the recovered address must hold a role; grantRole and
    revokeRole use its admin role. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeERC20 (ZkJump.sol:113,130) reaches _checkSignature, which ECDSA-recovers (244) and requires WITNESS_ROLE (245); holder has no code, nonce 0, paused false; no ERC-1271 fallback."
  claims: "37aa443ae4d99baaf0d7144bbaab1a0826239c4d648894db3b72897def740a24"
related: []
---

## What happens

bridgeERC20 passes its signature to a check that recovers the signer and requires the recovered address to hold the witness role. An account granted the witness role in one block holds it, has no code and has sent no transaction. The paused flag reads false.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x4a35b9ea3b5f480f55b5b99a4ca16d96b5f30626#code) recovers the signer and requires the witness role for it.

## Reviewer notes

### Mechanism

bridge-hdr, bridge-check, sig-call: bridgeERC20 calls _checkBridgeSignature, which calls _checkSignature; recover and role-check: that function recovers the address and calls _checkRole with the witness role; role-id, grant-log, holder-role, holder-code, holder-nonce: one account granted the role in one block holds it at the block, has no code and nonce 0; grant-hdr and revoke-hdr: the guard is the role's admin role; impl-slot: this address runs the implementation read in the source checks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the selector 1626ba7e is absent from the implementation's runtime code.

### Questions

- bridgeERC20 requires block.timestamp <= expiry, and expiry is a caller input, so whether a signature can pass is not read.
- batchReleaseERC20 and its release signature check were not judged: the holders of the executor role are not read.
- Who holds the admin role of the witness role is not read as able to call grantRole: an account with that role is a contract and its calls are not read; the role's other holders are not listed, one grant log in one block was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
