---
id: eternalstorageproxy-33d136c1-signer-quorum
format: 2
title: "Message bridge runs calls on two validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged validator keys run a fake message; a Safe can upgrade the proxy or replace validators."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x33d136c1501709ee020d7a8ca56d44dacb15e227"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x33d136c1501709ee020d7a8ca56d44dacb15e227#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xde4808f959d642754dac6c18ef2f082940080373"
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
  source: "0x8a336a0acf05700185004c7f42101fc18c365d57"
  file: "ForeignAMB.sol"
  lines: [1383, 1384]
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "executeSignatures checks the validators' signatures before running a message"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  source: "0x8a336a0acf05700185004c7f42101fc18c365d57"
  file: "ForeignAMB.sol"
  line: 153
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "is-validator"
  source: "0x8a336a0acf05700185004c7f42101fc18c365d57"
  file: "ForeignAMB.sol"
  line: 154
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be in the validator set"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x2db45ac597614be5adb75c26e0f427448856278a"
  file: "BridgeValidators.sol"
  lines: [356, 364]
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the owner adds and removes validators"
  for:
  - evidence-2
- id: "only-owner"
  source: "0x2db45ac597614be5adb75c26e0f427448856278a"
  file: "BridgeValidators.sol"
  line: 52
  has: "require(msg.sender == owner());"
  says: "onlyOwner admits only the owner"
  for:
  - evidence-2
- id: "val-owner"
  call: "0xefeedba3047ed72eb3ccbe4d097bb319ffedd78a"
  fn: "owner()(address)"
  is: "0xdE4808f959D642754dac6C18ef2F082940080373"
  says: "the validator contract's owner is the Safe 0xde48...0373"
  for:
  - evidence-2
- id: "threshold"
  call: "0xde4808f959d642754dac6c18ef2f082940080373"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "the owner Safe needs two signatures"
  for:
  - evidence-2
- id: "req-2"
  call: "0xefeedba3047ed72eb3ccbe4d097bb319ffedd78a"
  fn: "requiredSignatures()(uint256)"
  is: "2"
  says: "two validator signatures are required at the block"
  for:
  - what
- id: "upg-owner"
  call: "0x33d136c1501709ee020d7a8ca56d44dacb15e227"
  fn: "upgradeabilityOwner()(address)"
  is: "0xdE4808f959D642754dac6C18ef2F082940080373"
  says: "the upgradeability owner is the Safe 0xde48...0373"
  for:
  - justification
  - action
  - upgradeable
- id: "upgrade-to"
  source: "0x33d136c1501709ee020d7a8ca56d44dacb15e227"
  file: "EternalStorageProxy.sol"
  lines: [300, 301]
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner"
  says: "the upgradeability owner can replace the implementation"
  for:
  - justification
  - action
  - upgradeable
- id: "owner-now"
  call: "0x33d136c1501709ee020d7a8ca56d44dacb15e227"
  fn: "owner()(address)"
  is: "0xde4808f959d642754dac6c18ef2f082940080373"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
- id: "impl"
  call: "0x33d136c1501709ee020d7a8ca56d44dacb15e227"
  fn: "implementation()(address)"
  is: "0x8a336a0ACf05700185004C7F42101Fc18c365D57"
  says: "the proxy delegates to the ForeignAMB implementation"
  for:
  - notes
  - justification
- id: "val-contract"
  call: "0x33d136c1501709ee020d7a8ca56d44dacb15e227"
  fn: "validatorContract()(address)"
  is: "0xEfeEdba3047ED72eB3ccBe4D097bb319FFeDD78a"
  says: "the bridge's validator contract"
  for:
  - notes
  - justification
- id: "deleg"
  code: "0xdc0046b52e2e38aee2271b6171ebb65ccd337518"
  is: "delegation"
  says: "one validator holds an EIP-7702 delegation, which still recovers"
  for:
  - notes
  - justification
- id: "val-count"
  call: "0xefeedba3047ed72eb3ccbe4d097bb319ffedd78a"
  fn: "validatorCount()(uint256)"
  is: "6"
  says: "six validators are listed"
  for:
  - notes
- id: "inited"
  call: "0x33d136c1501709ee020d7a8ca56d44dacb15e227"
  fn: "isInitialized()(bool)"
  is: true
  says: "the bridge is initialized"
  for:
  - notes
- id: "safe-nonce"
  call: "0xde4808f959d642754dac6c18ef2f082940080373"
  fn: "nonce()(uint256)"
  is: "6"
  says: "the owner Safe has executed six transactions"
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
  note: "tools/verify_card.py, another model, from --prepare: ForeignAMB executeSignatures needs two of six validators through ecrecover; initialized; the owner Safe upgrades and rotates"
  claims: "ba18162743d86711bc22e49d6435642d2d2372d0666d25beeb99007114c3f288"
related:
- eternalstorageproxy-33d136c1-rotate-signer-before-migrating
---

## What happens

This bridge runs a message from another chain when two of its listed validators have signed it with ECDSA. A quantum attacker who derives two keys can fake a message, and tokens held by contracts that obey this bridge can be released.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x8a336a0acf05700185004c7f42101fc18c365d57#code) recovers each signature with ecrecover and requires the validator contract to accept the address.
- [addValidator and removeValidator](https://etherscan.io/address/0x2db45ac597614be5adb75c26e0f427448856278a#code) change the set; only its owner, a [Safe](https://etherscan.io/address/0xde4808f959d642754dac6c18ef2f082940080373) needing two signatures, may call them.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation() is ForeignAMB 0x8a33...5d57 (kept in its own storage slot, not the EIP-1967 slot). addValidator and removeValidator (lines 356-364) are onlyOwner (line 52); its owner is a Safe 1.3.0 0xde48...0373 with threshold 2. removeValidator needs validatorCount > requiredSignatures (6 > 2). The proxy's own upgradeability owner is the same Safe. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the Safe that owns the proxy. The path is live at the block: the bridge is initialized, six validators are listed and two must sign; the owner Safe has executed transactions.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xde4808f959d642754dac6c18ef2f082940080373
- Sourcify for 0x33d136c1501709ee020d7a8ca56d44dacb15e227: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the validator set, the bridge and the owner Safe read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade by the Safe).