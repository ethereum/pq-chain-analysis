---
id: eternalstorageproxy-0ae3db09-signer-key
format: 2
title: "WrappedETC bridge mints on one validator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints WrappedETC with nothing behind it; an owner account can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0ae3db09578ff0c927b29d303514fb428204ae50#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x131c608ee32e18430edb439296d1d40819b509e9"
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
- id: "impl"
  call: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  fn: "implementation()(address)"
  is: "0x99c7a77349fe382d7b2a0db7da73b8000f033edf"
  says: "the proxy runs ForeignBridgeNativeToErc"
  for:
  - evidence-1
- id: "exec"
  source: "0x99c7a77349fe382d7b2a0db7da73b8000f033edf"
  file: "ForeignBridgeNativeToErc.sol"
  lines: [537, 538]
  has: "Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract());"
  says: "executeSignatures checks the validators' signatures first"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  source: "0x99c7a77349fe382d7b2a0db7da73b8000f033edf"
  file: "ForeignBridgeNativeToErc.sol"
  line: 514
  has: "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "isval"
  source: "0x99c7a77349fe382d7b2a0db7da73b8000f033edf"
  file: "ForeignBridgeNativeToErc.sol"
  line: 515
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for:
  - evidence-1
  - what
- id: "vimpl"
  call: "0x62b11704fc42309182db471499f8ff6f837196cb"
  fn: "implementation()(address)"
  is: "0xe1f983c9b5997e101336631e6d2fc2023673e6f8"
  says: "the validator contract runs RewardableValidators"
  for:
  - evidence-2
- id: "vowner"
  call: "0x62b11704fc42309182db471499f8ff6f837196cb"
  fn: "owner()(address)"
  is: "0x131c608ee32e18430edb439296d1d40819b509e9"
  says: "the owner of the validator set is the validator itself"
  for:
  - evidence-2
- id: "add"
  source: "0xe1f983c9b5997e101336631e6d2fc2023673e6f8"
  file: "RewardableValidators.sol"
  line: 288
  has: "function addValidator(address _validator, address _reward) external onlyOwner {"
  says: "the owner adds a validator"
  for:
  - evidence-2
- id: "remove"
  source: "0xe1f983c9b5997e101336631e6d2fc2023673e6f8"
  file: "RewardableValidators.sol"
  line: 295
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the owner removes a validator"
  for:
  - evidence-2
- id: "mint"
  source: "0x99c7a77349fe382d7b2a0db7da73b8000f033edf"
  file: "ForeignBridgeNativeToErc.sol"
  line: 848
  has: "return erc677token().mint(_recipient, valueToMint);"
  says: "a signed message mints the bridged token to the recipient"
  for:
  - what
- id: "req"
  call: "0x62b11704fc42309182db471499f8ff6f837196cb"
  fn: "requiredSignatures()(uint256)"
  is: 1
  says: "one signature is required"
  for:
  - what
- id: "upgrade"
  source: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  file: "EternalStorageProxy.sol"
  line: 268
  has: "function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {"
  says: "the proxy owner can replace the implementation"
  for:
  - justification
  - action
  - upgradeable
- id: "powner"
  call: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  fn: "proxyOwner()(address)"
  is: "0x131c608ee32e18430edb439296d1d40819b509e9"
  says: "the proxy owner is the validator's account"
  for:
  - justification
  - action
  - upgradeable
- id: "owner-now"
  call: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  fn: "owner()(address)"
  is: "0x131c608ee32e18430edb439296d1d40819b509e9"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "valc"
  call: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  fn: "validatorContract()(address)"
  is: "0x62b11704fc42309182db471499f8ff6f837196cb"
  says: "the validator contract the bridge trusts"
  for:
  - notes
  - justification
- id: "vlist"
  call: "0x62b11704fc42309182db471499f8ff6f837196cb"
  fn: "validatorCount()(uint256)"
  is: "1"
  says: "the validator set holds one validator"
  for:
  - notes
  - justification
- id: "isv"
  call: "0x62b11704fc42309182db471499f8ff6f837196cb"
  fn: "isValidator(address)(bool)"
  args: ["0x131c608ee32e18430edb439296d1d40819b509e9"]
  is: true
  says: "0x131c... is the validator"
  for:
  - notes
  - justification
- id: "ownercode"
  code: "0x131c608ee32e18430edb439296d1d40819b509e9"
  is: "empty"
  says: "the validator and owner account has no code at the block"
  for:
  - notes
  - justification
- id: "ownernonce"
  nonce: "0x131c608ee32e18430edb439296d1d40819b509e9"
  min: 72
  says: "the validator and owner key has sent transactions"
  for:
  - notes
  - justification
- id: "tokenowner"
  call: "0x97a5c014d83a4dd07f27b00c3f0c1351e7845af9"
  fn: "owner()(address)"
  is: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  says: "the bridge owns the token, which lets it mint"
  for:
  - notes
  - justification
- id: "supply"
  call: "0x97a5c014d83a4dd07f27b00c3f0c1351e7845af9"
  fn: "totalSupply()(uint256)"
  is: "0"
  says: "no WrappedETC is in circulation"
  for:
  - notes
  - justification
- id: "daily-limit"
  call: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  fn: "executionDailyLimit()(uint256)"
  is: "2000000000000000000001"
  says: "the daily execution limit is above zero"
  for:
  - notes
- id: "per-tx-limit"
  call: "0x0ae3db09578ff0c927b29d303514fb428204ae50"
  fn: "executionMaxPerTx()(uint256)"
  is: "2000000000000000000000"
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
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures needs the one codeless validator through ecrecover; limits above zero; the bridge owns WrappedETC; the same key owns the proxy"
  claims: "c305a2d17d23beabe37a8b3b1af99e0eac074e89e0c2a532dbb4563dfa265442"
related:
- eternalstorageproxy-0ae3db09-rotate-signer-before-migrating
---

## What happens

This bridge mints WrappedETC on Ethereum when its only validator has signed a transfer from the other chain with ECDSA. A quantum attacker who derives that key can mint WrappedETC with nothing behind it.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x99c7a77349fe382d7b2a0db7da73b8000f033edf#code) recovers each signature with ecrecover and requires a listed validator.
- [addValidator](https://etherscan.io/address/0xe1f983c9b5997e101336631e6d2fc2023673e6f8#code) and removeValidator let the owner of the validator set replace the key.

## Reviewer notes

### Mechanism

executeSignatures (lines 537-538) calls Message.hasEnoughValidSignatures, which recovers requiredSignatures signatures with ecrecover (line 514) and requires each recovered address to be a validator of the stored validator contract 0x62b1... (line 515). On success onExecuteMessage mints WETC to the recipient (line 848); the bridge is the token's owner. The validator contract address in the bridge is set only in _initialize (line 824); changing it needs an upgrade by the proxy owner, also 0x131c. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. The path is live at the block: executeSignatures has no pause, the execution limits are above zero, one validator without code signs alone, and the bridge owns the token. That same key owns the validator set and the proxy.

### Checks

- eth_getCode at block 26,700,000: 1,161 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x131c608ee32e18430edb439296d1d40819b509e9
- Sourcify for 0x0ae3db09578ff0c927b29d303514fb428204ae50: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the validator set, the execution limits, the token and the owner read at the block; MEDIUM kept (exposure rubric, step 3: a contract upgrade).