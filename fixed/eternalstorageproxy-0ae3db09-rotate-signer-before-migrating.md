---
id: eternalstorageproxy-0ae3db09-rotate-signer-before-migrating
format: 2
title: WETC bridge stops minting if its one validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator moves its account to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x99c7a77349fe382d7b2a0db7da73b8000f033edf#code
  proxy_of: '0x99c7a77349fe382d7b2a0db7da73b8000f033edf'
  copies: 3
  family: 12c58b7fe9395438ec4aa09ee535bc15
  upgradeable: 'yes'
  admin: '0x131c608ee32e18430edb439296d1d40819b509e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator with addValidator, then remove the old key, before moving the validator account to real
  code.
evidence_level: source
checks:
- id: impl
  call: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  fn: implementation()(address)
  is: '0x99c7a77349fe382d7b2a0db7da73b8000f033edf'
  says: the proxy runs ForeignBridgeNativeToErc
  for:
  - evidence-1
  - proxy_of
- id: exec
  source: '0x99c7a77349fe382d7b2a0db7da73b8000f033edf'
  file: ForeignBridgeNativeToErc.sol
  lines:
  - 537
  - 538
  has: Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract());
  says: executeSignatures checks the validators' signatures first
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x99c7a77349fe382d7b2a0db7da73b8000f033edf'
  file: ForeignBridgeNativeToErc.sol
  line: 514
  has: address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0x99c7a77349fe382d7b2a0db7da73b8000f033edf'
  file: ForeignBridgeNativeToErc.sol
  line: 515
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a listed validator
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x99c7a77349fe382d7b2a0db7da73b8000f033edf'
  file: ForeignBridgeNativeToErc.sol
  line: 848
  has: return erc677token().mint(_recipient, valueToMint);
  says: a signed message mints the bridged token to the recipient
  for:
  - what
- id: valc
  call: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  fn: validatorContract()(address)
  is: '0x62b11704fc42309182db471499f8ff6f837196cb'
  says: the validator contract the bridge trusts
  for:
  - what
- id: req
  call: '0x62b11704fc42309182db471499f8ff6f837196cb'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is required
  for:
  - what
- id: vlist
  call: '0x62b11704fc42309182db471499f8ff6f837196cb'
  fn: validatorCount()(uint256)
  is: 1
  says: the validator set holds one validator
  for:
  - action
  - what
- id: isv
  call: '0x62b11704fc42309182db471499f8ff6f837196cb'
  fn: isValidator(address)(bool)
  args:
  - '0x131c608ee32e18430edb439296d1d40819b509e9'
  is: true
  says: 0x131c... is the validator
  for:
  - what
- id: vimpl
  call: '0x62b11704fc42309182db471499f8ff6f837196cb'
  fn: implementation()(address)
  is: '0xe1f983c9b5997e101336631e6d2fc2023673e6f8'
  says: the validator contract runs RewardableValidators
  for:
  - evidence-2
- id: vowner
  call: '0x62b11704fc42309182db471499f8ff6f837196cb'
  fn: owner()(address)
  is: '0x131c608ee32e18430edb439296d1d40819b509e9'
  says: the owner of the validator set is the validator itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x131c608ee32e18430edb439296d1d40819b509e9'
  is: empty
  says: the validator and owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x131c608ee32e18430edb439296d1d40819b509e9'
  min: 72
  says: the validator and owner key has sent transactions
  for:
  - notes
