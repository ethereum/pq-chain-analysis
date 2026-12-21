---
id: timepiecesxdeepakchopra-dffa952c-rotate-signer-before-migrating
format: 2
title: NFT allowlist mint stops if its phase signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  name: TIMEPiecesXDeepakChopra
  code: verified
  code_url: https://etherscan.io/address/0xdffa952cf0e7f297c855c196eb959bf026c82a4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a09e00e31fb609d4b149e062512a2be1a99d376'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Set a new signer with setSignerAddressForPhase before reopening a phase whose signer's account has real
  code.
evidence_level: source
checks:
- id: name
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEPiecesXDeepakChopra.sol
  line: 11
  has: contract TIMEPiecesXDeepakChopra is TIMEAdmin, TIME721Phasable, ReentrancyGuard
  says: the verified contract name
  for:
  - name
- id: recover
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIME721Phasable.sol
  lines:
  - 195
  - 202
  has: ) != getSignerAddress(_phase)
  says: the recovered address must equal the phase's stored signer, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover only, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEPiecesXDeepakChopra.sol
  line: 161
  has: function setSignerAddressForPhase(uint256 _phase, address _signerAddress)
  says: a function replaces a phase's signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterrole
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEPiecesXDeepakChopra.sol
  lines:
  - 162
  - 164
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the admin role can replace the signer, while the contract is not frozen
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mtime
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEPiecesXDeepakChopra.sol
  lines:
  - 127
  - 131
  has: public whenNotFrozen onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role sets a phase's start and end time, which can reopen it
  for:
  - action
  - evidence-2
  - what
- id: airdrop
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEPiecesXDeepakChopra.sol
  lines:
  - 75
  - 78
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can airdrop tokens without a signature
  for:
  - what
- id: grant
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEAdmin.sol
  line: 125
  has: function grantRole(bytes32 role, address _address)
  says: roles are granted by grantRole
  for:
  - what
- id: grantowner
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEAdmin.sol
  line: 129
  has: onlyOwner
  says: only the owner grants roles
  for:
  - what
- id: owner
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: owner()(address)
  is: '0x6a09e00e31fb609d4b149e062512a2be1a99d376'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownerrole
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6a09e00e31fb609d4b149e062512a2be1a99d376'
  is: true
  says: the owner holds the admin role
  for:
  - evidence-2
  - what
- id: ownerlive
  nonce: '0x6a09e00e31fb609d4b149e062512a2be1a99d376'
  min: 155
  says: the owner key has sent transactions
  for:
  - what
- id: signer0
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: getSignerAddress(uint256)(address)
  args:
  - 0
  is: '0xe9f4735a29faa96de8d6b269552d846fd81cd55d'
  says: phase 0's stored signer
  for:
  - evidence-2
  - what
- id: signer1
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: getSignerAddress(uint256)(address)
  args:
  - 1
  is: '0x2d2689a09302be78a507b85c94c9e25eec574506'
  says: phase 1's stored signer
  for:
  - evidence-2
  - what
- id: signer0code
  code: '0xe9f4735a29faa96de8d6b269552d846fd81cd55d'
  is: empty
  says: phase 0's signer has no code
  for:
  - what
- id: signer1code
  code: '0x2d2689a09302be78a507b85c94c9e25eec574506'
  is: empty
  says: phase 1's signer has no code
  for:
  - what
- id: end0
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: getEndTime(uint256)(uint256)
  args:
  - 0
  is: 1674338400
  says: phase 0 ended at 1674338400, 2023-01-21
  for:
  - evidence-2
  - what
- id: end1
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: getEndTime(uint256)(uint256)
  args:
  - 1
  is: 1674338400
  says: phase 1 ended at 1674338400, 2023-01-21
  for:
  - evidence-2
  - what
- id: active0
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: getIsPhaseActive(uint256)(bool)
  args:
  - 0
  is: false
  says: phase 0 is not active at the block
  for:
  - what
- id: active1
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: getIsPhaseActive(uint256)(bool)
  args:
  - 1
  is: false
  says: phase 1 is not active at the block
  for:
  - what
