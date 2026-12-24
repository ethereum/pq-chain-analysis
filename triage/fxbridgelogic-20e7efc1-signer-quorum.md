---
id: fxbridgelogic-20e7efc1-signer-quorum
format: 2
title: "Function X bridge pays batches on validators' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Forged validator keys release and mint tokens; an upgrade by the proxy's admin can change the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d"
  name: "FxBridgeLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x20e7efc18f4d03670edc2fd86b840ab2d01e030d#code
  proxy_of: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf57d66aecf766b6dcba59deba5ab14c21ec1cdfd"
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
- id: "recover"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  line: 275
  has: "return _signer == ecrecover(messageDigest, _v, _r, _s);"
  says: "a validator signature counts only if ecrecover returns the stored validator address"
  for:
  - evidence-1
  - what
- id: "skip"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  lines: [290, 291]
  has: "if (_v[i] != 0) {"
  says: "a validator whose signature is left out (v = 0) is skipped; a supplied signature that does not match reverts"
  for:
  - evidence-1
- id: "threshold"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  line: 299
  has: "require(cumulativePower > _powerThreshold, \"Submitted validator set signatures do not have enough power.\");"
  says: "the signing validators' power must exceed the threshold"
  for:
  - evidence-1
  - what
- id: "update"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  lines: [123, 125]
  has: "state_lastValsetCheckpoint = newCheckpoint;"
  says: "updateValset stores a new validator set after the current set's signatures pass the threshold"
  for:
  - evidence-2
  - justification
  - action
- id: "batchsig"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  lines: [181, 200]
  has: "checkValidatorSignatures("
  says: "submitBatch checks the validators' signatures over the batch before paying out"
  for:
  - what
- id: "mintline"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  line: 208
  has: "IERC20MetadataUpgradeable(state_fxOriginatedToken).mint(_destinations[i], _amounts[i]);"
  says: "a batch of the FX token mints it to each destination"
  for:
  - what
- id: "addtoken"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  line: 79
  has: "function addBridgeToken(address _tokenAddr) public onlyOwner returns (bool)"
  says: "the owner can add a bridge token"
  for:
  - justification
  - action
- id: "notokens"
  call: "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d"
  fn: "bridgeTokens(uint256)(address)"
  args: [0]
  reverts: true
  says: "the bridge token list is empty"
  for:
  - notes
- id: "owner-now"
  call: "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d"
  fn: "owner()(address)"
  is: "0xbea332584a468b462100f8bfe5b38b0573ef1e36"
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
- fxbridgelogic-20e7efc1-rotate-signer-before-migrating
---

## What happens

This bridge pays out batches of tokens and mints FX when validators with enough power have signed with ECDSA. A quantum attacker who derives those keys can release or mint tokens to itself and choose the next validators.

## Evidence

- [verifySig](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) accepts a validator only if ECDSA recovers that validator's address.
- [updateValset](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) stores a new validator set once enough of the current set signs it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running FxBridgeLogic. checkValidatorSignatures (lines 284-300) loops over the supplied set; for each signature with v != 0 it calls verifySig, which compares the stored validator with plain ecrecover of the eth-signed hash (line 275) and reverts on a mismatch; the signing power must exceed state_powerThreshold (line 299). The proxy admin can upgrade. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,225 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xe3b188a37cfab3980aeebfa0115eeb7f9773c419
- EIP-1967 admin slot at block 26,700,000: 0xf57d66aecf766b6dcba59deba5ab14c21ec1cdfd
- Sourcify for 0x20e7efc18f4d03670edc2fd86b840ab2d01e030d: verified, name TransparentUpgradeableProxy
- Sourcify for 0xe3b188a37cfab3980aeebfa0115eeb7f9773c419: verified, name FxBridgeLogic
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