- id: add
  source: '0xe1f983c9b5997e101336631e6d2fc2023673e6f8'
  file: RewardableValidators.sol
  line: 288
  has: function addValidator(address _validator, address _reward) external onlyOwner {
  says: the owner adds a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xe1f983c9b5997e101336631e6d2fc2023673e6f8'
  file: RewardableValidators.sol
  line: 295
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner removes a validator
  for:
  - action
  - evidence-2
- id: mincount
  source: '0xe1f983c9b5997e101336631e6d2fc2023673e6f8'
  file: RewardableValidators.sol
  line: 169
  has: require(validatorCount() > requiredSignatures());
  says: a validator is removed only while more remain than signatures required
  for:
  - action
- id: onlyowner
  source: '0xe1f983c9b5997e101336631e6d2fc2023673e6f8'
  file: RewardableValidators.sol
  line: 43
  has: require(msg.sender == owner());
  says: the owner acts by a direct call, not by a signature
  for:
  - evidence-2
  - justification
- id: token
  call: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  fn: erc677token()(address)
  is: '0x97a5c014d83a4dd07f27b00c3f0c1351e7845af9'
  says: the token the bridge mints
  for:
  - what
- id: tokenname
  call: '0x97a5c014d83a4dd07f27b00c3f0c1351e7845af9'
  fn: name()(string)
  is: WrappedETC
  says: the token is WrappedETC
  for:
  - what
- id: tokenowner
  call: '0x97a5c014d83a4dd07f27b00c3f0c1351e7845af9'
  fn: owner()(address)
  is: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  says: the bridge owns the token, which lets it mint
  for:
  - what
- id: supply
  call: '0x97a5c014d83a4dd07f27b00c3f0c1351e7845af9'
  fn: totalSupply()(uint256)
  is: 0
  says: no WrappedETC is in circulation
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
- id: nogas
  bytecode: '0x99c7a77349fe382d7b2a0db7da73b8000f033edf'
  has: 610bb8
  absent: true
  says: no PUSH2 3000 constant in the implementation's code
  for:
  - notes
- id: fallback
  source: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  file: EternalStorageProxy.sol
  line: 81
  has: let result := delegatecall(gas, _impl, ptr, calldatasize, 0, 0)
  says: the proxy delegates every call to its implementation
  for:
  - proxy_of
- id: upgrade
  source: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  file: EternalStorageProxy.sol
  line: 268
  has: function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
- id: powner
  call: '0x0ae3db09578ff0c927b29d303514fb428204ae50'
  fn: proxyOwner()(address)
  is: '0x131c608ee32e18430edb439296d1d40819b509e9'
  says: the proxy owner is the validator's account
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0ae3db09, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EternalStorageProxy running a ForeignBridgeNativeToErc (WrappedETC) bridge: executeSignatures
    mints only when the single listed validator signs with ECDSA (ecrecover, no ERC-1271); that validator, an account
    with no code, also owns the validator set and the proxy and can add a new key and remove the old one. Re-rated
    LOW to INFORMATIONAL, PQ-17. No WrappedETC exists at the block. The author stated proxy_of and upgradeable with
    checks. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures recovers by ecrecover and requires isValidator (lines 514-515); one validator 0x131c owns the set and can addValidator by direct call (line 288, 43)"
  claims: "86fb144f125bddf7167ea1bde6f63531af64541085085854d596e805b4b95edd"
related: []
---

## What happens

This bridge mints WrappedETC when its only validator signs the transfer with ECDSA. If that validator's account takes real code, minting stops until the owner, the same address, adds a new key; an EIP-7702 delegation keeps working. No WrappedETC exists at the block.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x99c7a77349fe382d7b2a0db7da73b8000f033edf#code) recovers each signature with ecrecover and requires a listed validator.
- [addValidator](https://etherscan.io/address/0xe1f983c9b5997e101336631e6d2fc2023673e6f8#code) and removeValidator let the owner of the validator set replace the key.

## Reviewer notes

### Mechanism

The proxy delegates to ForeignBridgeNativeToErc (implementation 0x99c7...). executeSignatures (lines 537-538) calls Message.hasEnoughValidSignatures, which recovers requiredSignatures signatures with ecrecover (line 514) and requires each recovered address to be a validator of the stored validator contract 0x62b1... (line 515). On success onExecuteMessage mints WETC to the recipient (line 848); the bridge is the token's owner. The validator contract (a proxy to RewardableValidators) lists one validator, 0x131c..., with requiredSignatures 1; its owner is the same address, an account without code at the block. addValidator and removeValidator (lines 288, 295) are onlyOwner by msg.sender (line 43), so the owner can add a new key by a direct call even after moving to real code; removeValidator needs more validators than required signatures (line 169), so a new key is added before the old one is removed. The validator contract address in the bridge is set only in _initialize (line 824); changing it needs an upgrade by the proxy owner, also 0x131c....

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures only uses ecrecover and isValidator (lines 514-515).
- Ruled out: a fixed gas amount for the recovery: the implementation's code has no PUSH2 3000 constant.
- Ruled out: a direct mint without a signature: onExecuteMessage is internal and reached only from executeSignatures; the proxy owner could upgrade the code, which is not a signed path.
- Ruled out: the address being unused implementation code: it is an initialized proxy with its own validator contract and token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
