---
id: eternalstorageproxy-89d42d87-signer-key
format: 2
title: "DAI bridge pays withdrawals on one validator's forgeable signature"
status: candidate
severity: MEDIUM
justification: "One forged key pays out all deposits; the proxy owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  name: "EternalStorageProxy"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6#code
  proxy_of: "0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum validator signature."
evidence_level: source
checks:
- id: "sel"
  selector: "0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6"
  fn: "executeSignatures(bytes,bytes)"
  says: "the implementation has the signed withdrawal function"
  for: [evidence-1, what]
- id: "ecr"
  bytecode: "0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6"
  has: "0x60206040516020810390808403906000865af1"
  says: "the implementation calls a precompile with hash, v, r and s and all remaining gas, the shape of ecrecover; no fixed gas amount"
  for: [evidence-1, what, justification, action]
- id: "isvalsel"
  selector: "0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6"
  fn: "isValidator(address)"
  says: "the implementation asks the validator contract isValidator"
  for: [what]
- id: "vc"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  fn: "validatorContract()(address)"
  is: "0x875c563bc7d78c4030ef022e98f9fad1ea700ec6"
  says: "the bridge trusts the validator contract 0x875c563b"
  for: [what]
- id: "init"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  fn: "isInitialized()(bool)"
  is: "true"
  says: "the bridge is initialized"
  for: [what]
- id: "req"
  call: "0x875c563bc7d78c4030ef022e98f9fad1ea700ec6"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature is required"
  for: [what, justification, action]
- id: "list"
  call: "0x875c563bc7d78c4030ef022e98f9fad1ea700ec6"
  fn: "validatorList()(address[])"
  is: ["0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff"]
  says: "the validator contract lists one validator, 0x2fdf3a8d"
  for: [evidence-2, what]
- id: "vowner"
  call: "0x875c563bc7d78c4030ef022e98f9fad1ea700ec6"
  fn: "owner()(address)"
  is: "0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff"
  says: "the validator contract's owner is the validator itself, 0x2fdf3a8d"
  for: [evidence-2, what]
- id: "add"
  source: "0x266a26e2712d93d7caea50db80c3abcc0084969e"
  file: "BridgeValidators.sol"
  lines: [356, 359]
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the owner can add a validator"
  for: [evidence-2, what]
- id: "remove"
  source: "0x266a26e2712d93d7caea50db80c3abcc0084969e"
  file: "BridgeValidators.sol"
  lines: [361, 364]
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the owner can remove a validator"
  for: [evidence-2]
- id: "onlyowner"
  source: "0x266a26e2712d93d7caea50db80c3abcc0084969e"
  file: "BridgeValidators.sol"
  line: 52
  has: "require(msg.sender == owner());"
  says: "onlyOwner admits the owner's own direct call, with no signature"
  for: [evidence-2]
- id: "token"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  fn: "erc20token()(address)"
  is: "0x6b175474e89094c44da98b954eedeac495271d0f"
  says: "the bridged token is DAI"
  for: [what]
- id: "daibal"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"]
  is: "0"
  says: "the bridge holds no DAI"
  for: [what]
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"]
  is: "0"
  says: "the bridge holds no ETH"
  for: [what]
