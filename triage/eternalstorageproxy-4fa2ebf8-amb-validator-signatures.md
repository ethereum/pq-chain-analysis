---
id: eternalstorageproxy-4fa2ebf8-amb-validator-signatures
format: 2
title: "Elastos bridge messages can be forged with two validators' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys release what the bridge's vaults hold; a 4-signature wallet can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x44f7d2af9e173314fe933a1a153bc1118008b8c6#code"
  proxy_of: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge so that a message also needs a post-quantum signature from its validators."
evidence_level: source
checks:
- id: "impl"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "implementation()(address)"
  is: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "upgradeabilityOwner()(address)"
  is: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  says: "the upgradeability owner is a multi-signature wallet"
  for:
  - admin
  - upgradeable
  - action
  - justification
- id: "upthr"
  call: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
  fn: "required()(uint256)"
  is: 4
  says: "that wallet needs 4 of its owners"
  for:
  - justification
  - action
- id: "upgrade"
  source: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  file: "EternalStorageProxy.sol"
  lines: [299, 299]
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "only the upgradeability owner can replace the code"
  for:
  - upgradeable
  - action
  - justification
- id: "ecdsa"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  lines: [156, 157]
  has: "address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));"
  says: "each signature is recovered with ecrecover and must come from a listed validator"
  for:
  - what
  - evidence-1
  - justification
- id: "gate"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  line: 1387
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-1
  - justification
- id: "required"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-1
  - justification
- id: "valset"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "validatorContract()(address)"
  is: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  says: "the contract that lists the validators"
  for:
  - what
  - notes
- id: "valcount"
  call: "0xf471f4beed9c74c70ce7ac4810b8c17922329150"
  fn: "validatorCount()(uint256)"
  is: 2
  says: "it lists 2 validators"
  for:
  - what
  - evidence-1
- id: "bridge-fbec"
  call: "0xfbec16ac396431162789ff4b5f65f47978988d7f"
  fn: "bridgeContract()(address)"
  is: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: "bridge-f127"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "bridgeContract()(address)"
  is: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: "bridge-8872"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  fn: "bridgeContract()(address)"
  is: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  says: "this mediator obeys this message bridge"
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - whose
- id: "bal-a0b8"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfbec16ac396431162789ff4b5f65f47978988d7f"]
  is: 108504519353
  says: "the token vault holds this USDC"
  for:
  - what
  - evidence-2
  - whose
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf127003ea39878efeee89aa4e22248cc6cb7728e"]
  is: 11363448534024970210
  says: "the ETH vault holds 11.36 ETH"
  for:
  - what
  - evidence-2
  - whose
- id: "ela"
  call: "0xe6fd75ff38adca4b97fbcd938c86b98772431867"
  fn: "owner()(address)"
  is: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  says: "the third vault owns the bridged ELA token and mints it"
  for:
  - what
  - evidence-2
- id: "real"
  tx: "0x8797a8fddf69687e67881ef6d8bc78604132b46e74c2aa78a20dec6513f362b1"
  to: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  ok: true
  says: "a relayed message ran in block 26,659,623"
  for:
  - evidence-3
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract runs messages from the Elastos chain once two validators sign them with ECDSA. A quantum attacker who derives both keys can send any message, and the bridge's vaults then pay out their USDC and ETH and mint bridged ELA.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x44f7d2af9e173314fe933a1a153bc1118008b8c6#code) recovers each signature with ecrecover and runs the message once both of its two validators have signed.
- Three bridge vaults obey it: [one](https://etherscan.io/address/0xfbec16ac396431162789ff4b5f65f47978988d7f) holds 108,505 USDC, [one](https://etherscan.io/address/0xf127003ea39878efeee89aa4e22248cc6cb7728e) 11.36 ETH, and [one](https://etherscan.io/address/0x88723077663f9e24091d2c30c2a2ce213d9080c6) mints ELA.
- [A relayed message](https://etherscan.io/tx/0x8797a8fddf69687e67881ef6d8bc78604132b46e74c2aa78a20dec6513f362b1) ran in block 26,659,623; anyone can submit one.

## Reviewer notes

### Mechanism

executeSignatures (ForeignAMB.sol 1386) calls Message.hasEnoughValidSignatures, which recovers requiredSignatures() signatures with ecrecover and asks BridgeValidators whether each signer is listed; then the message calls its executor. The executors read messageSender() from this contract, so a forged message can name the Elastos-side mediator. The validator list and the threshold are the owner's to change (0x545af626, 2 signatures); the code is the upgradeability owner's (0x3184be27, 4 of 5). Rated MEDIUM (exposure rubric, step 3): the validators and the code can be replaced only by multi-signature wallets, and a post-quantum check needs an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x545af626985dc4f791cc38e477940daa18b531d5
- Sourcify for 0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check on executeSignatures: any account can submit.
- Ruled out: a Hashi or other second check: this version has none.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
