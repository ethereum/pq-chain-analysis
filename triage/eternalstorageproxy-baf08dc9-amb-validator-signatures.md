---
id: eternalstorageproxy-baf08dc9-amb-validator-signatures
format: 2
title: "Q blockchain bridge messages can be forged with two validators' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys release the bridge's token vault; a 3-signature Safe can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3#code"
  proxy_of: "0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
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
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "implementation()(address)"
  is: "0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "upgradeabilityOwner()(address)"
  is: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
  says: "the upgradeability owner is a Safe"
  for:
  - admin
  - upgradeable
  - action
  - justification
- id: "upthr"
  call: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that wallet needs 3 of its owners"
  for:
  - justification
  - action
- id: "upgrade"
  source: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  file: "contracts/upgradeability/OwnedUpgradeabilityProxy.sol"
  lines: [49, 49]
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "only the upgradeability owner can replace the code"
  for:
  - upgradeable
  - action
  - justification
- id: "ecdsa"
  source: "0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3"
  file: "contracts/libraries/Message.sol"
  lines: [123, 124]
  has: "address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));"
  says: "each signature is recovered with ecrecover and must come from a listed validator"
  for:
  - what
  - evidence-1
  - justification
- id: "gate"
  source: "0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3"
  file: "contracts/upgradeable_contracts/arbitrary_message/BasicForeignAMB.sol"
  line: 16
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-1
  - justification
- id: "required"
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-1
  - justification
- id: "valset"
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "validatorContract()(address)"
  is: "0x7894fde7efe3a00479d57f3ca4fa9e4310817964"
  says: "the contract that lists the validators"
  for:
  - what
  - notes
- id: "valcount"
  call: "0x7894fde7efe3a00479d57f3ca4fa9e4310817964"
  fn: "validatorCount()(uint256)"
  is: 4
  says: "it lists 4 validators"
  for:
  - what
  - evidence-1
- id: "bridge-4663"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "bridgeContract()(address)"
  is: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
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
  args: ["0x4663df344ccc2dc54a332f5c27c008d766773856"]
  is: 43187210301
  says: "the token vault holds this USDC"
  for:
  - what
  - evidence-2
  - whose
- id: "real"
  tx: "0x2cae8e2f198ef7c6ed977937f79ec734ef3487fc2da55121cd49b29330040978"
  to: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  ok: true
  says: "a relayed message ran in block 26,633,165"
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

This contract runs messages from the Q blockchain once two of its four validators sign them with ECDSA. A quantum attacker who derives two keys can send any message, and the bridge's token vault then pays out the USDC, WETH and other tokens users deposited.

## Evidence

- [executeSignatures](https://etherscan.io/address/0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3#code) recovers each signature with ecrecover and runs the message once two of four validators have signed.
- The bridge's [token vault](https://etherscan.io/address/0x4663df344ccc2dc54a332f5c27c008d766773856) obeys it and holds 43,187 USDC among other tokens.
- [A relayed message](https://etherscan.io/tx/0x2cae8e2f198ef7c6ed977937f79ec734ef3487fc2da55121cd49b29330040978) ran in block 26,633,165; anyone can submit one.

## Reviewer notes

### Mechanism

executeSignatures (BasicForeignAMB.sol 15) calls Message.hasEnoughValidSignatures, which recovers requiredSignatures() signatures with ecrecover and asks BridgeValidators whether each signer is listed; MessageProcessor then calls the executor. The token vault 0x4663df34 (ForeignOmnibridge) reads messageSender() from this contract. A 3-of-5 Safe owns the proxy. Rated MEDIUM (exposure rubric, step 3): the validators and the code can be replaced only by multi-signature wallets, and a post-quantum check needs an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x9184e85bea1e31db97b7379af7accb7a17b79ebe
- Sourcify for 0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check on executeSignatures: any account can submit.
- Ruled out: a second check beside the validators: this version has none.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
