---
id: bridgederc20v2-b84dda5a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; its direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  name: BridgedERC20V2
  code: verified
  code_url: https://etherscan.io/address/0x9ccb9eba4335096c5b64f050c3c734632d497c3b#code
  proxy_of: '0x9ccb9eba4335096c5b64f050c3c734632d497c3b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, once your account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009ccb9eba4335096c5b64f050c3c734632d497c3b'
  says: the proxy's implementation slot holds the implementation address
  for:
  - proxy_of
- id: owner
  call: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  fn: owner()(address)
  args: []
  is: '0x75Ba76403b13b26AD1beC70D6eE937314eeaCD0a'
  says: owner() answers this address
  for:
  - admin
  - upgradeable
- id: upg
  source: '0x9ccb9eba4335096c5b64f050c3c734632d497c3b'
  file: contracts/shared/common/EssentialContract.sol
  line: 207
  has: function _authorizeUpgrade(address) internal virtual override onlyOwner { }
  says: an upgrade is authorised for the owner
  for:
  - upgradeable
- id: name
  source: '0x9ccb9eba4335096c5b64f050c3c734632d497c3b'
  file: contracts/shared/vault/BridgedERC20V2.sol
  line: 19
  has: contract BridgedERC20V2 is
  says: the implementation's contract is declared BridgedERC20V2
  for:
  - name
- id: recover
  source: '0x9ccb9eba4335096c5b64f050c3c734632d497c3b'
  file: contracts/shared/vault/BridgedERC20V2.sol
  lines:
  - 98
  - 99
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x9ccb9eba4335096c5b64f050c3c734632d497c3b'
  file: contracts/shared/vault/BridgedERC20V2.sol
  line: 90
  has: if (block.timestamp > deadline) revert BTOKEN_DEADLINE_EXPIRED();
  says: permit refuses an expired deadline
  for:
  - notes
- id: supply
  call: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000'
  says: Total supply is 1000000000000000000
  for:
  - what
- id: live
  call: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  says: permit with a valid signature by the owner executes without reverting
  is: 0x
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ccd571b1a023761234f257a80a516f600c4c22d5e5e8a78b235d34a5b5484e2330c2d85b8d1ac8669e02c0b087ccc06d9d9edad731f1408a1bec66a7f7956d320'
  for:
  - what
- id: wrongsig
  call: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1001
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 28
  - '0xcd571b1a023761234f257a80a516f600c4c22d5e5e8a78b235d34a5b5484e233'
  - '0x0c2d85b8d1ac8669e02c0b087ccc06d9d9edad731f1408a1bec66a7f7956d320'
  reverts_with: '0xe1de4396'
  says: the same signature for a different value is refused
  for:
  - notes
- id: stub
  call: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1001
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 28
  - '0xcd571b1a023761234f257a80a516f600c4c22d5e5e8a78b235d34a5b5484e233'
  - '0x0c2d85b8d1ac8669e02c0b087ccc06d9d9edad731f1408a1bec66a7f7956d320'
  reverts_with: '0xe1de4396'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with the owner holding code that answers the ERC-1271 magic value, the same bad signature is still refused
  for:
  - what
- id: approve
  call: '0xb84dda5a026e7e754c88e426e7c9be3659892245'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb84dda5a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers ECDSA signer and requires signer == owner (BridgedERC20V2.sol:98-99); stub shows no ERC-1271 branch; live valid permit and direct approve both succeed"
  claims: "dd998189be4e5df9be8e31384b7c8162d653922da90539104c0c32b0b2460d45"
related: []
---

## What happens

Permit recovers the signer with ECDSA and requires it to equal the owner. It runs today: a valid signature passes. A holder whose account takes real code can no longer use it; its direct approve still works. Total supply is 1000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x9ccb9eba4335096c5b64f050c3c734632d497c3b#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

recover: permit recovers the signer with ECDSA and refuses unless it equals the owner. stub: an owner holding code that answers the magic value is still refused on a bad signature, so no ERC-1271 branch is asked. live: a valid signature passes. approve: the holder's direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: stub: no ERC-1271 branch is asked for an owner that holds code.
- Ruled out: deadline: permit refuses only an expired deadline.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
