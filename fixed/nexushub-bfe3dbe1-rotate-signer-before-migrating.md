---
id: nexushub-bfe3dbe1-rotate-signer-before-migrating
format: 2
title: Urbit ID owners taking real code must onboard via a management proxy
status: confirmed
severity: INFORMATIONAL
justification: Only an ID owner that moves its account to real code is refused; a management proxy it names can
  still sign.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  name: NexusHub
  code: verified
  code_url: https://etherscan.io/address/0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Urbit ID owners moving their accounts to real code to name a management proxy in Azimuth to sign their
  onboarding.
evidence_level: source
checks:
- id: recover
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 461
  - 464
  has: address signer = ECDSA.recover(digest, signature);
  says: onboarding recovers the signer with ECDSA and accepts only the Azimuth owner or management proxy
  for:
  - action
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: member
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  line: 469
  has: _isMember[nexusKey][existingUrbitId] = true;
  says: a passing signature check records the Urbit ID as a member of the nexus
  for:
  - evidence-1
  - what
- id: gate
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 198
  - 207
  has: if (msg.sender != n.nexusInviter &&
  says: the sender must be the nexus inviter or the Azimuth owner or proxy of the nexus leader
  for:
  - action
  - evidence-2
  - what
- id: gate-use
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 426
  - 437
  has: permissionedAccess(nexusKey)
  says: onboardExistingUrbitID carries the permissionedAccess sender gate
  for:
  - evidence-2
  - what
- id: nexus
  call: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  fn: getNode(bytes32)(uint32,address,uint32,bool,string,bool,uint32,uint256,uint256,string,(string,string)[])
  args:
  - '0x3f617b580e82904a64788518bafa46e5bb14cfada076dbac97e395866fe68953'
  is:
  - 4228503
  - '0xc66666a2bfbf66de032b482e758da3afd252a54a'
  - 0
  - false
  - urban-tiger
  - false
  - 25
  - 4000000000000000000
  - 0
  - ' '
  - []
  says: the nexus urban-tiger exists, is not destroyed, has no invites left, inviter 0xc66666a2 and leader 4228503
  for:
  - evidence-3
  - what
- id: inviter
  code: '0xc66666a2bfbf66de032b482e758da3afd252a54a'
  is: empty
  says: the nexus inviter account has no code at the block
  for:
  - what
- id: leader-owner
  code: '0x999993f34c6bc2f6bf04abe34f1e179f35966b40'
  is: empty
  says: the Azimuth owner of the leader Urbit ID has no code at the block
  for:
  - what
- id: owner-call
  call: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  fn: onboardExistingUrbitID(bytes32,address,uint32,bytes)
  args:
  - '0x3f617b580e82904a64788518bafa46e5bb14cfada076dbac97e395866fe68953'
  - '0xcea2e21767c255b261b7cd5140742a23a7123d6f'
  - 209028503
  - 0x
  from: '0xcea2e21767c255b261b7cd5140742a23a7123d6f'
  reverts_with: '0x344fd586'
  says: the Urbit ID owner's own call to onboard it is refused as unauthorized
  for:
  - evidence-2
- id: inviter-call
  call: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  fn: onboardExistingUrbitID(bytes32,address,uint32,bytes)
  args:
  - '0x3f617b580e82904a64788518bafa46e5bb14cfada076dbac97e395866fe68953'
  - '0xcea2e21767c255b261b7cd5140742a23a7123d6f'
  - 209028503
  - 0x
  from: '0xc66666a2bfbf66de032b482e758da3afd252a54a'
  reverts_with: '0x50269187'
  says: the inviter passes the sender gate and reaches the empty invite count
  for:
  - evidence-3
  - what
- id: addinvites
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 301
  - 325
  has: n.inviteCount += count;
  says: addInvites, open to the inviter or the leader's owner, adds invites to the nexus
  for:
  - action
  - evidence-3
  - what
- id: newid
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 383
  - 412
  has: d.redeemPlanet(newUrbitId, recipient);
  says: the other onboarding function also needs the sender gate and redeems a planet from the dispenser
  for:
  - notes
- id: quit-rec
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 510
  - 513
  has: address signer = ECDSA.recover(digest, signature);
  says: permissionedQuitNexus checks the same ECDSA signature against the ID's Azimuth owner or proxy
  for:
  - notes
- id: ragequit
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 524
  - 535
  has: i_azimuth.isOwner(rageQuitUrbitId, msg.sender) ||
  says: a member's Azimuth owner or management proxy can quit by a direct call without a signature
  for:
  - justification
- id: retrieve
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 357
  - 380
  has: function retrieveUrbitTokens(bytes32 nexusKey, address withdrawalAddress)
  says: escrow withdrawal checks Azimuth control through onlyController, not a signature
  for:
  - justification
- id: no1271
  bytecode: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  has: 1626ba7e
  absent: true
  says: the runtime code carries no ERC-1271 selector
  for:
  - notes
- id: azowner
  call: '0x223c067f8cf28ae173ee5cafea60ca44c335fecb'
  fn: getOwner(uint32)(address)
  args:
  - 209028503
  is: '0xcea2e21767c255b261b7cd5140742a23a7123d6f'
  says: Azimuth records 0xcea2e21767c255b261b7cd5140742a23a7123d6f as owner of Urbit ID 209028503
  for:
  - notes
- id: tx-signed
  tx: '0xb000c8d53cd8bfe10bf0e77b5beb85e5ff275fe8a77121c01abe1d255469b1a4'
  to: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  ok: true
  says: an onboarding transaction at block 24,443,248 succeeded
  for:
  - notes
- id: logs-claimed
  logs: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  topic: '0x4511dd7c96326f5bfa43b81ab4b5f01e3c9cb682ea0972e7c559efd0b82b20ea'
  from: 24443248
  to: 24443248
  topics:
  - '0x3f617b580e82904a64788518bafa46e5bb14cfada076dbac97e395866fe68953'
  - '0x0000000000000000000000000000000000000000000000000000000000408597'
  - '0x000000000000000000000000000000000000000000000000000000000c758597'
  count: 1
  says: block 24,443,248 logs InviteClaimed for the nexus and Urbit ID 209028503
  for:
  - notes
- id: tx-opened
  tx: '0x5c727d301adf4930656d03f1e7aa165764a569809a472436dd9a06611941ed97'
  to: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  ok: true
  says: the transaction that opened the nexus urban-tiger succeeded at block 24,443,079
  for:
  - evidence-3
- id: opened
  logs: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  topic: '0xca33d7d9642af1df1b90f7c5614ed7ec7919ed55835c749f27dad1dad0754e66'
  from: 24443079
  to: 24443079
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000408597'
  - '0x3f617b580e82904a64788518bafa46e5bb14cfada076dbac97e395866fe68953'
  count: 1
  says: block 24,443,079 logs NexusOpened for leader 4228503 and the nexus key
  for:
  - evidence-3
- id: member-id
  call: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  fn: isMember(bytes32,uint32)(bool)
  args:
  - '0x3f617b580e82904a64788518bafa46e5bb14cfada076dbac97e395866fe68953'
  - 209028503
  is: true
  says: Urbit ID 209028503 is a member of the nexus at the block
  for:
  - notes
- id: urbit-balance
  call: '0x4d94edd101b0d7f534c81b0074a19b7ee1fb1f90'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  is: 29000000000000000000
  says: the hub holds 29 URBIT at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch needs the account's own code to run first; warm recovery costs 3,000 gas
  for:
  - action
  - what
- id: inviter-nonce
  nonce: '0xc66666a2bfbf66de032b482e758da3afd252a54a'
  min: 1
  says: the nexus inviter has sent transactions, so its key is live
  for:
  - what
- id: inviter-urbit
  call: '0x4d94edd101b0d7f534c81b0074a19b7ee1fb1f90'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc66666a2bfbf66de032b482e758da3afd252a54a'
  is: 45000000000000000000
  says: the inviter holds 45 URBIT at the block, enough to buy more invites
  for:
  - what
- id: mgmt-signer
  source: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  file: src/NexusHub.sol
  lines:
  - 462
  - 463
  has: (i_azimuth.isManagementProxy(existingUrbitId, signer));
  says: the recovered signer must be the ID owner or its Azimuth management proxy
  for:
  - action
  - justification
  - what
- id: setproxy
  call: '0x33eecbf908478c10614626a9d304bfe18b78dd73'
  fn: setManagementProxy(uint32,address)()
  args:
  - 209028503
  - '0x000000000000000000000000000000000000dead'
  from: '0xcea2e21767c255b261b7cd5140742a23a7123d6f'
  is: 0x
  says: Azimuth setManagementProxy succeeds from the ID owner, who can name a proxy signer
  for:
  - action
  - justification
  - what
- id: setproxy-gate
  source: '0x33eecbf908478c10614626a9d304bfe18b78dd73'
  file: Ecliptic.sol
  lines:
  - 1928
  - 1933
  has: require( azimuth.canManage(_point, msg.sender) &&
  says: the call is open to the ID's owner or manager by a plain caller check, with no signature
  for:
  - action
  - justification
  - what
- id: setproxy-src
  source: '0x33eecbf908478c10614626a9d304bfe18b78dd73'
  file: Ecliptic.sol
  lines:
  - 3489
  - 3495
  has: azimuth.setManagementProxy(_point, _manager);
  says: setManagementProxy records the new proxy in Azimuth
  for:
  - action
  - justification
  - what
- id: setproxy-other
  call: '0x33eecbf908478c10614626a9d304bfe18b78dd73'
  fn: setManagementProxy(uint32,address)()
  args:
  - 209028503
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: another account cannot name the ID's proxy
  for:
  - notes
- id: ecliptic-live
  call: '0x223c067f8cf28ae173ee5cafea60ca44c335fecb'
  fn: owner()(address)
  is: '0x33eecbf908478c10614626a9d304bfe18b78dd73'
  says: this Ecliptic is the one that Azimuth takes changes from at the block
  for:
  - justification
  - what
- id: setproxy-ref
  ref: https://github.com/urbit/azimuth/blob/bcf1d7bcf64cd73a3688434feb786be39a116819/contracts/Ecliptic.sol#L782-L788
  says: Azimuth Ecliptic.setManagementProxy lets an ID owner or manager name the proxy key
  for:
  - action
  - justification
  - what
- id: proxy-onboards
  call: '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da'
  fn: onboardExistingUrbitID(bytes32,address,uint32,bytes)(bool)
  args:
  - '0x3f617b580e82904a64788518bafa46e5bb14cfada076dbac97e395866fe68953'
  - '0x999993f34c6bc2f6bf04abe34f1e179f35966b40'
  - 4228503
  - '0xefa72926bd29e5a184e79305861a5fa9915912426032effac280704b3bd4a8b518e4690f6cd9134929be203d578a1947cb2d973484670378ccf479abd0c0631e1c'
  from: '0x999993f34c6bc2f6bf04abe34f1e179f35966b40'
  override:
    '0x223c067f8cf28ae173ee5cafea60ca44c335fecb':
      stateDiff:
        '0xd4a76437d40880a3cb780743c3de1854ff9b8e71c27ea004a78f3b72336e26c5': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
    '0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da':
      stateDiff:
        '0x83eef137cca4ce3c68c3388293dce04065de0dd9af0e40764e1e74ccc539310b': '0x0000000000000001c66666a2bfbf66de032b482e758da3afd252a54a00408597'
  is: true
  says: with a proxy set, an overridden call onboards the ID on the management proxy signature
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bfe3dbe1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the code accepts the ID''s Azimuth management proxy (NexusHub.sol 462-463) and the owner
    can set one in Azimuth (Ecliptic.setManagementProxy succeeds from the owner of 209028503 at the block), so an
    owner whose account takes real code can still onboard via a proxy; the title should say the owner must onboard
    via a management proxy, not that it cannot onboard (as the SpacePort card does for the same code shape).; pattern:
    PQ-21 (entry only by the entrant''s own signature) does not fit; the s (the card was edited after this answer)'
- who: reader-186, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NexusHub 0xbfe3dbe1: onboardExistingUrbitID (NexusHub.sol 426-480) is gated by permissionedAccess
    (198-207) to the nexus inviter, the leader''s Azimuth owner or its management proxy, recovers the signer with
    ECDSA.recover (461) and accepts only the ID''s Azimuth owner or management proxy (462-464). Moved from PQ-21
    to PQ-17 rotate-signer-before-migrating (migration notice, INFORMATIONAL, liveness): the accepted signer is
    a stored key the owner can replace in Azimuth via Ecliptic.setManagementProxy (the call succeeds from the owner
    of ID 209028503; an overridden call onboards ID 4228503 on the proxy''s signature), so an owner with real code
    can onboard via a proxy, as fixed/spaceport-e1e8f7c0-rotate-signer-before-migrating settled for the same code
    shape. The inviter or leader''s owner sends and not the signer, so unfixed: no-vouch stays. Corrections after
    refuter r-bfe3dbe1 disagreed: title, pattern/issue, action, what-1/2, justification, ruled_out and mechanism
    rewritten for the management-proxy path; added checks mgmt-signer, setproxy, setproxy-ref and proxy-onboards;
    submit --correct ACCEPTED. The nexus has no invites left; addInvites can reopen it; 29 URBIT held, $0 priced.'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: onboardExistingUrbitID recovers with ECDSA (461) and accepts only the Azimuth owner or management proxy (462-464), which the owner can replace via Ecliptic.setManagementProxy (setproxy succeeds); the inviter or leader owner sends, so unfixed: no-vouch fits #4197 and PQ-17 fits."
  claims: "7dcdf48453e0fe248bc885b6b7cee1b1d2b10c620ee62c22f43ec84939e0878e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the Urbit ID's owner, the one who loses, names a management proxy by a direct call to Azimuth's Ecliptic.setManagementProxy (caller check only, no signature), before or after its account takes real code, and the proxy's key signs the onboarding instead (#4302, #4315)."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The ID's owner replaces the signer by a direct call with a plain caller check, before or after migrating: covered, no unfixed. Checks re-ran ok."
  claims: "bdf6f50eaaa44bf5eee6cc8fdc28a8da4b297a2167bf0e5a4c3c8407c643eddc"
related: []
---

## What happens

NexusHub onboards an Urbit ID on an ECDSA signature of its Azimuth owner or management proxy; the inviter or leader's owner sends. An owner with real code cannot vouch in that call, but it can name a proxy by a direct call to Azimuth; the proxy signs. No invites are left; the inviter can add some.

## Evidence

- The [verified source](https://etherscan.io/address/0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da#code) recovers the signer with ECDSA and accepts only the Urbit ID's Azimuth owner or management proxy.
- The [same source](https://etherscan.io/address/0xbfe3dbe1e0c511c4f215acd96e3b02747700a3da#code) gates the call to the nexus inviter or the leader's Azimuth owner (or its management proxy when enabled); the ID owner's own call is refused.
- At the block the [nexus](https://etherscan.io/tx/0x5c727d301adf4930656d03f1e7aa165764a569809a472436dd9a06611941ed97) urban-tiger has no invites left; the inviter's call passes the sender check and reverts NoInvitesRemaining.

## Reviewer notes

### Mechanism

onboardExistingUrbitID (NexusHub.sol 426-480) is gated by permissionedAccess (198-207): msg.sender must be the nexus inviter, the Azimuth owner of its ownerId, or that owner's management proxy when allowManagementProxy is set. It hashes the request with a per-ID nonce (447-459), recovers the signer with ECDSA.recover (461, ecrecover at ECDSA.sol 148), accepts only getOwner(existingUrbitId) or isManagementProxy(existingUrbitId, signer) (462-464), and marks the ID a member (469). onboardNewUrbitID (383-424) also needs permissionedAccess and redeems a planet; rageQuitNexus (524-535) lets the ID's owner or proxy quit directly. At the block nexus urban-tiger has inviteCount 0; addInvites (301-325) is gated the same way and raises it; the inviter and leader owner have no code. The hub is not a proxy and not upgradeable. The inviter or leader's owner sends, so the signer cannot vouch in that call. It does not need to: Ecliptic.setManagementProxy (3489-3495) checks only that msg.sender is the ID's owner or manager (1930), so an owner names a proxy before or after its account takes real code. The loser replaces the key itself: covered (PQ-17); the overridden call onboards ID 4228503 on the proxy's signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry only by one's own signature: the ID's management proxy is accepted too (lines 462-463); the card is PQ-17, not PQ-21.
- Ruled out: no ERC-1271 path: the only signature checks are ECDSA.recover at lines 461 and 510, and the runtime code has no ERC-1271 selector.
- Ruled out: no direct call onboards an existing Urbit ID: the other function that sets membership, onboardNewUrbitID, also requires permissionedAccess and redeems a planet from the dispenser (383-412).
- Ruled out: the signed path is dormant, not closed: the nexus urban-tiger has inviteCount 0 at the block, but addInvites (301-325) lets the inviter or the leader's owner add invites; both have no code.
- Ruled out: no fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol 148), so nothing fails at activation without a migration.
- Ruled out: permissionedQuitNexus (482-522) checks the same signature, but rageQuitNexus (524-535) lets the ID's owner or proxy quit by a direct call; quitting has a direct path and is a separate signed-shortcut notice.
- Ruled out: the address is in use: not a proxy, a nexus exists, and the signed onboarding ran after deployment (tx 0xb000c8d5... at block 24,443,248, sent by inviter 0xc666...; its signature recovers to Azimuth owner 0xCeA2... of Urbit ID 209028503).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved to fixed/ (#4315, from the second reading on #4302): the owner replaces the signing key by a direct call, so unfixed no-vouch did not hold.
