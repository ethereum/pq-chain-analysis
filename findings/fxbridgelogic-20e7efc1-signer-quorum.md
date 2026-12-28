---
id: fxbridgelogic-20e7efc1-signer-quorum
format: 2
title: "Function X bridge would pay batches on validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pay out once a token is listed; nothing shows that nobody on the other chain waits for that."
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
- id: "fxtoken"
  call: "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d"
  fn: "state_fxOriginatedToken()(address)"
  is: "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2"
  says: "the only other accepted token is the FX token"
  for:
  - notes
  - justification
  - what
- id: "fxowner"
  call: "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2"
  fn: "owner()(address)"
  is: "0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2"
  says: "the FX token's owner is another address, not this bridge"
  for:
  - notes
  - justification
  - what
- id: "mintfail"
  call: "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2"
  data: "0x40c10f1900000000000000000000000020e7efc18f4d03670edc2fd86b840ab2d01e030d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d"
  reverts: true
  says: "the FX token refuses a mint from this bridge"
  for:
  - notes
  - justification
  - what
- id: "mintowner"
  call: "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2"
  data: "0x40c10f1900000000000000000000000020e7efc18f4d03670edc2fd86b840ab2d01e030d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the same mint succeeds from the token's owner, so the refusal is about the caller"
  for:
  - notes
  - justification
  - what
- id: "ownerlive"
  nonce: "0xbea332584a468b462100f8bfe5b38b0573ef1e36"
  min: 1292
  says: "the owner has sent 1,292 transactions"
  for:
  - notes
  - justification
  - what
- id: "notpaused"
  call: "0x20e7efc18f4d03670edc2fd86b840ab2d01e030d"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for:
  - notes
  - justification
  - what
- id: "asset-status"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  lines: [255, 260]
  has: "return _isContainToken(bridgeTokens, _tokenAddr);"
  says: "a batch pays only FX or a listed bridge token"
  for:
  - justification
  - what
  - notes
- id: "add-token"
  source: "0xe3b188a37cfab3980aeebfa0115eeb7f9773c419"
  file: "contracts/FxBridgeLogic.sol"
  line: 79
  has: "function addBridgeToken(address _tokenAddr) public onlyOwner returns (bool)  {"
  says: "only the owner lists a bridge token"
  for:
  - justification
  - notes
- id: "later-bridge"
  call: "0x3f2ae98f4e1aba32b0777bfc485468d8175eb6a2"
  fn: "state_fxOriginatedToken()(address)"
  is: "0x097c90e1bafe4df4d0efdefd1a128b3246e452c2"
  says: "the token's owner is a later bridge for the same FX token"
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: checkAssetStatus (FxBridgeLogic.sol 255-260) admits only FX or listed tokens; none is listed and FX refuses the bridge's mint, so nothing leaves at the block"
  claims: "0feefc2bcfa3f0d9ef9e79336da883ca4a98743aec6b3d73ed1ae8ddb9db2465"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: no token is listed, but nothing shows nobody on the other chain waits (later-bridge names a successor, not a settlement); the fix is the proxy admin's upgrade."
  claims: "b9b69115a6c24f320067f8a244c273db03b678c1bd68066d84837afa8164aa28"
related:
- fxbridgelogic-20e7efc1-rotate-signer-before-migrating
---

## What happens

This bridge pays out batches of tokens and mints FX when validators with enough power have signed with ECDSA. It lists no token and FX refuses its mints at the block. If the owner lists one, a quantum attacker who derives those keys can release it to itself.

## Evidence

- [verifySig](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) accepts a validator only if ECDSA recovers that validator's address.
- [updateValset](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) stores a new validator set once enough of the current set signs it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running FxBridgeLogic. checkValidatorSignatures (lines 284-300) loops over the supplied set; for each signature with v != 0 it calls verifySig, which compares the stored validator with plain ecrecover of the eth-signed hash (line 275) and reverts on a mismatch; the signing power must exceed state_powerThreshold (line 299). The proxy admin can upgrade. Rated MEDIUM (exposure rubric, step 3) as if it were open (the census on #5908): no token is listed and FX refuses this bridge's mints, but nothing shows that nobody on the other chain waits to come back. The bridge's own events don't settle it: tokens issued there need not come from a deposit here. A later bridge took over FX's mint right in July 2021; whether it still serves those users isn't known. A read of the other chain that shows nobody waiting would make it LOW. The fix is an upgrade by the proxy's admin. The path is closed at the block but can reopen: submitBatch pays only FX, which it mints and the FX token refuses, or a listed bridge token, and none is listed. The owner, a key account with transactions, can list one; the bridge is not paused.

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

- 2026-12-24: confirmed by a second reader; re-rated MEDIUM to LOW (exposure rubric, step 1): no bridge token is listed and FX refuses the bridge's mints, so nothing can be released at the block; impact set to liveness.
- 2026-12-28: LOW to MEDIUM for #5908 (the census ruling on closed paths): nothing shows that nobody waits on the other chain; none was found who does.
