---
id: validatorsregistry-72965045-rotate-signer-before-migrating
format: 2
title: Bridge validators must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If a third of the weight takes real code, updates stop and users can''t make one vouch; they can exit after 200 days.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72965045a6691e5a74299d1e878f303264d4d910'
  name: ValidatorsRegistry
  code: verified
  code_url: https://etherscan.io/address/0x72965045a6691e5a74299d1e878f303264d4d910#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace a validator's key with a signed validator update before that validator moves its account to real
  code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecdsa
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  line: 82
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: each update signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: weight
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  lines:
  - 83
  - 84
  has: require(signerWeight > 0, "Invalid signer");
  says: a recovered address without stored weight makes the whole update revert
  for:
  - evidence-1
  - what
- id: fast
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  lines:
  - 91
  - 98
  has: if (weight > (totalWeight * 2 / 3)) {
  says: the signed weight must exceed two thirds of the total, or the lower quorum of getQuorum
  for:
  - evidence-1
  - what
- id: quorum
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: getQuorum()(uint256)
  is: 533
  says: the quorum at the block is 533
  for:
  - what
- id: total
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: totalWeight()(uint256)
  is: 800
  says: the validators' total weight is 800
  for:
  - what
- id: setvals
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  lines:
  - 29
  - 57
  has: validatorAddress[id] = newAddr;
  says: setValidators, owner only, replaces a validator's address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x72965045a6691e5a74299d1e878f303264d4d910'
  fn: owner()(address)
  is: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  says: the registry's owner is the update manager proxy
  for:
  - action
  - evidence-2
- id: um-setvals
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  lines:
  - 66
  - 86
  has: updateVerifier.setValidators(newValidators);
  says: the update manager calls setValidators only within a relayed update that verifyUpdate accepted
  for:
  - action
  - evidence-2
  - justification
- id: um-verifier
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: updateVerifier()(address)
  is: '0x72965045a6691e5a74299d1e878f303264d4d910'
  says: the update manager's verifier is this registry
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relay
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  - '0x11b0e7bef4046dd43b09489926f30514584b1161'
  is: true
  says: the relayer that sent the last update holds RELAY_ROLE
  for:
  - what
- id: lastupd
  call: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  fn: lastUpdateTime()(uint256)
  is: 1794964883
  says: the state oracle was last updated at 1794964883, 4,596 seconds before the block's timestamp 1794969479
  for:
  - what
- id: lasttx
  tx: '0x538f4a52b48792aa2342bab9d4323a88342eb8ba40b88bdbe9ad1771c7e82219'
  to: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  ok: true
  says: the last relayed update, with six validator signatures, succeeded
  for:
  - what
- id: td-root
  source: '0xade2ef0101278fe11490f2ee2aad7915a094ade9'
  file: contracts/TokenDeposit.sol
  line: 96
  has: lastValidState(), proof);
  says: the bridge deposit pays a withdrawal only against the oracle's last state
  for:
  - evidence-3
  - whose
- id: td-oracle
  call: '0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20'
  fn: stateOracle()(address)
  is: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  says: the bridge deposit reads the oracle these updates write
  for:
  - evidence-3
  - whose
- id: td-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20'
  is: 1701547563623946026291
  says: the bridge deposit holds about 1,701 WETH of its users
  for:
  - evidence-3
  - whose
- id: td-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20'
  is: 11216080698
  says: the bridge deposit holds about 11,216 USDC of its users
  for:
  - evidence-3
  - whose
- id: admin
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  is: true
  says: a Safe holds the update manager's admin role, which can upgrade it and grant roles
  for:
  - notes
- id: upgrade
  source: '0x50c42deacd8fc9773493ed674b675be577f2634b'
  file: contracts/UpdateManager.sol
  line: 63
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the admin role can upgrade the update manager
  for:
  - notes
- id: relayadmin
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7'
  is: '0xf332bf0a3b0e0c7961f2ab179184e8d3d849d12d0319ce7cf34b95605336f897'
  says: RELAY_ROLE is granted by holders of RELAY_ADMIN_ROLE
  for:
  - notes