- id: frozen
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: isContractFrozen()(bool)
  is: false
  says: the contract is not frozen, so admins can still change phases
  for:
  - what
- id: paused
  call: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  fn: isDistributionPaused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: pass
  call: '0x7581f8e289f00591818f6c467939da7f9ab5a777'
  data: '0x403048e30000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  is: 0x
  says: the mint pass contract accepts setAsUsed from this contract
  for:
  - notes
- id: withdraw
  source: '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  file: contracts/TIMEAdmin.sol
  line: 226
  has: function withdraw() external onlyRole(DEFAULT_ADMIN_ROLE)
  says: only the admin role withdraws the sale's ETH
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdffa952cf0e7f297c855c196eb959bf026c82a4e'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dffa952c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TimepiecesXDeepakChopra: allowlist mints need a per-phase signer''s plain ECDSA signature; dormant,
    admins can reopen or replace signers. PQ-17 INFORMATIONAL candidate (phases beyond 6 unread). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Timepieces: allowlist phases need a per-phase signer's plain ECDSA signature; dormant (phases ended, supply left, not frozen), admins can reopen. Checks back each part; phase question open. PQ-17 INFORMATIONAL."
  claims: "b093c00fc7ac6464c5665f824450c4505d78e0834674ec719a7f21a084efde71"
related: []
---

## What happens

This NFT sale mints to allowlisted buyers only with an ECDSA signature from the phase's stored signer; a signer whose account takes real code stops counting. The path is dormant: its signed phases ended in January 2023. Admins, whom the owner appoints, can reopen a phase, replace the key or airdrop.

## Evidence

- The [verified source](https://etherscan.io/address/0xdffa952cf0e7f297c855c196eb959bf026c82a4e#code) recovers the buyer's signature with ECDSA and compares it with the phase's stored signer.
- Phases 0 and 1 hold the signer keys and ended on 2023-01-21; the [owner](https://etherscan.io/address/0x6a09e00e31fb609d4b149e062512a2be1a99d376) holds the admin role that resets times and keys.

## Reviewer notes

### Mechanism

mintWithSignature and mintWithPass (whenDistributionNotPaused, notContract) call _validateRequirements in TIME721Phasable.sol, which recovers the signature over (buyer, maxQuantity) with OpenZeppelin ECDSA 4.8 (plain ecrecover, no ERC-1271) and reverts unless it equals getSignerAddress(phase). whenPhaseActive needs block time inside the phase's start and end. At the block: not frozen, not paused; phase 0 signer 0xe9f4..d55d and phase 1 signer 0x2d26..4506 (both accounts without code, nonce 0), both ended 1674338400 (2023-01-21); phase 2 has no signer and ended 2023-01-22; phases 3-6 unset. Holders of DEFAULT_ADMIN_ROLE reopen a phase (setMintTimeForPhase, buildPhase), replace its signer (setSignerAddressForPhase) or airdrop (distributeTokens); the owner, an account without code with nonce 155, holds that role and grants roles (grantRole is onlyOwner). freezeContract would close all of this for good; it has not been called. mintWithPass also needs the pass contract 0x7581..a777 to accept setAsUsed from this address, which it does at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the OpenZeppelin ECDSA 4.8 library only calls ecrecover (ECDSA.sol line 152).
- Ruled out: a closed path: the contract is not frozen and an admin, the owner among them, can set new phase times, so the path is dormant, not closed.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas through Solidity's ecrecover, and no replay is listed for this code.
- Ruled out: the notContract modifier refuses buyers whose accounts have code; that concerns the buyer's account, not the signer key, and is not this card.
- Ruled out: the pass contract's guard on mintWithPass: setAsUsed reverts with 'Invalid caller' for another caller but succeeds from this address at the block.

### Questions

- Is any phase number other than 0 to 6 configured with a signer and still open? Phases are chosen by the caller; only this address's PhaseMintTimeUpdated and PhaseSignerAddressUpdated logs since deployment show every phase set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
