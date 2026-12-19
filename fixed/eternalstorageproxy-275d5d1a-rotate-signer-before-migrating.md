---
id: eternalstorageproxy-275d5d1a-rotate-signer-before-migrating
format: 2
title: Wrapped ETHO bridge stops minting if its one validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator's account takes real code, and its owner can add a new validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x29611ae9fff401857552232f44024b8b9f24c1ae#code
  proxy_of: '0x29611ae9fff401857552232f44024b8b9f24c1ae'
  copies: 4
  family: 822e36e316011e0cc651f3d85200f10f
  upgradeable: 'yes'
  admin: '0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator with addRewardableValidator and remove the old one before moving the validator's account
  to real code.
evidence_level: source
checks:
- id: impl
  call: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  fn: implementation()(address)
  is: '0x29611ae9fff401857552232f44024b8b9f24c1ae'
  says: the proxy delegates to the ForeignBridgeNativeToErc implementation
  for:
  - proxy_of
- id: uowner
  call: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  fn: upgradeabilityOwner()(address)
  is: '0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45'
  says: the upgradeability owner of the bridge proxy
  for:
  - upgradeable
- id: upgrade
  source: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  file: EternalStorageProxy.sol
  line: 299
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner
  says: the upgradeability owner can switch the implementation
  for:
  - upgradeable
- id: exec
  source: '0x29611ae9fff401857552232f44024b8b9f24c1ae'
  file: ForeignBridgeNativeToErc.sol
  lines:
  - 862
  - 863
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures first checks the validators' signatures
  for:
  - evidence-1
  - what
- id: recover
  source: '0x29611ae9fff401857552232f44024b8b9f24c1ae'
  file: ForeignBridgeNativeToErc.sol
  line: 269
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0x29611ae9fff401857552232f44024b8b9f24c1ae'
  file: ForeignBridgeNativeToErc.sol
  line: 270
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a validator of the validator contract
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x29611ae9fff401857552232f44024b8b9f24c1ae'
  file: ForeignBridgeNativeToErc.sol
  line: 1305
  has: return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);
  says: a relayed message mints the bridged token to its recipient
  for:
  - what
- id: valc
  call: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  fn: validatorContract()(address)
  is: '0xd18ce6804c407d3239ca3a80c193157d220297e0'
  says: the validator contract the bridge asks
  for:
  - evidence-2
  - what
- id: list
  call: '0xd18ce6804c407d3239ca3a80c193157d220297e0'
  fn: validatorList()(address[])
  is:
  - '0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45'
  says: the validator set holds one account
  for:
  - action
  - evidence-2
  - what
- id: req
  call: '0xd18ce6804c407d3239ca3a80c193157d220297e0'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is required
  for:
  - what
- id: vowner
  call: '0xd18ce6804c407d3239ca3a80c193157d220297e0'
  fn: owner()(address)
  is: '0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45'
  says: the validator contract's owner is the same account as its one validator
  for:
  - action
  - evidence-2
  - justification
- id: ownereoa
  code: '0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45'
  is: empty
  says: the validator and owner account has no code at the block
  for:
  - justification
- id: add
  source: '0x7522ff9c0036281c8cf468d426caa3ccb2e16444'
  file: RewardableValidators.sol
  line: 359
  has: function addRewardableValidator(address _validator, address _reward) external onlyOwner
  says: the owner adds a validator
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x7522ff9c0036281c8cf468d426caa3ccb2e16444'
  file: RewardableValidators.sol
  line: 366
  has: function removeValidator(address _validator) external onlyOwner
  says: the owner removes a validator
  for:
  - action
  - evidence-2
  - justification
- id: vimpl
  call: '0xd18ce6804c407d3239ca3a80c193157d220297e0'
  fn: implementation()(address)
  is: '0x7522ff9c0036281c8cf468d426caa3ccb2e16444'
  says: the validator proxy runs the RewardableValidators code cited
  for:
  - evidence-2
