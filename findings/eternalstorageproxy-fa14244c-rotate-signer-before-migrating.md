---
id: eternalstorageproxy-fa14244c-rotate-signer-before-migrating
format: 2
title: wPIRL bridge validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves to real code, and the owner can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa14244c3b1995bd359d0ab91238dea6600a3845'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x0da80978128007ae9d8c69f957b43062f641be99#code
  proxy_of: '0x0da80978128007ae9d8c69f957b43062f641be99'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a validator's key with addValidator and removeValidator before that validator's account moves to
  real code.
evidence_level: source
checks:
- id: impl
  call: '0xfa14244c3b1995bd359d0ab91238dea6600a3845'
  fn: implementation()(address)
  is: '0x0da80978128007ae9d8c69f957b43062f641be99'
  says: the proxy runs ForeignBridgeNativeToErc at 0x0da80978
  for:
  - proxy_of
- id: upg
  source: '0xfa14244c3b1995bd359d0ab91238dea6600a3845'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can replace the implementation
  for:
  - upgradeable
- id: powner
  call: '0xfa14244c3b1995bd359d0ab91238dea6600a3845'
  fn: upgradeabilityOwner()(address)
  is: '0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2'
  says: the proxy's upgradeability owner
  for:
  - upgradeable
- id: exec
  source: '0x0da80978128007ae9d8c69f957b43062f641be99'
  file: ForeignBridgeNativeToErc.sol
  lines:
  - 910
  - 911
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures checks the validators' signatures before relaying
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0da80978128007ae9d8c69f957b43062f641be99'
  file: ForeignBridgeNativeToErc.sol
  line: 270
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0x0da80978128007ae9d8c69f957b43062f641be99'
  file: ForeignBridgeNativeToErc.sol
  line: 271
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a listed validator
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x0da80978128007ae9d8c69f957b43062f641be99'
  file: ForeignBridgeNativeToErc.sol
  line: 1352
  has: return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);
  says: a relayed message mints the bridged token to the recipient
  for:
  - what
- id: vc
  call: '0xfa14244c3b1995bd359d0ab91238dea6600a3845'
  fn: validatorContract()(address)
  is: '0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba'
  says: the validator set the bridge trusts
  for:
  - what
- id: req
  call: '0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one validator signature is required
  for:
  - what
- id: count
  call: '0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba'
  fn: validatorCount()(uint256)
  is: '3'
  says: the set has three validators
  for:
  - what
- id: token
  call: '0xfa14244c3b1995bd359d0ab91238dea6600a3845'
  fn: erc677token()(address)
  is: '0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12'
  says: the token the bridge mints
  for:
  - what
- id: sym
  call: '0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12'
  fn: symbol()(string)
  is: wPIRL
  says: the minted token is wPIRL
  for:
  - what
- id: add
  source: '0xf82fddb81bb48b251d544b0b4b7402566403e39c'
  file: BridgeValidators.sol
  line: 356
  has: function addValidator(address _validator) external onlyOwner {
  says: the owner can add a validator
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xf82fddb81bb48b251d544b0b4b7402566403e39c'
  file: BridgeValidators.sol
  line: 361
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner can remove a validator
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0xf82fddb81bb48b251d544b0b4b7402566403e39c'
  file: BridgeValidators.sol
  line: 52
  has: require(msg.sender == owner());
  says: owner functions check the caller directly, not a signature
  for:
  - action
  - evidence-2
- id: vowner
  call: '0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba'
  fn: owner()(address)
  is: '0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2'
  says: the validator set's owner
  for:
  - action
  - evidence-2
  - justification
- id: n1a
  nonce: '0xeaaaedd8a813b03e4eab38d17fb5230aa1561a33'
  is: 41
  at: 20000000
  says: validator 1's nonce at block 20,000,000 (2024-06-01)
  for:
  - what
- id: n1b
  nonce: '0xeaaaedd8a813b03e4eab38d17fb5230aa1561a33'
  is: 41
  says: validator 1's nonce is unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x005ec931085c038b3f93c4c75035864d29a6ecbf'
  is: 36
  at: 20000000
  says: validator 2's nonce at block 20,000,000
  for:
  - what
- id: n2b
  nonce: '0x005ec931085c038b3f93c4c75035864d29a6ecbf'
  is: 36
  says: validator 2's nonce is unchanged at the block
  for:
  - what
- id: n3a
  nonce: '0x040b91153cb61aa4badf5c84ed27370787a478f4'
  is: 23
  at: 20000000
  says: validator 3's nonce at block 20,000,000
  for:
  - what
- id: n3b
  nonce: '0x040b91153cb61aa4badf5c84ed27370787a478f4'
  is: 23
  says: validator 3's nonce is unchanged at the block
  for:
  - what
- id: noa
  nonce: '0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2'
  is: 39
  at: 20000000
  says: the owner's nonce at block 20,000,000
  for:
  - what
- id: nob
  nonce: '0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2'
  is: 39
  says: the owner's nonce is unchanged at the block
  for:
  - what
- id: c1
  code: '0xeaaaedd8a813b03e4eab38d17fb5230aa1561a33'
  is: empty
  says: this account has no code at the block
  for:
  - what
- id: c2
  code: '0x005ec931085c038b3f93c4c75035864d29a6ecbf'
  is: empty
  says: this account has no code at the block
  for:
  - what
- id: c3
  code: '0x040b91153cb61aa4badf5c84ed27370787a478f4'
  is: empty
  says: this account has no code at the block
  for:
  - what
- id: co
  code: '0xa1b8fc36c419409a68506376aa7a6a7bf074f8f2'
  is: empty
  says: this account has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fa14244c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if a validator moves its account to code, and the validator-set
    owner can replace it; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures (lines 910, 270-271) admits only ecrecover'd listed validators, and the validator set's owner (EOA) can rotate them via addValidator/removeValidator"
  claims: "edb7dba23e9cff39fd75bec7cd1807db37f65e6b679544217741472b196022e6"
related: []
---

## What happens

This bridge mints wPIRL on Ethereum when one of its three validators signs the transfer with ECDSA. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its validators and owner have sent nothing since June 2024.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x0da80978128007ae9d8c69f957b43062f641be99#code) recovers each signature with ecrecover and requires the signer to be a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0xf82fddb81bb48b251d544b0b4b7402566403e39c#code) let the validator set's owner replace a validator.

## Reviewer notes

### Mechanism

The proxy delegates to ForeignBridgeNativeToErc. executeSignatures (line 910) calls Message.hasEnoughValidSignatures (lines 242-275), which reads requiredSignatures from the validator set at 0xd3718f2b (1 at the block), recovers that many signatures with ecrecover (line 270) and requires each recovered address to be a validator (line 271) and distinct; the bridge then mints wPIRL to the recipient (line 1352). The validator set is an EternalStorageProxy over BridgeValidators with 3 validators, all accounts without code at the block. Its owner 0xa1b8fc36, an account without code, can add and remove validators (BridgeValidators lines 356-364, onlyOwner at line 52); the same account owns the bridge and is the upgradeability owner of the bridge proxy. Nonces of the three validators and the owner, and wPIRL's supply (147,740 tokens), are the same at block 20,000,000 and at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: hasEnoughValidSignatures has none (lines 242-275).
- Ruled out: a fixed gas amount for the recovery: the code uses Solidity's built-in ecrecover (line 270), with no gas constant in source.
- Ruled out: the owner moving to real code: owner functions compare msg.sender (BridgeValidators line 52), so an owner with code still calls them.
- Ruled out: the implementation 0x0da80978 on its own: its row was settled separately; this card is for the proxy, which is initialized with its own validator set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
