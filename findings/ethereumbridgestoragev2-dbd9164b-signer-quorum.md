---
id: ethereumbridgestoragev2-dbd9164b-signer-quorum
format: 2
title: "Bridge approves its relays on three of five forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged keys approve any relay; the owner can replace the signers through the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7"
  name: "EthereumBridgeStorageV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7#code
  proxy_of: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x09d4345eefdda263f503fbe25cbb7eca19a4f243"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the registry to check post-quantum signer signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  file: "EthereumBridgeStorageV2.sol"
  line: 75
  has: "address recovered = ecrecover(msgHash, v[i], r[i], s[i]);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action, notes]
- id: "count"
  source: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  file: "EthereumBridgeStorageV2.sol"
  lines: [76, 77]
  has: "if (recovered > lastAddr && mapSigners[recovered]) verifiedSigners++;"
  says: "a recovered address counts only if it is a stored signer above the previous one"
  for: [what, notes]
- id: "quorum"
  source: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  file: "EthereumBridgeStorageV2.sol"
  lines: [61, 62]
  has: "return (_getVerifiedSigners(msgHash, v, r, s, mapSigners) == (totalSigners / 2) + 1);"
  says: "the count of valid signers must equal half the stored signers plus one"
  for: [evidence-1, what, justification, action, notes]
- id: "verify"
  source: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  file: "EthereumBridgeStorageV2.sol"
  lines: [824, 831]
  has: "return msgHash.signersVerification(v, r, s, _signers, _mapSigners);"
  says: "signerVerification checks the signatures against the stored signer set"
  for: [what, notes]
- id: "signers"
  call: "0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7"
  fn: "signers()(address[])"
  is: ["0x35bb8a7530382ad1b551476a004386b1541828d8", "0x399407b83a720c59823f2cc8ca0cf844409ee6b1", "0x882e059904b2a868574992ad3d33281033237656", "0x9996327a5c34c79cf336757cececfa7190921f15", "0xd73d57b5a80b007967cbd3d1abb522b422cab613"]
  says: "the registry stores five signers"
  for: [what, notes]
- id: "regbridge"
  call: "0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7"
  fn: "bridge()(address)"
  is: "0x540356ad23cf863f42f991a452eb734f4559e635"
  says: "the registry's bridge is 0x540356ad23cf863f42f991a452eb734f4559e635"
  for: [what, notes]
- id: "bridge-slot"
  storage: "0x540356ad23cf863f42f991a452eb734f4559e635"
  slot: 102
  is: "0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7"
  says: "the bridge's storage slot 102 holds this registry's address"
  for: [what, notes]
- id: "bridge-impl"
  storage: "0x540356ad23cf863f42f991a452eb734f4559e635"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x86f17ff56e2c3c138d7e1ddf5a45dff098485122"
  says: "the bridge's EIP-1967 implementation slot holds 0x86f17ff56e2c3c138d7e1ddf5a45dff098485122"
  for: [what, notes]
- id: "bridge-calls"
  selector: "0x86f17ff56e2c3c138d7e1ddf5a45dff098485122"
  fn: "signerVerification(bytes32,uint8[],bytes32[],bytes32[])"
  says: "the bridge implementation's code pushes the signerVerification selector"
  for: [what, notes]
- id: "guard"
  source: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  file: "EthereumBridgeStorageV2.sol"
  lines: [720, 723]
  has: "require(msg.sender == bridge() || msg.sender == admin());"
  says: "onlyAllowedOwner admits only the stored bridge or admin"
  for: [evidence-2, what, notes]
- id: "setsig"
  source: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  file: "EthereumBridgeStorageV2.sol"
  lines: [798, 809]
  has: "onlyAllowedOwner { emit SignersChanged(_signers, signers_); BridgeUtilsV2.updateMap(_signers, false, _mapSigners); delete _signers; _signers = signers_; BridgeUtilsV2.updateMap(signers_, true, _mapSigners);"
  says: "setSigners, guarded by onlyAllowedOwner, replaces the whole signer set"
  for: [evidence-2, what, justification, notes]
- id: "setcallers"
  source: "0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c"
  file: "EthereumBridgeStorageV2.sol"
  lines: [779, 787]
  has: "onlyOwner { _admin = admin_; _bridge = bridge_; }"
  says: "setCallers lets the owner set the admin and the bridge"
  for: [notes]
- id: "bowner"
  call: "0x540356ad23cf863f42f991a452eb734f4559e635"
  fn: "owner()(address)"
  is: "0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27"
  says: "the bridge's owner is 0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27"
  for: [what, justification, notes]
- id: "fwd-ok"
  call: "0x540356ad23cf863f42f991a452eb734f4559e635"
  data: "0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111"
  from: "0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27"
  is: "0x"
  says: "the bridge's setSigners called by its owner succeeds"
  for: [what, justification, action, notes]
- id: "fwd-other"
  call: "0x540356ad23cf863f42f991a452eb734f4559e635"
  data: "0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Ownable: caller is not the owner"
  says: "the bridge's setSigners called by another account reverts as not the owner"
  for: [what, justification, action, notes]
- id: "fwd-override"
  call: "0x540356ad23cf863f42f991a452eb734f4559e635"
  data: "0xa3772662000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111"
  from: "0xd69d4ebabc988d7dd1ecf2800f8aba60c04d9c27"
  override: {"0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000065": "0x0000000000000000000000002222222222222222222222222222222222222222", "0x0000000000000000000000000000000000000000000000000000000000000066": "0x0000000000000000000000002222222222222222222222222222222222222222"}}}
  reverts: true
  says: "with the registry's admin and bridge slots replaced, the bridge's setSigners called by its owner reverts"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge approves its relays on three of five forgeable signatures."
  claims: "9887f54568915d61902215f6014004a0017f056d0503f9ceb4ad33fddaf1ec29"
related:
- ethereumbridgestoragev2-dbd9164b-rotate-signer-before-migrating
---

## What happens

A bridge asks this registry whether three of five signer keys signed a relay with ECDSA, and pays on the answer. A quantum attacker who derives three of those keys can have any relay approved.

## Evidence

- [signersVerification](https://etherscan.io/address/0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c#code) recovers each signature with ecrecover and needs half the stored signers plus one.
- [setSigners](https://etherscan.io/address/0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c#code) replaces the whole signer set when the bridge or the registry's admin calls it.

## Reviewer notes

### Mechanism

signerVerification (824-831) runs signersVerification (49-63): _getVerifiedSigners recovers each signature with ecrecover, counts a stored signer above the previous one, and the count must equal half the signers plus one, three of five. The bridge 0x5403 calls it. setSigners, by the bridge or the registry's admin, replaces the set; the bridge's owner can call it. The registry is a proxy. The signed path is live: five signers are stored, three must sign, and the registry has no pause. The last relay ran in block 23,439,457. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c
- EIP-1967 admin slot at block 26,700,000: 0x09d4345eefdda263f503fbe25cbb7eca19a4f243
- Sourcify for 0xdbd9164b7eafb7c9b4dcedd5be18bacc498e90b7: verified, name TransparentUpgradeableProxy
- Sourcify for 0xcd6c0ea4b7e94fa5bba7f249d5cad99b41a5172c: verified, name EthereumBridgeStorageV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the bridge 0x5403 holds 0.0001 TUSD and no ETH at the block; its owner can call setSigners
- Ruled out: one signature being enough: exactly three distinct signers must count.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
