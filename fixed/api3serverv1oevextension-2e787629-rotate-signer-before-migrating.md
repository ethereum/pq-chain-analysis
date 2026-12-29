---
id: api3serverv1oevextension-2e787629-rotate-signer-before-migrating
format: 2
title: OEV bids and feed updates stop if their signers' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the auctioneer or an Airnode account takes real code; the auctioneer role can be granted
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e787629c3b7545271240a87197108823ce8303b'
  name: Api3ServerV1OevExtension
  project: api3
  label: 'Api3: Server V1 OEV Extension'
  code: verified
  code_url: https://etherscan.io/address/0x2e787629c3b7545271240a87197108823ce8303b#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1241
impact: liveness
action: Grant the auctioneer role to a new key before its account takes real code; Airnode operators should move
  feeds to new keys first.
evidence_level: executed
checks:
- id: recover
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/api3-server-v1/Api3ServerV1OevExtension.sol
  lines:
  - 143
  - 153
  has: ).recover(signature);
  says: payOevBid recovers the auctioneer address from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/api3-server-v1/Api3ServerV1OevExtension.sol
  lines:
  - 154
  - 160
  has: auctioneerRole,
  says: the recovered address must hold the auctioneer role in the access control registry, else Signature mismatch
  for:
  - evidence-1
  - justification
  - what
- id: auctioneer-live
  call: '0xcd7df573b0f0bb4f2f8dfff6650cde8c77431730'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5e9ca8cb52016ec9bbbf5b79802de460e82d9b5f9c741e7b40cf5aae12c8edb6'
  - '0xd09ebd2550d295dcea51e1a02e3d90c7160988a7'
  is: true
  says: the key seen signing bids holds the auctioneer role at the block
  for:
  - what
- id: auctioneer-role
  call: '0x2e787629c3b7545271240a87197108823ce8303b'
  fn: auctioneerRole()(bytes32)
  is: '0x5e9ca8cb52016ec9bbbf5b79802de460e82d9b5f9c741e7b40cf5aae12c8edb6'
  says: the auctioneer role id this contract checks
  for:
  - notes
- id: registry
  call: '0x2e787629c3b7545271240a87197108823ce8303b'
  fn: accessControlRegistry()(address)
  is: '0xcd7df573b0f0bb4f2f8dfff6650cde8c77431730'
  says: the access control registry this contract asks
  for:
  - notes
- id: roleadmin
  call: '0xcd7df573b0f0bb4f2f8dfff6650cde8c77431730'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5e9ca8cb52016ec9bbbf5b79802de460e82d9b5f9c741e7b40cf5aae12c8edb6'
  is: '0xd4a24a3edea9ecd15bcb60c11dc885ab1b31978f13f2fb10895db1f1c2f782b3'
  says: the auctioneer role is administered by this contract's admin role
  for:
  - action
  - evidence-3
  - justification
- id: manager-admin
  call: '0xcd7df573b0f0bb4f2f8dfff6650cde8c77431730'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd4a24a3edea9ecd15bcb60c11dc885ab1b31978f13f2fb10895db1f1c2f782b3'
  - '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  is: true
  says: the manager holds the admin role over the auctioneer role
  for:
  - action
  - evidence-3
  - justification
- id: manager
  call: '0x2e787629c3b7545271240a87197108823ce8303b'
  fn: manager()(address)
  is: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  says: the contract's manager
  for:
  - evidence-3
- id: manager-owner
  call: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  fn: owner()(address)
  is: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  says: the manager is owned by 0x2aae...c9e8
  for:
  - evidence-3
- id: safe-code
  code: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  is: contract
  says: the manager's owner is a contract (a Safe)
  for:
  - notes
- id: grant
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/vendor/@openzeppelin/contracts@4.8.2/access/AccessControl.sol
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant it
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/vendor/@openzeppelin/contracts@4.8.2/access/AccessControl.sol
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can revoke it
  for:
  - action
  - evidence-3
- id: withdraw
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/api3-server-v1/Api3ServerV1OevExtension.sol
  lines:
  - 97
  - 104
  has: '"Sender cannot withdraw"'
  says: bid proceeds are withdrawn only by the manager or a withdrawer
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e787629c3b7545271240a87197108823ce8303b'
  is: 3
  says: the contract holds 3 wei at the block
  for:
  - whose
- id: tx
  tx: '0x3e19b144867a587a1f896f6f86c42b333dfe7eec46ef4ac2977fa7049d7d5560'
  to: '0x41e8e31ee3f52c3b9f5a971c0c7be27950b9732e'
  ok: true
  says: a searcher contract's transaction that pays an OEV bid here
  for:
  - evidence-2
- id: paid-log
  logs: '0x2e787629c3b7545271240a87197108823ce8303b'
  topic: '0x39b24cbe33ddb28dc22abcbaf14bf7f5544cc9c886c49dbb2f0d30e9dd144894'
  from: 26415846
  to: 26415846
  has: d09ebd2550d295dcea51e1a02e3d90c7160988a7
  says: the bid paid in that block names 0xd09e...88a7 as auctioneer
  for:
  - evidence-2
- id: replay-8151
  replay: '0x3e19b144867a587a1f896f6f86c42b333dfe7eec46ef4ac2977fa7049d7d5560'
  run: eip8151
  ok: true
  says: the transaction succeeds under EIP-8151 alone
  for:
  - evidence-2
- id: replay-code
  replay: '0x3e19b144867a587a1f896f6f86c42b333dfe7eec46ef4ac2977fa7049d7d5560'
  run: eip8151_signer_code
  ok: false
  says: it reverts once the auctioneer's account has real code
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0x3e19b144867a587a1f896f6f86c42b333dfe7eec46ef4ac2977fa7049d7d5560'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the auctioneer's account holds an EIP-7702 delegation
  for:
  - what
