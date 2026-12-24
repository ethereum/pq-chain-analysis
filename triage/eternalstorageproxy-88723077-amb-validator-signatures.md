---
id: eternalstorageproxy-88723077-amb-validator-signatures
format: 2
title: "Bridged ELA can be minted on two forgeable validator signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys mint ELA with nothing behind it; a 4-signature wallet can upgrade the minter."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x0582d4d3ac4dc8a5f05bf39a441549a3612397d9#code"
  proxy_of: "0x0582d4d3ac4dc8a5f05bf39a441549a3612397d9"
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
action: "Upgrade the minter to require a post-quantum attestation beside the bridge's message before it mints."
evidence_level: source
checks:
- id: "impl"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  fn: "implementation()(address)"
  is: "0x0582d4d3ac4dc8a5f05bf39a441549a3612397d9"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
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
  source: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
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
- id: "other"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  fn: "mediatorContractOnOtherSide()(address)"
  is: "0xe235cbc85e26824e4d855d4d0ac80f3a85a520e4"
  says: "the Elastos-side mediator a message must name"
  for:
  - what
  - notes
- id: "only-bridge"
  source: "0x0582d4d3ac4dc8a5f05bf39a441549a3612397d9"
  file: "ForeignAMBNativeToErc20.sol"
  lines: [396, 397]
  has: "require(msg.sender == address(bridgeContract())); require(messageSender() == mediatorContractOnOtherSide());"
  says: "only a bridge message that names the other-side mediator is accepted"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0x0582d4d3ac4dc8a5f05bf39a441549a3612397d9"
  file: "ForeignAMBNativeToErc20.sol"
  line: 1297
  has: "IBurnableMintableERC677Token(erc677token()).mint(_receiver, valueToMint);"
  says: "a bridge message mints ELA to the named recipient"
  for:
  - what
  - evidence-1
  - justification
- id: "token"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  fn: "erc677token()(address)"
  is: "0xe6fd75ff38adca4b97fbcd938c86b98772431867"
  says: "the token it mints is bridged ELA"
  for:
  - what
  - evidence-3
- id: "supply"
  call: "0xe6fd75ff38adca4b97fbcd938c86b98772431867"
  fn: "totalSupply()(uint256)"
  is: 6634293144034338761021095
  says: "6.6 million ELA exist on Ethereum"
  for:
  - evidence-3
  - whose
- id: "max"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  fn: "executionMaxPerTx()(uint256)"
  is: 1500000000000000000000000
  says: "one message may mint up to 1.5 million ELA"
  for:
  - evidence-3
- id: "day"
  call: "0x88723077663f9e24091d2c30c2a2ce213d9080c6"
  fn: "executionDailyLimit()(uint256)"
  is: 30000000000000000000000000
  says: "up to 30 million ELA per day"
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

This contract mints ELA on Ethereum when the Elastos message bridge says a user locked it on Elastos. That bridge believes two validators' ECDSA signatures. A quantum attacker who derives both keys can mint ELA nobody locked, at the cost of everyone who holds it.

## Evidence

- [The minter](https://etherscan.io/address/0x0582d4d3ac4dc8a5f05bf39a441549a3612397d9#code) mints ELA to the named recipient when its bridge calls it for the Elastos-side contract.
- Its bridge is the [Elastos message bridge](https://etherscan.io/address/0x4fa2ebf8ac682f30aafaef1048c86dfd0887f1c8), which runs a message once two of its two validators' ECDSA signatures check out.
- 6.6 million [ELA](https://etherscan.io/token/0xe6fd75ff38adca4b97fbcd938c86b98772431867) exist on Ethereum; one message may mint up to 1.5 million more.

## Reviewer notes

### Mechanism

handleBridgedTokens (ForeignAMBNativeToErc20.sol 871) takes calls only from the bridge 0x4fa2ebf8 when its messageSender() is the Elastos-side mediator, checks the limits (1.5 million ELA per message, 30 million per day) and mints to the recipient. Rated MEDIUM (exposure rubric, step 3): the code can be replaced only by multi-signature wallets, and a post-quantum check needs an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x545af626985dc4f791cc38e477940daa18b531d5
- Sourcify for 0x88723077663f9e24091d2c30c2a2ce213d9080c6: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another caller of the paying function: onlyMediator admits only the bridge.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
