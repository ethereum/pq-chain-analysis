---
id: eternalstorageproxy-275d5d1a-signer-key
format: 2
title: "Wrapped ETHO bridge mints on one validator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints Wrapped ETHO with nothing behind it; an owner account can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each transfer."
evidence_level: source
checks:
- id: "exec"
  source: "0x29611ae9fff401857552232f44024b8b9f24c1ae"
  file: "ForeignBridgeNativeToErc.sol"
  lines: [862, 863]
  has: "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"
  says: "executeSignatures first checks the validators' signatures"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x29611ae9fff401857552232f44024b8b9f24c1ae"
  file: "ForeignBridgeNativeToErc.sol"
  line: 269
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "isval"
  source: "0x29611ae9fff401857552232f44024b8b9f24c1ae"
  file: "ForeignBridgeNativeToErc.sol"
  line: 270
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a validator of the validator contract"
  for:
  - evidence-1
  - what
- id: "valc"
  call: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  fn: "validatorContract()(address)"
  is: "0xd18ce6804c407d3239ca3a80c193157d220297e0"
  says: "the validator contract the bridge asks"
  for:
  - evidence-2
- id: "list"
  call: "0xd18ce6804c407d3239ca3a80c193157d220297e0"
  fn: "validatorList()(address[])"
  is: ["0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45"]
  says: "the validator set holds one account"
  for:
  - evidence-2
- id: "vowner"
  call: "0xd18ce6804c407d3239ca3a80c193157d220297e0"
  fn: "owner()(address)"
  is: "0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45"
  says: "the validator contract's owner is the same account as its one validator"
  for:
  - evidence-2
- id: "add"
  source: "0x7522ff9c0036281c8cf468d426caa3ccb2e16444"
  file: "RewardableValidators.sol"
  line: 359
  has: "function addRewardableValidator(address _validator, address _reward) external onlyOwner"
  says: "the owner adds a validator"
  for:
  - evidence-2
- id: "mint"
  source: "0x29611ae9fff401857552232f44024b8b9f24c1ae"
  file: "ForeignBridgeNativeToErc.sol"
  line: 1305
  has: "return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);"
  says: "a relayed message mints the bridged token to its recipient"
  for:
  - what
- id: "uowner"
  call: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  fn: "upgradeabilityOwner()(address)"
  is: "0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45"
  says: "the upgradeability owner of the bridge proxy"
  for:
  - justification
  - action
  - upgradeable
- id: "upgrade"
  source: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  file: "EternalStorageProxy.sol"
  line: 299
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner"
  says: "the upgradeability owner can switch the implementation"
  for:
  - justification
  - action
  - upgradeable
- id: "owner-now"
  call: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  fn: "owner()(address)"
  is: "0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "req"
  call: "0xd18ce6804c407d3239ca3a80c193157d220297e0"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one signature is required"
  for:
  - notes
  - justification
- id: "ownereoa"
  code: "0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45"
  is: "empty"
  says: "the validator and owner account has no code at the block"
  for:
  - notes
  - justification
- id: "supply"
  call: "0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f"
  fn: "totalSupply()(uint256)"
  is: "0"
  says: "no Wrapped ETHO is outstanding at the block"
  for:
  - notes
  - justification
- id: "daily"
  call: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  fn: "executionDailyLimit()(uint256)"
  is: "30000000000000000000000000"
  says: "the daily execution limit is above zero"
  for:
  - notes
  - justification
- id: "pertx"
  call: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  fn: "executionMaxPerTx()(uint256)"
  is: "1500000000000000000000000"
  says: "the per-transaction execution limit is above zero"
  for:
  - notes
  - justification
- id: "inited"
  call: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  fn: "isInitialized()(bool)"
  is: true
  says: "the bridge is initialized"
  for:
  - notes
  - justification
- id: "minting-open"
  call: "0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f"
  fn: "mintingFinished()(bool)"
  is: false
  says: "the Wrapped ETHO token still allows minting"
  for:
  - notes
  - justification
- id: "token-owner"
  call: "0x4b4fd1bec2facceb445ec7bf31b52b792d41f01f"
  fn: "owner()(address)"
  is: "0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62"
  says: "the bridge owns the token, so it can mint"
  for:
  - notes
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures needs the one codeless validator; initialized, limits above zero, token still mints for the bridge"
  claims: "2ba4c081f15fc0b1f5adf4e9281f29050b56df33be08bfdc0a7ae8ac7ac1c0df"
related:
- eternalstorageproxy-275d5d1a-rotate-signer-before-migrating
---

## What happens

This bridge mints Wrapped ETHO on Ethereum when its only validator has signed a transfer from the other chain with ECDSA. A quantum attacker who derives that key can mint Wrapped ETHO with nothing behind it.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x29611ae9fff401857552232f44024b8b9f24c1ae#code) recovers each signature with ecrecover and requires the validator contract to accept it.
- The [validator contract](https://etherscan.io/address/0xd18ce6804c407d3239ca3a80c193157d220297e0#readProxyContract) lists one validator, which is also its owner and can add or remove validators.

## Reviewer notes

### Mechanism

executeSignatures (line 862) calls Message.hasEnoughValidSignatures (lines 241-274): it reads requiredSignatures from the validator contract 0xd18ce680, recovers each signature with ecrecover (line 269) and requires isValidator(recovered) (line 270). On success it marks the message relayed and onExecuteMessage mints the token 0x4b4fd1be (line 1305), whose owner and bridgeContract are this address. The owner adds a validator with addRewardableValidator (line 359) and removes one with removeValidator (line 366, which needs more validators than required signatures, so add first). These are direct calls, so the owner can still rotate after migrating, but relaying stops until then. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. The path is live at the block: the bridge is initialized, its execution limits are above zero, one validator without code signs alone, and the token still mints for the bridge.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xe7a7a22bae7d5d031822b66b9876cb9a2c198a45
- Sourcify for 0x275d5d1a8f887b63e7c6f6a5ca5f0b0af4826a62: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the validator, the execution limits and the token read at the block; MEDIUM kept (exposure rubric, step 3: a contract upgrade).