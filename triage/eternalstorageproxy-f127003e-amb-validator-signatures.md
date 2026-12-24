---
id: eternalstorageproxy-f127003e-amb-validator-signatures
format: 2
title: "Elastos ETH vault releases its ETH on two forgeable validator signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys release the held ETH; a 4-signature wallet can upgrade the vault."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68#code"
  proxy_of: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3184be270b57e1e45bbb567ec13ac109748c22ea"
value:
  usd: 17720
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to require a post-quantum attestation beside the bridge's message before it pays."
evidence_level: source
checks:
- id: "impl"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "implementation()(address)"
  is: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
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
  source: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  file: "EternalStorageProxy.sol"
  lines: [303, 303]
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
  - evidence-2
  - justification
- id: "gate"
  source: "0x44f7d2af9e173314fe933a1a153bc1118008b8c6"
  file: "ForeignAMB.sol"
  line: 1387
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-2
  - justification
- id: "required"
  call: "0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-2
  - justification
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
- id: "other"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "mediatorContractOnOtherSide()(address)"
  is: "0x314dfec1fb4de1e0be70f260d0a065e497f7e2eb"
  says: "the Elastos-side mediator a message must name"
  for:
  - what
  - notes
- id: "only-bridge"
  source: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  file: "HomeAMBNativeToErc20.sol"
  lines: [396, 397]
  has: "require(msg.sender == address(bridgeContract())); require(messageSender() == mediatorContractOnOtherSide());"
  says: "only a bridge message that names the other-side mediator is accepted"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68"
  file: "HomeAMBNativeToErc20.sol"
  line: 1202
  has: "Address.safeSendValue(_receiver, valueToTransfer);"
  says: "a bridge message sends ETH to the named recipient"
  for:
  - what
  - evidence-1
  - justification
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf127003ea39878efeee89aa4e22248cc6cb7728e"]
  is: 11363448534024970210
  says: "it holds 11.36 ETH"
  for:
  - what
  - evidence-3
  - whose
- id: "max"
  call: "0xf127003ea39878efeee89aa4e22248cc6cb7728e"
  fn: "executionMaxPerTx()(uint256)"
  is: 750000000000000000000000
  says: "one message may release far more than it holds"
  for:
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

This vault holds the ETH users bridged to the Elastos chain. It pays ETH out when the Elastos message bridge says so, and that bridge believes two validators' ECDSA signatures. A quantum attacker who derives both keys can take the ETH.

## Evidence

- [The vault](https://etherscan.io/address/0xca26b2c0e732f9d907aa4fe9b6b9e7a4304b8d68#code) sends ETH to the named recipient when its bridge calls it for the Elastos-side vault.
- Its bridge is the [Elastos message bridge](https://etherscan.io/address/0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8), which runs a message once two of its two validators' ECDSA signatures check out.
- It holds [11.36 ETH](https://etherscan.io/address/0xf127003ea39878efeee89aa4e22248cc6cb7728e).

## Reviewer notes

### Mechanism

handleBridgedTokens (HomeAMBNativeToErc20.sol 871) takes calls only from the bridge 0x4fa2ebf8 when its messageSender() is the Elastos-side mediator, checks the daily and per-message limits (far above the balance) and sends ETH. Rated MEDIUM (exposure rubric, step 3): the code can be replaced only by multi-signature wallets, and a post-quantum check needs an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x545af626985dc4f791cc38e477940daa18b531d5
- Sourcify for 0xf127003ea39878efeee89aa4e22248cc6cb7728e: verified, name EternalStorageProxy
- value at block 26,700,000: 11.36 ETH + 1 priced token = $17,720
- Ruled out: another caller of the paying function: onlyMediator admits only the bridge.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
