---
id: eternalstorageproxy-1bdfbf2d-signer-quorum
format: 2
title: "WBTC bridge releases on two of three validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged validator keys release the WBTC held; an owner account can upgrade the proxy."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "exec-body"
  source: "0x7fc8b3a967a23700c0e58d509825561ce0be19f0"
  file: "ForeignBridgeErcToErcV2.sol"
  lines: [712, 724]
  has: "function executeSignatures(uint8[] vs, bytes32[] rs, bytes32[] ss, bytes message) external {"
  says: "anyone may call executeSignatures; it checks the signatures, refuses an already-relayed message and pays the recipient"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x7fc8b3a967a23700c0e58d509825561ce0be19f0"
  file: "ForeignBridgeErcToErcV2.sol"
  line: 153
  has: "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "isvalidator"
  source: "0x7fc8b3a967a23700c0e58d509825561ce0be19f0"
  file: "ForeignBridgeErcToErcV2.sol"
  line: 154
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "each recovered address must be a validator held by the validator contract"
  for:
  - evidence-1
- id: "required-read"
  source: "0x7fc8b3a967a23700c0e58d509825561ce0be19f0"
  file: "ForeignBridgeErcToErcV2.sol"
  line: 147
  has: "uint256 requiredSignatures = _validatorContract.requiredSignatures();"
  says: "the number of signatures needed is read from the validator contract"
  for:
  - what
- id: "erc20"
  call: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  fn: "erc20token()(address)"
  is: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  says: "the bridge's token is WBTC"
  for:
  - what
- id: "wbtc-balance"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"]
  is: 0
  says: "it holds 0 WBTC at the block"
  for:
  - what
- id: "proxy-owner"
  call: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  fn: "proxyOwner()(address)"
  is: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
  says: "the proxy's upgradeability owner is set at the block"
  for:
  - justification
  - action
  - upgradeable
- id: "upgrade-path"
  source: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  file: "EternalStorageProxy.sol"
  line: 252
  has: "function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {"
  says: "the proxy owner can change the code behind the proxy"
  for:
  - justification
  - action
  - upgradeable
- id: "owner-now"
  call: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  fn: "owner()(address)"
  is: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "impl-ptr"
  call: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  fn: "implementation()(address)"
  is: "0x7fc8b3a967a23700c0e58d509825561ce0be19f0"
  says: "the proxy's implementation is the ForeignBridgeErcToErcV2 code read here"
  for:
  - notes
  - justification
- id: "eth-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"]
  is: "0"
  says: "the bridge holds no ETH at the block"
  for:
  - notes
  - justification
- id: "required"
  call: "0x69a186151c49b72778411ee40b11720e03dfbc29"
  fn: "requiredSignatures()(uint256)"
  is: "2"
  says: "two signatures are required at the block"
  for:
  - notes
  - justification
- id: "vcount"
  call: "0x69a186151c49b72778411ee40b11720e03dfbc29"
  fn: "validatorCount()(uint256)"
  is: "3"
  says: "the validator set holds three validators at the block"
  for:
  - notes
  - justification
- id: "vlist"
  call: "0x69a186151c49b72778411ee40b11720e03dfbc29"
  fn: "validatorsList()(address[])"
  is: ["0x300006e3819a9baf8698f206901bbfa1ee30cfd9", "0x30011c0c029b534ca5b3f2f32355a313940b2693", "0x30022477a85395d34031f049a798396630236851"]
  says: "the three validator addresses at the block"
  for:
  - notes
  - justification
- id: "vowner"
  call: "0x69a186151c49b72778411ee40b11720e03dfbc29"
  fn: "owner()(address)"
  is: "0x2096b96e51c839182df8ca0a5c88033390de1fb9"
  says: "the validator set's owner, who alone can add or remove validators, is set at the block"
  for:
  - notes
  - justification
- id: "v1-code"
  code: "0x300006e3819a9baf8698f206901bbfa1ee30cfd9"
  is: "empty"
  says: "the first validator's account holds no code at the block"
  for:
  - notes
  - justification
- id: "v2-code"
  code: "0x30011c0c029b534ca5b3f2f32355a313940b2693"
  is: "empty"
  says: "the second validator's account holds no code at the block"
  for:
  - notes
  - justification
- id: "v3-code"
  code: "0x30022477a85395d34031f049a798396630236851"
  is: "empty"
  says: "the third validator's account holds no code at the block"
  for:
  - notes
  - justification
- id: "daily-limit"
  call: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  fn: "executionDailyLimit()(uint256)"
  is: "500000000001"
  says: "the daily execution limit is above zero"
  for:
  - notes
- id: "per-tx-limit"
  call: "0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98"
  fn: "executionMaxPerTx()(uint256)"
  is: "500000000000"
  says: "the per-transaction execution limit is above zero"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures needs two of three codeless validators through ecrecover; execution limits above zero; WBTC bridge, proxy upgradeable"
  claims: "6e80147696e221d83e554c3fe7cc4d9d76821a7e29192b6ef7247fe6c7a35251"
related:
- eternalstorageproxy-1bdfbf2d-rotate-signer-before-migrating
---

## What happens

This bridge pays out WBTC when two of its three validators have signed the transfer with ECDSA. A quantum attacker who derives two keys can release what the bridge holds. It is empty at the block, and deposits would fill it again.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x7fc8b3a967a23700c0e58d509825561ce0be19f0#code) recovers each signature with ecrecover and requires every signer to be a validator.

## Reviewer notes

### Mechanism

The recovery is a plain Solidity ecrecover call, so it forwards all remaining gas. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the proxy's owner. The path is live at the block: executeSignatures has no pause, the execution limits are above zero, and two of the three listed validators, all without code, release a transfer.

### Checks

- eth_getCode at block 26,700,000: 1,137 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x2096b96e51c839182df8ca0a5c88033390de1fb9
- Sourcify for 0x1bdfbf2df97ac0dc3b303db22f137e171cff0c98: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the validator set, the execution limits and the balances read at the block; MEDIUM kept (exposure rubric, step 3: a contract upgrade).