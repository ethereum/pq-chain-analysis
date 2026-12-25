---
id: eternalstorageproxy-fa14244c-signer-key
format: 2
title: "Bridge mints wPIRL on one of three validators' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "One forged key mints wPIRL without limit; the proxy owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfa14244c3b1995bd359d0ab91238dea6600a3845"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa14244c3b1995bd359d0ab91238dea6600a3845#code
  proxy_of: "0x0da80978128007ae9d8c69f957b43062f641be99"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2"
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
- id: "exec"
  source: "0x0da80978128007ae9d8c69f957b43062f641be99"
  file: "ForeignBridgeNativeToErc.sol"
  lines: [910, 911]
  has: "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"
  says: "executeSignatures checks the validators' signatures before relaying"
  for: [evidence-1, what]
- id: "ecdsa"
  source: "0x0da80978128007ae9d8c69f957b43062f641be99"
  file: "ForeignBridgeNativeToErc.sol"
  line: 270
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "isval"
  source: "0x0da80978128007ae9d8c69f957b43062f641be99"
  file: "ForeignBridgeNativeToErc.sol"
  line: 271
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for: [evidence-1, what, justification, action]
- id: "mint"
  source: "0x0da80978128007ae9d8c69f957b43062f641be99"
  file: "ForeignBridgeNativeToErc.sol"
  line: 1352
  has: "return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);"
  says: "a relayed message mints the bridged token to the recipient"
  for: [what]
- id: "vc"
  call: "0xfa14244c3b1995bd359d0ab91238dea6600a3845"
  fn: "validatorContract()(address)"
  is: "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba"
  says: "the validator set the bridge trusts"
  for: [what]
- id: "req"
  call: "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature is required"
  for: [what]
- id: "count"
  call: "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba"
  fn: "validatorCount()(uint256)"
  is: "3"
  says: "the set has three validators"
  for: [what]
- id: "token"
  call: "0xfa14244c3b1995bd359d0ab91238dea6600a3845"
  fn: "erc677token()(address)"
  is: "0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12"
  says: "the token the bridge mints"
  for: [what]
- id: "sym"
  call: "0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12"
  fn: "symbol()(string)"
  is: "wPIRL"
  says: "the minted token is wPIRL"
  for: [what]
- id: "add"
  source: "0xf82fddb81bb48b251d544b0b4b7402566403e39c"
  file: "BridgeValidators.sol"
  line: 356
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the owner can add a validator"
  for: [evidence-2]
- id: "remove"
  source: "0xf82fddb81bb48b251d544b0b4b7402566403e39c"
  file: "BridgeValidators.sol"
  line: 361
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the owner can remove a validator"
  for: [evidence-2]
- id: "onlyowner"
  source: "0xf82fddb81bb48b251d544b0b4b7402566403e39c"
  file: "BridgeValidators.sol"
  line: 52
  has: "require(msg.sender == owner());"
  says: "owner functions check the caller directly, not a signature"
  for: [evidence-2]
- id: "vowner"
  call: "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba"
  fn: "owner()(address)"
  is: "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2"
  says: "the validator set's owner"
  for: [evidence-2]
- id: "do-upgrade"
  call: "0xfa14244c3b1995bd359d0ab91238dea6600a3845"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2"
  is: "0x"
  says: "an upgrade passes when 0xa1b8…f8f2 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xfa14244c3b1995bd359d0ab91238dea6600a3845"
  data: "0x3ad06d1600000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "impl"
  call: "0xfa14244c3b1995bd359d0ab91238dea6600a3845"
  fn: "implementation()(address)"
  is: "0x0da80978128007ae9d8c69f957b43062f641be99"
  says: "the proxy runs ForeignBridgeNativeToErc at 0x0da80978"
  for: [proxy_of]
- id: "powner"
  call: "0xfa14244c3b1995bd359d0ab91238dea6600a3845"
  fn: "upgradeabilityOwner()(address)"
  is: "0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2"
  says: "the proxy's upgradeability owner"
  for: [upgradeable]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eternalstorageproxy-fa14244c-rotate-signer-before-migrating
---

## What happens

This bridge mints wPIRL when one of its three validators signs the transfer with ECDSA. A quantum attacker who derives any one of those keys can mint any amount and dilute every holder.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x0da80978128007ae9d8c69f957b43062f641be99#code) recovers each signature with ecrecover and requires the signer to be a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0xf82fddb81bb48b251d544b0b4b7402566403e39c#code) let the validator set's owner replace a validator.

## Reviewer notes

### Mechanism

The proxy runs ForeignBridgeNativeToErc. executeSignatures (910) calls Message.hasEnoughValidSignatures (242-275): requiredSignatures (1) signatures, ecrecover, a listed validator each; then it mints (1352). One account owns the bridge, its proxy and the validator list. That account and the validators have sent nothing since June 2024. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2
- Sourcify for 0xfa14244c3b1995bd359d0ab91238dea6600a3845: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second validator being needed: one signature is required.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
