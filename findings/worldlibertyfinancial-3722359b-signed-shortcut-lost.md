---
id: worldlibertyfinancial-3722359b-signed-shortcut-lost
format: 2
title: 'A separate WLFI token instance: holders with real code lose signed delegation'
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses delegateBySig; it can still call delegate itself, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  name: WorldLibertyFinancial
  code: verified
  code_url: https://etherscan.io/address/0x3722359be0bfebb541bc98adfe1250cd901a706c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d05e5bafb721e6fb24d8ab8179209be70e4dda2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell this instance's holders whose accounts take real code to call delegate() directly; their delegateBySig
  signatures stop counting.
evidence_level: source
checks:
- id: sig
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 176
  - 183
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and asks no contract
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: contracts/WorldLibertyFinancial.sol
  line: 308
  has: function delegate(address delegatee) public override whenNotPaused {
  says: delegate takes no signature and works while the token is not paused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-base
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 160
  has: address account = _msgSender();
  says: delegate moves the votes of the caller
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: name
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: name()(string)
  is: World Liberty Financial
  says: the token names itself World Liberty Financial
  for:
  - what
- id: direct-call
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: delegate(address)()
  args:
  - '0xaC9380e09Fe303d5860088095ED40B2A41E89915'
  from: '0xaC9380e09Fe303d5860088095ED40B2A41E89915'
  is: []
  says: a holder's own call to delegate succeeds at the block
  for:
  - action
  - what
- id: owner
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: owner()(address)
  is: '0x9d05e5bafb721e6fb24d8ab8179209be70e4dda2'
  says: this instance is owned by 0x9d05e5ba at the block
  for:
  - what
- id: owner-name
  call: '0x9d05e5bafb721e6fb24d8ab8179209be70e4dda2'
  fn: name()(string)
  is: Wrapped World Liberty Financial
  says: the owner is the Wrapped World Liberty Financial contract
  for:
  - what
- id: proxy-now
  storage: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000073fe14ff5a25e4363a72828cccd8444f0748fde7'
  says: the main WLFI proxy runs 0x73fe14ff at the block, not this address
  for:
  - what
- id: supply
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: this instance has its own supply of 1e29 base units
  for:
  - what
- id: paused-slot
  storage: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  slot: '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pause flag in its ERC-7201 slot is clear at the block
  for:
  - what
- id: delegate-paused
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: delegate(address)()
  args:
  - '0xaC9380e09Fe303d5860088095ED40B2A41E89915'
  from: '0xaC9380e09Fe303d5860088095ED40B2A41E89915'
  override:
    '0x3722359be0bfebb541bc98adfe1250cd901a706c':
      stateDiff:
        '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xd93c0665'
  says: with the pause flag set, a holder's direct delegate reverts EnforcedPause
  for:
  - what
- id: dbs-paused
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  data: '0xc3cda520000000000000000000000000ac9380e09fe303d5860088095ed40b2a41e899150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x3722359be0bfebb541bc98adfe1250cd901a706c':
      stateDiff:
        '0xcd5ed15c6e187e77e9aee88184c21f4f2182ab5827cb3b7e07fbedcd63f03300': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the pause flag set, a delegateBySig call with a valid signature still succeeds
  for:
  - notes
- id: dbs-nopause
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 165
  - 172
  has: ) public virtual {
  says: delegateBySig has no pause modifier
  for:
  - notes
- id: pause-who
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: contracts/WorldLibertyFinancial.sol
  lines:
  - 188
  - 193
  has: _msgSender() == owner() || _guardians[_msgSender()],
  says: pause is open to the owner and guardians
  for:
  - notes
- id: no-permit
  selector: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the token has no permit
  for:
  - notes
- id: approve-allow
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: contracts/WorldLibertyFinancial.sol
  line: 274
  has: require(_allowListStatus[_msgSender()], "Approval not allowed");
  says: approve requires an allowlisted caller
  for:
  - notes
- id: burn-allow
  source: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  file: contracts/WorldLibertyFinancial.sol
  line: 299
  has: require(_allowListStatus[_msgSender()], "burner not allowed");
  says: burn requires an allowlisted caller
  for:
  - notes
- id: holder-balance
  call: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaC9380e09Fe303d5860088095ED40B2A41E89915'
  is: '65339518779933544372798121935'
  says: one holder has about 65.3 billion WLFI at the block
  for:
  - notes
- id: impl-slot
  storage: '0x3722359be0bfebb541bc98adfe1250cd901a706c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: this address is not itself a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3722359b1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the address is the retired implementation of the WLFI proxy 0xda5e1988 (now on
    0x73fe14ff), initialized as a separate token owned by the wWLFI wrapper 0x9d05e5ba (owner EOA 0xac9380e0); the
    card presents it as the WLFI token and must say it is a separate instance, not the token WLFI holders hold.;
    action: the party that can act is this instance''s owner (the wWLFI wrapper and its EOA owner), not the World
    Liberty Financial team; the card should not imply otherwise. (the card was edited after this answer)'
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers via ECDSA.recover/ecrecover (VotesUpgradeable.sol:176, ECDSA.sol:142), no isValidSignature in source; direct delegate succeeds at the block (direct-call)"
  claims: "01c90290a0a793368c28dccbfa27bc65bbcd19093570c48fd622ad0d8f039cca"
related: []
---

## What happens

A separately initialized WLFI token instance, owned by the wWLFI wrapper, not the WLFI holders use; it takes delegation by ECDSA signature or by direct call. A holder with real code loses the signed path; EIP-7702 delegation and the direct call (while unpaused, as now) still work.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3722359be0bfebb541bc98adfe1250cd901a706c#code) recovers the signer with ECDSA and moves that signer's votes; delegate() does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (VotesUpgradeable.sol, lines 165-184) checks the expiry, recovers the signer from the EIP-712 Delegation hash with ECDSA.recover (ECDSA.sol line 142, ecrecover, no ERC-1271), consumes the signer's nonce and calls _delegate(signer, delegatee). delegate (WorldLibertyFinancial.sol line 308, whenNotPaused) calls VotesUpgradeable.delegate (lines 157-160), which delegates the caller's votes. delegateBySig carries no pause modifier: with the pause flag set by a storage override, delegate reverts EnforcedPause while a delegateBySig call still succeeds, so while paused a holder whose account has real code has neither path. pause() is open to the owner and to guardians (lines 188-194); paused() is false at the block. The token has no permit (selector d505accf absent); approve and burn require the caller to be on the allowlist (lines 274, 299) and take no signature. The main WLFI proxy 0xda5e1988 runs 0x73fe14ff at the block. Its own storage was initialized separately with a supply of 1e29, owned by the wWLFI wrapper.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: ECDSA.recover calls ecrecover only (line 142) and the token has no isValidSignature selector.
- Ruled out: an unused address or implementation: the EIP-1967 slot is empty, totalSupply is 100 billion WLFI and 0xac9380e0 holds about 65.3 billion at the block; the copies and runs tables list no other runner of this code.
- Ruled out: a break with nobody migrating: no fixed gas amount; ECDSA.recover uses the ecrecover builtin which forwards gas.
- Ruled out: the WLFI token at 0xda5e1988097297dcdc1f90d4dfe7909e847cbef6 is a separate proxy whose EIP-1967 slot points at 0x73fe14ff…, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
