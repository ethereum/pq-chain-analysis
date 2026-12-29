---
id: bridgeeth-4b301fb9-signer-quorum
format: 2
title: BridgeEth pays owner-called unlocks on five stored signers' ECDSA signatures
status: candidate
severity: MEDIUM
justification: Forged signer keys defeat the unlock check; immutable, so the fix is a new bridge the operator moves users to.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8"
  name: "BridgeEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x003d2b17a8b616d0a0fa6fd9e304dd8b083cf159"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new bridge that checks post-quantum signatures and move users to it before unpausing this one.
evidence_level: source
checks:
- id: recover
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1418
  has: (address signer, ) = ECDSAUpgradeable.tryRecover(
  says: signaturesValid recovers a signer with ECDSA
  for:
  - action
  - what
  - evidence-1
  - justification
- id: match
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1420
  has: signatures[i]
  says: the recovered address must be an address on the signer list it keeps
  for:
  - what
  - evidence-1
- id: guard-condition
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 743
  has: 'require(!paused(), "Pausable: paused");'
  says: unlock, the signed entry, reverts unless this guard holds
  for:
  - what
- id: guard-state
  call: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  fn: paused()(bool)
  is: true
  says: At the block paused() is true, so the guard fails
  for:
  - what
  - notes
- id: guard-setter
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  lines:
  - 1256
  - 1257
  has: function unPause() external onlyAdmin {
  says: The owner can unpause it with unPause
  for:
  - action
  - what
  - notes
- id: admin
  call: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  fn: admin()(address)
  is: '0xb63c2e05635dbcb701820a22de28bb698b4c22a0'
  says: The admin, an account without code, can unpause the bridge
  for:
  - notes
- id: unlock-paused
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1365
  has: ) external whenNotPaused returns (bool) {
  says: unlock, the signed entry, runs only when the bridge is not paused
  for:
  - what
- id: setter
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1236
  has: function changeSignerStatus
  says: changeSignerStatus changes who may sign
  for:
  - justification
  - notes
- id: thr
  call: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  fn: minSignsRequired()(uint256)
  is: 5
  says: the signature check needs five signatures
  for:
  - what
  - evidence-1
  - justification
- id: unlock-owner
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1366
  has: require(msg.sender == owner, "Not the owner");
  says: only the owner state variable can call unlock
  for:
  - what
- id: lock
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1340
  has: ERC20Interface.safeTransferFrom(msg.sender, address(this), amount);
  says: lock pulls the depositor's own tokens into the bridge
  for:
  - whose
  - what
- id: unlock-mint
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1376
  has: ERC20Interface.mint(address(this), amount - totalLocked);
  says: unlock mints tokens beyond what is locked
  for:
  - what
  - evidence-2
- id: held-lblock
  call: '0x2b867efd2de4ad2b583ca0cb3df9c4040ef4d329'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  is: 106864860960000000
  says: The bridge holds 106,864,860.96 LBLOCK (9 decimals) at the block
  for:
  - what
  - notes
- id: claim-exit
  source: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  file: BridgeEth.sol
  line: 1399
  has: ERC20Interface.safeTransfer(msg.sender,amount);
  says: The only token transfer out of the bridge pays a user's claimable credit; no admin withdraw or rescue function is in the source
  for:
  - justification
  - notes
- id: totallocked
  call: '0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8'
  fn: totalLocked()(uint256)
  is: 0
  says: no deposits are outstanding at the block
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26350-4ead-768b-b064-36c83e0a898a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and node agree: unlock needs five stored-signer ecrecover signatures, the bridge is paused and holds nothing, the code is immutable, so the fix is a new deployment."
  claims: "b4408fb078c51deac790102ef2b706bf5a77b8834a84b8cd34b93ec86175e8ce"
related: []
---

## What happens

The bridge is paused and holds 106,864,860.96 LBLOCK, its own token, but no ETH. Unlock, callable only by the owner, credits a user against five ECDSA signatures from the stored signer list and mints tokens beyond what is locked. Forging the five listed keys defeats the signature check.

## Evidence

- [signaturesValid](https://etherscan.io/address/0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8#code) recovers each signature with ECDSA and needs five addresses on the stored signer list.
- [unlock](https://etherscan.io/address/0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8#code) is owner-only, credits the named user and mints beyond what is locked.
- [lock](https://etherscan.io/address/0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8#code) pulls the depositor's own tokens in, so the unlockable value is users' deposits.

## Reviewer notes

### Mechanism

unlock (BridgeEth.sol 1360-1382) requires msg.sender == owner (1366) and signaturesValid (1406-1426): every signature recovered with ECDSAUpgradeable.tryRecover (1418) must be an address with signerKey true (1422), until minSignsRequired, five, are counted. It credits userClaimable[user] and, beyond totalLocked, mints tokens to the bridge (1376); claimTokens (1387-1401) pays the credit from the balance. lock (1320-1345) pulls depositors' tokens in. The bridge is paused at block 26,600,000 (paused() true) and holds 106,864,860.96 LBLOCK (its token) and no ETH. Exits: the only outgoing transfer is claimTokens (1399), paying userClaimable credited by unlock; lock sends tax to admin (1334), fees only. No withdraw, rescue or selfdestruct in the source. Fix: a new deployment. unPause (1256), changeSignerStatus (1236) and changeOwner (1226) are onlyAdmin (admin 0xb63c2e05, without code). The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): the fix is a new deployment users move to.

### Checks

- eth_getCode at block 26,600,000: 12,481 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x003d2b17a8b616d0a0fa6fd9e304dd8b083cf159
- Sourcify/Blockscout for 0x4b301fb979a50a8350b9f7fd4f6bed8774a5c3f8: verified, name BridgeEth
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0 (scaffold); LBLOCK balance read separately, unpriced
- paused() true at block 26,600,000; deposits made after an unpause are exposed the same way.
- changeSignerStatus and changeOwner install other ECDSA keys; they do not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