- id: "sim-ok"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  data: "0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000029a2241af62c0000111111111111111111111111111111111111111111111111111111111111111189d42d875251b4ef16af1b88ce55f930e38b5fe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011c1128c77b3fe824669a423b53ab67a1af54072835764bbbe541045a71c5c0ea2d5c55755d75b38a9c2fb7822496bf6bde68fc371c1d007ac60f926313c2a9785c000000000000000000000000000000000000000000000000000000000000"
  override: {"0x875c563bc7d78c4030ef022e98f9fad1ea700ec6": {"stateDiff": {"0x2d4f5d1455a08411e679d07e8761ca9cfd89c90947f57971c31f776db843b046": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}, "0x6b175474e89094c44da98b954eedeac495271d0f": {"stateDiff": {"0xc23f4a969b7255490aa859dbae54887f16f7e96f9dd75c8ac0f77aaa999d1a5d": "0x00000000000000000000000000000000000000000000000029a2241af62c0000"}}}
  is: "0x"
  says: "a 3 DAI withdrawal signed by a test key that an override lists as validator, with 3 DAI given to the bridge, succeeds"
  for: [evidence-1, what]
- id: "sim-nosig"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  data: "0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000029a2241af62c0000111111111111111111111111111111111111111111111111111111111111111189d42d875251b4ef16af1b88ce55f930e38b5fe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011c1128c77b3fe824669a423b53ab67a1af54072835764bbbe541045a71c5c0ea2d5c55755d75b38a9c2fb7822496bf6bde68fc371c1d007ac60f926313c2a9785c000000000000000000000000000000000000000000000000000000000000"
  override: {"0x6b175474e89094c44da98b954eedeac495271d0f": {"stateDiff": {"0xc23f4a969b7255490aa859dbae54887f16f7e96f9dd75c8ac0f77aaa999d1a5d": "0x00000000000000000000000000000000000000000000000029a2241af62c0000"}}}
  reverts: true
  says: "the same withdrawal, signed by a key that is not a listed validator, is refused"
  for: [evidence-1, what]
- id: "sim-nofunds"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  data: "0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000029a2241af62c0000111111111111111111111111111111111111111111111111111111111111111189d42d875251b4ef16af1b88ce55f930e38b5fe10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042011c1128c77b3fe824669a423b53ab67a1af54072835764bbbe541045a71c5c0ea2d5c55755d75b38a9c2fb7822496bf6bde68fc371c1d007ac60f926313c2a9785c000000000000000000000000000000000000000000000000000000000000"
  override: {"0x875c563bc7d78c4030ef022e98f9fad1ea700ec6": {"stateDiff": {"0x2d4f5d1455a08411e679d07e8761ca9cfd89c90947f57971c31f776db843b046": "0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff"}}}
  reverts_with: "Dai/insufficient-balance"
  says: "with the test validator but the bridge's real balance, the withdrawal fails for lack of DAI"
  for: [what]
- id: "do-upgrade"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff"
  is: "0x"
  says: "an upgrade passes when 0x2fdf…a8ff calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "slot8"
  storage: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  slot: "0x8"
  is: "0x0000000000000000000000003068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6"
  says: "the proxy keeps its implementation, 0x3068256d, in storage slot 8"
  for: [proxy_of]
- id: "upgrade"
  source: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  file: "EternalStorageProxy.sol"
  line: 300
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "the upgradeability owner can change the implementation"
  for: [upgradeable]
- id: "upowner"
  call: "0x89d42d875251b4ef16af1b88ce55f930e38b5fe1"
  fn: "upgradeabilityOwner()(address)"
  is: "0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff"
  says: "the proxy's upgradeability owner is 0x2fdf3a8d"
  for: [upgradeable]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eternalstorageproxy-89d42d87-rotate-signer-before-migrating
---

## What happens

This bridge pays DAI when its one listed validator signs a withdrawal with ECDSA. It holds no DAI at this block. A quantum attacker who derives that key can sign withdrawals of every later deposit to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x3068256d70e7ad5001e1a3f6c9e3dfa2ccc023f6#code) (unverified) pays a withdrawal signed by a listed validator and refuses one signed by another key.
- [addValidator and removeValidator](https://etherscan.io/address/0x266a26e2712d93d7caea50db80c3abcc0084969e#code) let the validator contract's owner, the validator's own key, replace it.

## Reviewer notes

### Mechanism

Unverified implementation. executeSignatures(bytes,bytes) checks the packed signatures against the validator contract: ecrecover, isValidator, requiredSignatures (1). Then it pays the DAI. The validator's own account owns the list. The last withdrawal was in block 12,386,450. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x2fdf3a8d3cd8dd24cc1d46b8a51411c3f806a8ff
- Sourcify for 0x89d42d875251b4ef16af1b88ce55f930e38b5fe1: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one is listed.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: code: bytecode, because no site shows the source of the implementation.
