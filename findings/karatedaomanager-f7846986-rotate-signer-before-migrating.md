---
id: karatedaomanager-f7846986-rotate-signer-before-migrating
format: 2
title: Delegates and judges must get new keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a delegate's or judge's account takes real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  name: KarateDAOManager
  code: verified
  code_url: https://etherscan.io/address/0xf78469865d633453a0aa615c2e06b8924fc6f42b#code
  copies: 1
  admin: '0x180ff7adba0a939e06b55d2637edd40000c423cb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a delegate or judge takes real code, have the admin revoke and grant its role to a new key that is
  an event stakeholder.
evidence_level: source
checks:
- id: recover
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/Signatures.sol
  line: 14
  has: address signer = ecrecover(prefixedHashMessage, sigData.v, sigData.r, sigData.s);
  says: the signature is recovered with ecrecover
  for:
  - justification
  - what
- id: open-sig
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 410
  has: address signer = delegates[i].verifyMessage(eventCardHash);
  says: openEvent recovers each delegate's signature
  for:
  - what
- id: open-role
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 413
  has: require(hasRole(KC_DELEGATE_ROLE, signer), 'NDR');
  says: the recovered signer must hold the delegate role
  for:
  - evidence-1
  - what
- id: stake
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 412
  has: require(daoStorage.eventNumToStakeholdersMapping(eventNum, signer), 'NSE');
  says: the signer must be a stakeholder of the event
  for:
  - notes
- id: close-sig
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 511
  has: address signer = sigToScore.delegateSig.verifyMessage(eventCardHash);
  says: closeEvent recovers each judge's signature
  for:
  - what
- id: close-role
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 520
  has: require(hasRole(KC_JUDGE_ROLE, signer) || isHeadJudge, 'NJR');
  says: the signer must hold a judge or head judge role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: open-set
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 456
  has: eventOpened = true;
  says: openEvent marks an event as open
  for:
  - what
- id: close-set
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 560
  has: eventOpened = false;
  says: closeEvent clears the open mark
  for:
  - what
- id: open-gate
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 440
  has: require(!eventOpened, 'ALRDYOPN');
  says: openEvent runs only while no event is open
  for:
  - what
- id: close-gate
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 537
  has: require(eventOpened, 'NOEVENTOPEN');
  says: closeEvent runs only while an event is open
  for:
  - notes
- id: sender
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 236
  has: hasRole( DEFAULT_ADMIN_ROLE, _msgSender() ) || hasRole( role, _msgSender() ),
  says: the sender must hold the admin role or the role the function names
  for:
  - notes
- id: grant
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole needs the admin of the role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole needs the admin of the role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 633
  has: uint256 totalOwedRewards = karateClaim.claim(msg.sender, votesPerOutcome, outcomes, snapshotIds, signatures);
  says: claim passes the signatures to the snapshot's claim contract
  for:
  - notes
- id: role-admin
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x25ea27e619be352cf4fd698124bbe5308ffed622135530e33923e301c660f5f7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the delegate role is the default admin role
  for:
  - action
  - justification
  - what
- id: admin-count
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the default admin role
  for:
  - admin
  - evidence-2
  - what
- id: admin
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x180ff7adba0a939e06b55d2637edd40000c423cb'
  says: that account is the admin
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x180ff7adba0a939e06b55d2637edd40000c423cb'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x180ff7adba0a939e06b55d2637edd40000c423cb'
  min: 1
  says: the admin account has sent transactions
  for:
  - notes
- id: delegates
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x25ea27e619be352cf4fd698124bbe5308ffed622135530e33923e301c660f5f7'
  is: 6
  says: six accounts hold the delegate role
  for:
  - what
- id: event-open
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: eventOpened()(bool)
  is: 'false'
  says: no event is open
  for:
  - evidence-3
  - what
- id: storage
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: daoStorage()(address)
  is: '0xe65b1f78586b7fe62b85f910f1246c55588b3edd'
  says: the event storage is at this address
  for:
  - evidence-3
- id: events
  call: '0xe65b1f78586b7fe62b85f910f1246c55588b3edd'
  fn: eventsLength()(uint256)
  is: 40
  says: 40 events are on record
  for:
  - evidence-3
  - what
- id: stake-set
  source: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  file: contracts/KarateMember.sol
  line: 315
  has: daoStorage.setStakeHolders(eventIdx, stakeholders);
  says: stakeholders are set when an event card is created
  for:
  - action
  - justification
