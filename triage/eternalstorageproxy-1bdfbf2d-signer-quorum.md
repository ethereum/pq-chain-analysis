---
id: eternalstorageproxy-1bdfbf2d-signer-quorum
format: 2
title: "WBTC bridge releases on two of three validators' ECDSA keys"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eternalstorageproxy-1bdfbf2d-rotate-signer-before-migrating
---

## What happens

This bridge pays out WBTC when two of its three validators have signed the transfer with ECDSA. A quantum attacker who derives two keys can release what the bridge holds. It is empty at the block, and deposits would fill it again.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x7fc8b3a967a23700c0e58d509825561ce0be19f0#code) recovers each signature with ecrecover and requires every signer to be a validator.

## Reviewer notes

### Mechanism

The recovery is a plain Solidity ecrecover call, so it forwards all remaining gas. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the proxy's owner.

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
