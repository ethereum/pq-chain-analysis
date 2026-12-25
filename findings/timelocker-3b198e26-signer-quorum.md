---
id: timelocker-3b198e26-signer-quorum
format: 2
title: "TIME bridge unlocks tokens on two validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys unlock the TIME held; the owner, a 2-of-3 multisig, can replace validators only."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  name: "TimeLocker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b198e26e473b8fab2085b37978e36c9de5d7f68#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaded97ecb7457a7d01cab18ce28771f038860b55"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  file: "contracts/Validators.sol"
  lines: [45, 46]
  has: "address extractedAddress = _messageHash.toEthSignedMessageHash().recover(_signatures[i]);"
  says: "each signature is recovered with ECDSA and looked up in the validator list"
  for:
  - evidence-1
  - what
- id: "all"
  source: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  file: "contracts/Validators.sol"
  line: 42
  has: "require(_signatures.length == bridgeValidators.length"
  says: "there must be one signature per listed validator, each from a distinct validator"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  file: "contracts/Validators.sol"
  line: 12
  has: "function addBridgeValidator(address _validator) external onlyOwner {"
  says: "the owner can add a validator"
  for:
  - evidence-2
  - justification
  - action
- id: "remove"
  source: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  file: "contracts/Validators.sol"
  line: 18
  has: "function removeBridgeValidator(address _validator) external onlyOwner {"
  says: "the owner can remove a validator"
  for:
  - evidence-2
- id: "onlyowner"
  source: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  file: "contracts/access/Ownable.sol"
  line: 51
  has: "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"
  says: "onlyOwner admits the stored owner"
  for:
  - evidence-2
- id: "owner"
  call: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  fn: "owner()(address)"
  is: "0xaded97ecb7457a7d01cab18ce28771f038860b55"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "unlock"
  source: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  file: "contracts/ETHTimeLocker.sol"
  lines: [49, 54]
  has: "require(checkSignatures(messageHash, _signatures), \"Incorrect signature(s)\");"
  says: "unlock pays TIME to the caller only after checkSignatures accepts"
  for:
  - what
- id: "lock"
  source: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  file: "contracts/ETHTimeLocker.sol"
  line: 44
  has: "erc20Time.safeTransferFrom(_msgSender(), address(this), _amount);"
  says: "lock pulls the user's TIME into the contract"
  for:
  - what
- id: "threshold"
  call: "0xaded97ecb7457a7d01cab18ce28771f038860b55"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner Safe needs two signatures"
  for:
  - justification
  - action
- id: "held"
  call: "0x485d17a6f1b8780392d53d64751824253011a260"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3b198e26e473b8fab2085b37978e36c9de5d7f68"]
  is: 2808773151
  says: "the bridge holds 28.09 TIME (8 decimals), which users locked"
  for:
  - what
  - whose
- id: "v0"
  call: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  fn: "bridgeValidators(uint256)(address)"
  args: [0]
  is: "0x390c0a8060789b11e5f4f4800fabb4e91b68a071"
  says: "the first validator"
  for:
  - notes
- id: "v1"
  call: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  fn: "bridgeValidators(uint256)(address)"
  args: [1]
  is: "0xfec2c7058d023d1d2ba46f2085bcbaf784783b48"
  says: "the second validator"
  for:
  - notes
- id: "v2"
  call: "0x3b198e26e473b8fab2085b37978e36c9de5d7f68"
  fn: "bridgeValidators(uint256)(address)"
  args: [2]
  reverts: true
  says: "there is no third validator, so both keys must sign"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock pays TIME on signatures of both listed validators with no pause; the contract cannot be upgraded and the Safe owner only edits validators, so the fix is a new deployment: MEDIUM fits."
  claims: "972ce4f56aa273e21f0afae4a1fd24ecb156345dbc8aa46e2d512722f3499923"
related:
- timelocker-3b198e26-rotate-signer-before-migrating
---

## What happens

This bridge holds TIME that users locked, and pays it back when both of its validators have signed the unlock with ECDSA. A quantum attacker who derives both keys can take the TIME it holds.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x3b198e26e473b8fab2085b37978e36c9de5d7f68#code) recovers each signature with ECDSA and needs one from every listed validator.
- The [owner](https://etherscan.io/address/0xaded97ecb7457a7d01cab18ce28771f038860b55), a 2-of-3 multisig, can add and remove validators.

## Reviewer notes

### Mechanism

unlock (ETHTimeLocker.sol, lines 49-56) requires that the burn id is unused, hashes the caller, source chain, chain id, burn id and amount, and calls checkSignatures (Validators.sol, lines 40-54). checkSignatures requires as many signatures as listed validators, recovers each with ECDSA over the eth-signed hash and requires each recovered address to be a distinct listed validator. On success unlock marks the burn id and transfers TIME to the caller. addBridgeValidator and removeBridgeValidator (onlyOwner) edit the list. No pause flag or deadline guards the path. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 13,574 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xaded97ecb7457a7d01cab18ce28771f038860b55
- Sourcify for 0x3b198e26e473b8fab2085b37978e36c9de5d7f68: verified, name TimeLocker
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: two validators, both keys without code that have sent no transaction; the bridge holds 28.09 TIME, unpriced, so value.usd stays 0. Its TIME moved 7,419 times from block 12,611,698, the last at 25,713,856, so it is in use.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the validator and holding checks.