- id: judge-role-admin
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf8fa0a2e0b6ae44d5bf1084b5461fa6a8a39a79c4c89f13d35cb8e2a5b7508be'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: KC_JUDGE_ROLE's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: judges
  call: '0xf78469865d633453a0aa615c2e06b8924fc6f42b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xf8fa0a2e0b6ae44d5bf1084b5461fa6a8a39a79c4c89f13d35cb8e2a5b7508be'
  is: 6
  says: six accounts hold KC_JUDGE_ROLE
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7846986, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the card is filed under fixed-signer but its own sentences show the delegate and judge
    roles are replaceable by the live admin 0x180F... (grantRole/revokeRole succeed), which is rotate-signer-before-migrating;
    the only key fixed in code is KarateClaim''s oracleServices array (set only in its constructor) in the claim
    contracts this manager creates through kcFactory and calls from claim(), so the card should be a rotate-signer-before-migrating
    notice or be about the KarateClaim child.; ac (the card was edited after this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from fixed-signer to rotate-signer-before-migrating (PQ-17) INFORMATIONAL, impact liveness,
    covered (no unfixed): KarateDAOManager (verified, not a proxy) opens and closes events only on ECDSA signatures
    of delegate and judge role holders checked through AccessControl roles (openEvent/closeEvent, lines 406-463
    and 495-560). The admin 0x180f... holds DEFAULT_ADMIN_ROLE and can revoke and grant those roles, so the keys
    are replaceable, not fixed in code; the only fixed key is the child KarateClaim oracleServices array, not this
    address''s code. Sender of openEvent/closeEvent must hold the delegate or admin role, so the signers or their
    operator send; no unfixed reason. At the block eventOpened is false, 40 events are on record, six delegates
    and six judges hold roles; path live. Refuter objected to the fixed-signer root issue (roles replaceable), the
    action (must name event stakeholder requirement and judges) and the child KarateClaim code; reader resolved:
    card already drafted under rotate-signer-before-migrating and settled moved, rewrote action/title/justification/what-3/ruled_out,
    added stake-set, judge-role-admin and judges checks; corrected draft accepted.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: delegate and judge roles are replaceable by the live admin, the event path is live at the block, and the card's checks match the verified code."
  claims: "55a27c7b34bce41613556e31acfdfd0f95feb70667c0b3392b868f5b461c0d61"
related: []
---

## What happens

Events open and close only on delegate and judge signatures, each checked against its role. One admin account can grant or revoke those roles. A delegate or judge whose account takes real code stops counting; the admin replaces its key first. At the block no event is open, so the path is live.

## Evidence

- [Each role check](https://etherscan.io/address/0xf78469865d633453a0aa615c2e06b8924fc6f42b#code) reads the signer's role at lines 413 and 520.
- [The admin account](https://etherscan.io/address/0x180ff7adba0a939e06b55d2637edd40000c423cb) holds the one default admin role, which grants and revokes roles.
- [The contract's state](https://etherscan.io/address/0xf78469865d633453a0aa615c2e06b8924fc6f42b#readContract) shows no open event and 40 events on record.

## Reviewer notes

### Mechanism

openEvent (line 439) and closeEvent (line 534) need a sender with the delegate role or the default admin role (modifier, line 236). openEvent recovers each signature (Signatures.sol line 14, called at line 410), requires the signer to be a stakeholder of the event (line 412) and to hold KC_DELEGATE_ROLE (line 413), then sets eventOpened (line 456). closeEvent recovers each signature (line 511), requires a judge or head judge role (line 520), needs eventOpened (line 537) and clears it (line 560). The roles are OpenZeppelin AccessControl roles: grantRole and revokeRole need the role's admin (lines 144 and 159). The admin of KC_DELEGATE_ROLE is the default admin role (getRoleAdmin is 0x00 at the block), held by one account with no code that has sent transactions. So that admin can replace a delegate's key. A delegate account that takes real code stops recovering to its address, while its key keeps the role until revoked. At the block eventOpened is false, six accounts hold the delegate role, and 40 events are on record.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Who sends: openEvent and closeEvent need a sender with the delegate role or the admin role (line 236). A sender with the delegate role is one of the signers, and the other sender is the admin, so the card names no unfixed reason.
- Ruled out: claim (lines 628 to 633) passes the signatures to the child KarateClaim contract of the snapshot, a separate address whose fixed oracleServices set is not this address's code and is not judged here.
- Ruled out: The signed path is open, not closed: openEvent runs while no event is open (line 440), and closeEvent cannot run until one opens (line 537).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
