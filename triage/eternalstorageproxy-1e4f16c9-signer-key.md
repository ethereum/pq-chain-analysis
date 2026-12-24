---
id: eternalstorageproxy-1e4f16c9-signer-key
format: 2
title: "VLX bridge mints on one validator's ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key mints VLX with nothing behind it; an owner account can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1e4f16c92026b96d5bb42045993657d8b39253e9"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e4f16c92026b96d5bb42045993657d8b39253e9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2c1686fbba3041c0c91b037a0c2445a57c559ec0"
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
  storage: "0x1e4f16c92026b96d5bb42045993657d8b39253e9"
  slot: 8
  is: "0x00000000000000000000000006f6512a2f08df9f566b0843ee27326a688883b7"
  says: "the proxy's implementation slot holds 0x06f6512a"
  for:
  - evidence-1
- id: "exec"
  source: "0x06f6512a2f08df9f566b0843ee27326a688883b7"
  file: "ForeignBridgeNativeToErc.sol"
  lines: [946, 947]
  has: "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"
  says: "executeSignatures first checks the validators' signatures on the message"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  source: "0x06f6512a2f08df9f566b0843ee27326a688883b7"
  file: "ForeignBridgeNativeToErc.sol"
  line: 258
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "isval"
  source: "0x06f6512a2f08df9f566b0843ee27326a688883b7"
  file: "ForeignBridgeNativeToErc.sol"
  line: 259
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x540e698b5fa712a06ea64eb377692a7df7815653"
  file: "BridgeValidators.sol"
  lines: [355, 363]
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the validator contract's owner can add and remove validators"
  for:
  - evidence-2
- id: "vowner"
  call: "0xa6a7cae8fe19daa4af8f06f5c9b13db432c73e7e"
  fn: "owner()(address)"
  is: "0x2c1686fbba3041c0c91b037a0c2445a57c559ec0"
  says: "the owner that can replace the validator"
  for:
  - evidence-2
- id: "mint"
  source: "0x06f6512a2f08df9f566b0843ee27326a688883b7"
  file: "ForeignBridgeNativeToErc.sol"
  line: 1477
  has: "return IBurnableMintableERC677Token(erc677token()).mint(_recipient, valueToMint);"
  says: "an accepted message mints the bridged token to the recipient named in it"
  for:
  - what
- id: "vcount"
  call: "0xa6a7cae8fe19daa4af8f06f5c9b13db432c73e7e"
  fn: "validatorCount()(uint256)"
  is: "1"
  says: "one validator is listed"
  for:
  - what
- id: "upgowner"
  call: "0x1e4f16c92026b96d5bb42045993657d8b39253e9"
  fn: "upgradeabilityOwner()(address)"
  is: "0x69f6f089b054cfce42f88f4982fb20348a2150f4"
  says: "the upgradeability owner at the block"
  for:
  - justification
  - action
  - upgradeable
- id: "upg"
  source: "0x1e4f16c92026b96d5bb42045993657d8b39253e9"
  file: "EternalStorageProxy.sol"
  line: 300
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "the upgradeability owner can replace the implementation"
  for:
  - justification
  - action
  - upgradeable
- id: "owner-now"
  call: "0x1e4f16c92026b96d5bb42045993657d8b39253e9"
  fn: "owner()(address)"
  is: "0x2c1686fbba3041c0c91b037a0c2445a57c559ec0"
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
- eternalstorageproxy-1e4f16c9-rotate-signer-before-migrating
---

## What happens

This bridge mints VLX on Ethereum when its only validator has signed a transfer from the other chain with ECDSA. A quantum attacker who derives that key can mint VLX with nothing behind it.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x06f6512a2f08df9f566b0843ee27326a688883b7#code), the code this bridge runs, recovers each signature with ecrecover, requires a listed validator, then mints VLX.
- [addValidator and removeValidator](https://etherscan.io/address/0x540e698b5fa712a06ea64eb377692a7df7815653#code) let the validator contract's owner replace the validator.

## Reviewer notes

### Mechanism

executeSignatures (line 946) calls Message.hasEnoughValidSignatures (lines 230-263): it reads requiredSignatures (1) from the validator contract 0xa6a7cae8, recovers each signature with ecrecover (line 258), requires isValidator (line 259) and no repeat. It then mints the bridged VLX token 0x8c543aed to the recipient (line 1477); the token's bridgeContract and owner are this proxy. The bridge is in use: 39,421 VLX were executed on day 20,765, ten days before the block's day. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x2c1686fbba3041c0c91b037a0c2445a57c559ec0
- Sourcify for 0x1e4f16c92026b96d5bb42045993657d8b39253e9: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