- id: team
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/api3-server-v1/Api3ServerV1OevExtension.sol
  line: 13
  has: /// @title Api3ServerV1 extension for OEV support
  says: the verified source names it an extension of API3's Api3ServerV1
  for:
  - project
- id: airnode-recover
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/api3-server-v1/Api3ServerV1OevExtension.sol
  lines:
  - 352
  - 362
  has: ).recover(signature) == airnode,
  says: an OEV update of a single beacon requires the data provider's (Airnode's) ECDSA signature
  for:
  - justification
  - what
- id: airnode-recover-set
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/api3-server-v1/Api3ServerV1OevExtension.sol
  lines:
  - 402
  - 412
  has: ).recover(signature) == airnode,
  says: each signed beacon of an OEV beacon set update requires its Airnode's ECDSA signature
  for:
  - what
- id: airnode-beacon
  source: '0x2e787629c3b7545271240a87197108823ce8303b'
  file: contracts/api3-server-v1/Api3ServerV1OevExtension.sol
  line: 343
  has: baseDataFeedId = deriveBeaconId(airnode, templateId);
  says: the Airnode address is part of the beacon id, so a new Airnode key means a new beacon
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e787629, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/what-happens: the card names only the auctioneer key; the contract also trusts Airnode
    keys (each signed datum must recover the airnode in the beacon ID, lines 343-363 and 401-413), which a role
    grant cannot replace; the card should add that an Airnode taking code stops its OEV feed updates until the feed
    is re-pointed to a new Airnode''s beacon, and tell Airnode operators to move to a new key first (the card was
    edited after this answer)'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Api3 OEV extension: bids need an ECDSA signature by an auctioneer-role key (manager, owned by
    a Safe, can grant a new one); OEV feed updates also recover Airnode signatures, whose address is part of the
    beacon id. PQ-17 INFORMATIONAL. Correction by the reader: the refuter objected that the card named only the
    auctioneer key; I added the Airnode signatures to What happens, the title, justification and action, with source
    checks of lines 343, 352-362 and 402-412, and removed the ruled-out line that excluded them.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show payOevBid recovers with ECDSA and requires the auctioneer role, which the Safe-owned manager administers; OEV updates recover Airnode signatures and the Airnode address is part of the beacon id. Replays back the break with signer code and the 7702 case. PQ-17 INFORMATIONAL fits. The trace was refused by the gateway; the replay record covers it."
  claims: "42b2063172cda8f6aa72ab00e9244b43c8c0741a50b2331a5d7923806d201b5c"
related: []
---

## What happens

This contract sells the right to update a dApp's API3 price feeds. A bid needs an ECDSA signature from a key with the auctioneer role, and OEV feed updates check the data providers' (Airnodes') signatures. If either account takes real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [payOevBid](https://etherscan.io/address/0x2e787629c3b7545271240a87197108823ce8303b#code) recovers the signature with ECDSA and requires the auctioneer role in API3's access registry.
- [A real bid payment](https://etherscan.io/tx/0x3e19b144867a587a1f896f6f86c42b333dfe7eec46ef4ac2977fa7049d7d5560) succeeds under the change but reverts once the auctioneer's account has real code.
- The [manager](https://etherscan.io/address/0x81bc85f329cdb28936fbb239f734ae495121f9a6), owned by a Safe, holds the admin role that grants and revokes the auctioneer role.

## Reviewer notes

### Mechanism

payOevBid (lines 126-189) hashes chain id, dApp id, sender, bid amount and cut-off, recovers the signer with OpenZeppelin ECDSA.recover (Solidity ecrecover, all gas forwarded) and requires IAccessControlRegistry(accessControlRegistry).hasRole(auctioneerRole, signer) (lines 143-160). On success it records the sender as the dApp's updater and takes the bid through a callback. auctioneerRole is derived under this contract's adminRole; in the registry (0xcd7d...1730) getRoleAdmin(auctioneerRole) is adminRole, and the manager 0x81bc...f9a6 holds adminRole, so through OpenZeppelin grantRole/revokeRole (AccessControl.sol lines 144, 159) it can add a new auctioneer key and remove the old one. The manager is an OwnableCallForwarder whose owner is the Safe 0x2aae...c9e8. The key seen signing, 0xd09e...88a7, holds the role at the block and has no code and nonce 0. In the replayed transaction a searcher contract (0x41e8...732e) calls payOevBid and then updates the OEV feed; PaidOevBid names 0xd09e...88a7 as auctioneer. OEV feed updates (updateDappOevDataFeed) also recover each signed datum with ECDSA and require the Airnode address named in it (lines 352-362, 402-412); that address is part of the beacon id (line 343), so an Airnode that moves its account to real code stops updating these OEV feeds until the feed uses a beacon of a new key. Added by the reader after the refuter's objection.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the auctioneer: payOevBid only compares the recovered address with hasRole (lines 143-160); the source has no isValidSignature call.
- Ruled out: a direct path: no function records a paid bid without the auctioneer's signature; updateDappOevDataFeed needs the sender to be the last paid bid's updater (lines 211-215).
- Ruled out: breaking by itself: the replay of 0x3e19...5560 succeeds under EIP-8151 alone; recovery uses Solidity's ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: other copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: auctioneerRole is administered by the manager (a Safe-owned OwnableCallForwarder), grantRole/revokeRole already confirmed; the mechanical pass's probed call was the signed business function, not the setter. Holds.