- id: nopath
  source: '0x72965045a6691e5a74299d1e878f303264d4d910'
  file: contracts/ValidatorsRegistry.sol
  line: 29
  has: function setValidators(bytes calldata newValidatorsBytes) onlyOwner external {
  says: only the owner can change the validators
  for:
  - notes
- id: "dead-time"
  source: "0xade2ef0101278fe11490f2ee2aad7915a094ade9"
  file: "contracts/TokenDeposit.sol"
  line: 35
  has: "TIME_UNTIL_DEAD = 200 days;"
  says: "the bridge counts as dead after 200 days without an update"
  for:
  - what
  - justification
  - notes
- id: "exit-admin"
  call: "0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"
  fn: "exitAdministrator()(address)"
  is: "0x7390251bf35aa7ea7c196fc4750bd5d6c5918329"
  says: "at the block the bridge names an exit contract"
  for:
  - what
  - justification
  - notes
- id: "exit-own"
  source: "0x7390251bf35aa7ea7c196fc4750bd5d6c5918329"
  file: "contracts/DirectExitAdministrator.sol"
  lines: [21, 39]
  has: "deposit.withdrawWhileDead(msg.sender, token, amount);"
  says: "once it is dead, a user takes its own balance out on a proof, without any signature"
  for:
  - what
  - justification
  - notes
- id: "x-fix-safe-upgrades-manager"
  call: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  data: "0x4f1ef28600000000000000000000000050c42deacd8fc9773493ed674b675be577f2634b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0"
  is: "0x"
  says: "the Safe can upgrade the update manager (run with its present implementation)"
  at: 26700000
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-72965045, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the Sonic bridge ValidatorsRegistry needs ECDSA signatures from validators
    holding over two thirds of the weight (533 of 800); keys are replaced only by a signed update through setValidators.
    Live at the block: relayer holds RELAY_ROLE, last update 4,596 s earlier. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa with weight 533 of 800; setvals only through a signed update; step 6: live, last update 77 minutes before the block"
  claims: "62c19435d3b4c2b1ca87c4d68a918abb268dd21d43d96d7c060e56614a1f0481"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Text says users exit after 200 days by proof alone, backed by dead-time, exit-admin, exit-own (all ok): delayed, not locked for good; unfixed third-party holds; INFORMATIONAL stands"
  claims: "51aa6c136047c86b61e7e30437f2696bfb6adf8df660ec459b53b2497b55244b"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reader is Sonic's bridge deposit (~1,701 WETH, 11,216 USDC); it refuses deposits when offline, and after 200 days users exit by proof alone (source read); live Safe can upgrade; 24 checks ok."
  claims: "5e7f90e0a381a9d30e8c094cabadd65513a7050b19c5f587c3555a9b3a482084"
related: []
---

## What happens

This registry checks ECDSA signatures on each state update of the Sonic bridge and needs 533 of 800 weight. If validators above a third take real code, claims on newer states stop, and users can't make one vouch. After 200 days without an update, users can take their balances out by proof alone.

## Evidence

- [verifyUpdate](https://etherscan.io/address/0x72965045a6691e5a74299d1e878f303264d4d910#code) recovers each signature with ECDSA and requires a validator weight above the quorum.
- The [update manager](https://etherscan.io/address/0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4#code) is this registry's owner and installs new validator keys from a signed update.
- The [bridge deposit](https://etherscan.io/address/0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20#code) pays withdrawals against the state these updates set.

## Reviewer notes

### Mechanism

UpdateManager.update (proxy 0xb0becf0f, implementation 0x50c42dea, lines 66-95) is callable only by RELAY_ROLE; it calls updateVerifier.verifyUpdate, which is this registry (read at the block). verifyUpdate (lines 74-99) recovers each signature with ECDSA, requires a stored weight above zero and ascending signers, and passes when the weight exceeds two thirds of totalWeight or getQuorum. The manager then writes the state root to the StateOracle (owned by the manager), and, when newValidators is not empty, calls setValidators (onlyOwner, lines 29-64), which replaces a validator's address or weight. getQuorum stays at two thirds while the oracle was updated within 5 days, slides to 55% by day 7 and to 33% after 182-189 days offline (lines 101-129). Guards read at block 26,438,999: relayer 0x11b0e7be holds RELAY_ROLE (it sent the last update, tx 0x538f4a52, 6 signatures, success); RELAY_ROLE's admin role is RELAY_ADMIN_ROLE; updateVerifier is this registry; the oracle's owner is the manager; its lastUpdateTime is 4,596 seconds before the block, so the quorum is 533 of 800; activityMonitor is zero; fastLaneInUse is false; 8 validators, total weight 800. The manager has no pause. Its DEFAULT_ADMIN_ROLE is held by a Safe 1.4.1 (0x9fe65a54, 3 of 4 owners), which can upgrade the manager (_authorizeUpgrade, line 63) and could replace the verifier that way; the same Safe owns the bridge deposit. TokenDeposit.claimFor (line 96) verifies withdrawals against the oracle's last state. The relayer brings the signatures and users wait. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Their way out needs no validator: the exit contract; the Safe can also upgrade the update manager.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): Sonic's UpdateManager 0xb0becf0f, for the bridge deposit 0xa1e2481a; after 200 days without an update, users take their balances out by proof alone. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: verifyUpdate has none (lines 74-99), only ECDSA.recover.
- Ruled out: a direct path that sets the state or the validators without signatures: setValidators is onlyOwner and the owner, the update manager, calls it only inside update after verifyUpdate; only an upgrade of the manager by its admin Safe changes that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
