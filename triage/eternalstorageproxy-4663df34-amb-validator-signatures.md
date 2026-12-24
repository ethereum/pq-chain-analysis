---
id: eternalstorageproxy-4663df34-amb-validator-signatures
format: 2
title: "Q bridge token vault releases its USDC on two forgeable validator signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys release the held tokens; a 3-signature Safe can upgrade the vault."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x15c4763f350b90c3e19aa3f654e766f4957019d3#code"
  proxy_of: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9184e85bea1e31db97b7379af7accb7a17b79ebe"
value:
  usd: 51199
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
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "implementation()(address)"
  is: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  says: "the proxy reports this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "upowner"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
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
  source: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  file: "contracts/upgradeability/OwnedUpgradeabilityProxy.sol"
  lines: [48, 48]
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
  - evidence-2
  - justification
- id: "gate"
  source: "0xac2b6ced00383473cda4d3f823c36f8e0cc9d4f3"
  file: "contracts/upgradeable_contracts/arbitrary_message/BasicForeignAMB.sol"
  line: 16
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "a message runs only after the validator signature check"
  for:
  - what
  - evidence-2
  - justification
- id: "required"
  call: "0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97"
  fn: "requiredSignatures()(uint256)"
  is: 2
  says: "two validator signatures are enough"
  for:
  - what
  - evidence-2
  - justification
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
- id: "other"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "mediatorContractOnOtherSide()(address)"
  is: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  says: "the Q-side mediator a message must name"
  for:
  - what
  - notes
- id: "only-bridge"
  source: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  file: "contracts/upgradeable_contracts/BasicAMBMediator.sol"
  line: 29
  has: "require(bridge.messageSender() == mediatorContractOnOtherSide());"
  says: "only a bridge message that names the other-side mediator is accepted"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0x15c4763f350b90c3e19aa3f654e766f4957019d3"
  file: "contracts/upgradeable_contracts/ForeignOmnibridge.sol"
  line: 88
  has: "_releaseTokens(_isNative, _token, _recipient, _value, _value);"
  says: "a bridge message releases the named tokens to the named recipient"
  for:
  - what
  - evidence-1
  - justification
- id: "bal-a0b8"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4663df344ccc2dc54a332f5c27c008d766773856"]
  is: 43187210301
  says: "it holds this USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "bal-c02a"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4663df344ccc2dc54a332f5c27c008d766773856"]
  is: 1338677151764016011
  says: "it holds 1.34 WETH"
  for:
  - what
  - evidence-3
- id: "usdc-day"
  call: "0x4663df344ccc2dc54a332f5c27c008d766773856"
  fn: "executionDailyLimit(address)(uint256)"
  args: ["0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 30000000000000
  says: "30 million USDC may leave per day, above what it holds"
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

This vault holds the USDC, WETH and other tokens users bridged to the Q blockchain. It pays them out when the Q message bridge says so, and that bridge believes ECDSA signatures of two of four validators. A quantum attacker who derives two keys can take the tokens.

## Evidence

- [The vault](https://etherscan.io/address/0x15c4763f350b90c3e19aa3f654e766f4957019d3#code) releases the named tokens to the named recipient when its bridge calls it for the Q-side vault.
- Its bridge is the [Q message bridge](https://etherscan.io/address/0xbaf08dc9e3d1cc5b027cc748fcdc1406bc61bb97), which runs a message once two of four validators' ECDSA signatures check out.
- It holds 43,187 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x4663df344ccc2dc54a332f5c27c008d766773856) and 1.34 WETH.

## Reviewer notes

### Mechanism

handleNativeTokens (BasicOmnibridge.sol 158) takes calls only from the bridge 0xbaf08dc9 when its messageSender() is the Q-side mediator; _handleTokens (ForeignOmnibridge.sol 75) checks the token's limits (30 million USDC per day, above the balance) and releases. Rated MEDIUM (exposure rubric, step 3): the code can be replaced only by multi-signature wallets, and a post-quantum check needs an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,222 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x9184e85bea1e31db97b7379af7accb7a17b79ebe
- Sourcify for 0x4663df344ccc2dc54a332f5c27c008d766773856: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 5 priced tokens = $51,199
- Ruled out: another caller of the paying function: onlyMediator admits only the bridge.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