- id: token
  call: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  fn: erc677token()(address)
  is: '0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f'
  says: the token the bridge mints
  for:
  - what
- id: name
  call: '0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f'
  fn: name()(string)
  is: Wrapped ETHO
  says: the bridged token is Wrapped ETHO
  for:
  - what
- id: supply
  call: '0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f'
  fn: totalSupply()(uint256)
  is: 0
  says: no Wrapped ETHO is outstanding at the block
  for:
  - what
- id: daily
  call: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  fn: executionDailyLimit()(uint256)
  is: '30000000000000000000000000'
  says: the daily execution limit is above zero
  for:
  - what
- id: pertx
  call: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  fn: executionMaxPerTx()(uint256)
  is: '1500000000000000000000000'
  says: the per-transaction execution limit is above zero
  for:
  - what
- id: inited
  call: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  fn: isInitialized()(bool)
  is: true
  says: the bridge is initialized
  for:
  - what
- id: minting-open
  call: '0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f'
  fn: mintingFinished()(bool)
  is: false
  says: the Wrapped ETHO token still allows minting
  for:
  - what
- id: token-owner
  call: '0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f'
  fn: owner()(address)
  is: '0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62'
  says: the bridge owns the token, so it can mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-275d5d1a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped ETHO bridge (EternalStorageProxy running ForeignBridgeNativeToErc 0x29611ae9): messages need
    one signature from the validator set''s single validator (no code), no ERC-1271; that validator also owns the
    validator contract and can swap in a new key. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed. Correction
    by the reader after verify_card rejected it for not stating the path''s state: added checks of the execution
    limits, isInitialized, the token''s mintingFinished and the bridge owning the token, and What happens now says
    the path is live.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one validator, 1 sig required, ecrecover+isValidator (lines 269-270), owner add/remove (359/366); live: initialized, limits >0, minting open, bridge owns token"
  claims: "63ccb07577b871203c6feb53c88865fa91b6a4e84c32c593e8762cc627e43b5f"
related: []
---

## What happens

This bridge mints Wrapped ETHO when its validators sign a transfer from the other chain. It has one validator and needs one signature. If that account takes real code, its signature stops counting and minting stops. None exists yet, but the bridge is set up and may mint: the path is live.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x29611ae9fff401857552232f44024b8b9f24c1ae#code) recovers each signature with ecrecover and requires the validator contract to accept it.
- The [validator contract](https://etherscan.io/address/0xd18ce6804c407d3239ca3a80c193157d220297e0#readProxyContract) lists one validator, which is also its owner and can add or remove validators.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose fallback delegates to ForeignBridgeNativeToErc at 0x29611ae9. executeSignatures (line 862) calls Message.hasEnoughValidSignatures (lines 241-274): it reads requiredSignatures from the validator contract 0xd18ce680, recovers each signature with ecrecover (line 269) and requires isValidator(recovered) (line 270). On success it marks the message relayed and onExecuteMessage mints the token 0x4b4fd1be (line 1305), whose owner and bridgeContract are this address. The validator contract (RewardableValidators behind a proxy) holds one validator, 0xe7a7a22b, which is also its owner, the bridge's owner and the proxies' upgradeability owner; it is an account without code (nonce 51). The owner adds a validator with addRewardableValidator (line 359) and removes one with removeValidator (line 366, which needs more validators than required signatures, so add first). These are direct calls, so the owner can still rotate after migrating, but relaying stops until then.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures has none (lines 241-274).
- Ruled out: a direct mint path: the implementation calls mint only in onExecuteMessage (line 1305), reached from executeSignatures; onlyValidator is defined but unused.
- Ruled out: a gas fixed in code: ecrecover is a Solidity call with all gas forwarded, so no amount is fixed.
- Ruled out: a rechecked signature: a validator's signature is acted on only when submitted, and the message is not checked again later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
