---
id: shipparts-da98cf8b-rotate-signer-before-migrating
format: 2
title: ShipParts claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the claim signer's account takes real code; claims then revert until the admin Safe sets
  a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  name: ShipParts
  code: verified
  code_url: https://etherscan.io/address/0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e#code
  proxy_of: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have admin Safe 0xac40822f set a new signer with setSigner before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: claim
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: contracts/contracts-upgradeable/ShipParts.sol
  line: 83
  has: if (!_verify(msg.sender, nonce, partIds, partAmounts, signature))
  says: claimParts reverts unless the caller's claim signature verifies
  for:
  - evidence-1
  - what
- id: verify
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: contracts/contracts-upgradeable/ShipParts.sol
  lines:
  - 103
  - 115
  has: signer ==
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: contracts/contracts-upgradeable/ShipParts.sol
  line: 114
  has: .recover(signature);
  says: the claim signature is recovered with ECDSA
  for:
  - what
- id: mint
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: contracts/contracts-upgradeable/ShipParts.sol
  line: 100
  has: _mintBatch(msg.sender, partIds, partAmounts, "");
  says: a valid claim mints the parts to the caller
  for:
  - what
  - whose
- id: zerosig
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 142
  has: if (signer == address(0))
  says: a recovery that yields no address is an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: recover reverts instead of returning zero
  for:
  - justification
  - what
- id: setsigner
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: contracts/contracts-upgradeable/ShipParts.sol
  lines:
  - 121
  - 125
  has: function setSigner(
  says: setSigner replaces the signer, and only the admin role may call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  file: contracts/contracts-upgradeable/ShipParts.sol
  lines:
  - 227
  - 229
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: the same admin role authorises upgrades of the implementation
  for:
  - notes
- id: signer
  storage: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  slot: '0x1c5'
  is: '0x000000000000000000000000155e46665a89f8282dbbea3daf5b4236250bdcdf'
  says: the signer slot holds the claim key 0x155e...bdcdf at the block
  for:
  - what
- id: sigslot
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  from: '0xb8899abad139b3d6d99def6d7d864e3aa3ee4753'
  data: '0x88d173ad0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000413fd03bf937b4e589cc4e514d5c6024181b82d3d60946b7cd00f8779ecd2502d6487c8fd014953e0f15e2e8bd87c1835f7d60d26f204b3c00073f9868fd4e536f1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000001c5': '0x000000000000000000000000b8899abad139b3d6d99def6d7d864e3aa3ee4753'
  is: 0x
  says: a claim signed by the key put in slot 453 passes, so slot 453 is the signer
  for:
  - what
- id: sigrevert
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  from: '0xb8899abad139b3d6d99def6d7d864e3aa3ee4753'
  data: '0x88d173ad0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000413fd03bf937b4e589cc4e514d5c6024181b82d3d60946b7cd00f8779ecd2502d6487c8fd014953e0f15e2e8bd87c1835f7d60d26f204b3c00073f9868fd4e536f1c00000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the same claim reverts without the override, so slot 453 decides
  for:
  - notes
- id: baseuri
  storage: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  slot: '0x1c4'
  is: '0x68747470733a2f2f6170692e6c6f746d2e67672f736869702d70617274732f3e'
  says: slot 452 holds the base URI that uri() appends the id to
  for:
  - notes
- id: uri
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  fn: uri(uint256)(string)
  args:
  - 0
  is: https://api.lotm.gg/ship-parts/0
  says: uri(0) returns the stored base URI with the id appended
  for:
  - notes
- id: tvslot
  storage: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  slot: '0x1c6'
  is: '0x000000000000000000000000721c008fdff27bf06e7e123956e2fe03b63342e3'
  says: slot 454 holds the transfer validator
  for:
  - notes
- id: tvcall
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  fn: getTransferValidator()(address)
  is: '0x721c008fdff27bf06e7e123956e2fe03b63342e3'
  says: getTransferValidator returns slot 454, which fixes the layout
  for:
  - notes
- id: setok
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  is: 0x
  says: the admin Safe can replace the signer with setSigner
  for:
  - action
  - what
- id: setno
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'AccessControl: account'
  says: an address without the admin role cannot replace the signer
  for:
  - notes
- id: admincount
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the admin role has one member
  for:
  - notes
- id: admin
  call: '0xda98cf8b3c6c4e05d568e6d38752cb6097414ab0'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  says: the admin role's only member is the Safe 0xac40822f
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: safethr
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: getThreshold()(uint256)
  is: '3'
  says: the admin Safe needs three owner signatures
  for:
  - evidence-2
- id: safever
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe 1.4.1
  for:
  - notes
- id: safeowners
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: getOwners()(address[])
  is:
  - '0xe2d8761a2a87b06413e39d08c31b683cdd4df4a4'
  - '0x14f0830a439a77b9c09f6598bb28679fc7a754de'
  - '0x1282264fdcd0d0e48522a4270758f92f3bd904f0'
  - '0x6cb6589a5d89e58df977814cd40732a3ac467eb3'
  says: the admin Safe has four owners
  for:
  - notes
- id: no1271
  bytecode: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 signature check
  for:
  - notes
- id: signercode
  code: '0x155e46665a89f8282dbbea3daf5b4236250bdcdf'
  is: empty
  says: the claim signer has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x155e46665a89f8282dbbea3daf5b4236250bdcdf'
  is: '0'
  says: the claim signer has never sent a transaction
  for:
  - notes
- id: selclaim
  selector: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  fn: claimParts(uint256,uint256[],uint256[],bytes)
  says: claimParts is in the implementation's runtime code
  for:
  - notes
- id: selsigner
  selector: '0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e'
  fn: setSigner(address)
  says: setSigner is in the implementation's runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-da98cf8b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShipParts, a 708-byte proxy at 0xda98cf8b of implementation 0x4ec543b0 with verified source: a claim
    mints parts only when ECDSA recovers the stored signer 0x155e (no code, nonce 0), which setSigner replaces,
    so the key must be rotated before its account takes real code. Slot 453 is the signer, proved by stubbing slot
    0x1c5 with the caller and watching the same claim pass, and by the source''s __gap fields giving 451 inherited
    slots. setSigner is onlyRole(DEFAULT_ADMIN_ROLE), whose only member is the 3-of-4 Safe 0xac40822f (four EOA
    owners): a call from it succeeds, from 0xbeef it reverts, and the same role authorises UUPS upgrades. No ERC-1271
    selector or isValidSignature exists, the only _mintBatch is inside _claimParts after _verify, and no fixed gas
    amount is on the path. project left empty because the source names no team. The dossier had no activity data,
    so the card claims nothing about recency. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim mints only when ECDSA recovers the stored signer, proved by stubbing slot 453, and setSigner is the admin Safe's alone with no ERC-1271 or second mint path."
  claims: "a3eaa4c1a22f6f164a482e555138bf8aee94041f4c9cd48f3281710c8216d83e"
related: []
---

## What happens

ShipParts mints parts to a caller only with a claim signed by one stored signer key, checked with ECDSA. That key is set and has no code, so a claim signed by it still passes. If its account takes real code, claims revert until the admin Safe replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [claimParts](https://etherscan.io/address/0x4ec543b054afcd6fb6335c3ee2514284b8ebcb5e#code) mints only when ECDSA recovers the stored signer; setSigner, open to the admin role, replaces it.
- The admin role's one member is a [Safe](https://etherscan.io/address/0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40) with threshold 3; the signer has no code.

## Reviewer notes

### Mechanism

The proxy runs ShipParts 1.1.0, upgraded through UUPS. claimParts(nonce, partIds, partAmounts, signature) calls _verify (ShipParts.sol 83 and 103-115): it hashes the caller, nonce, ids and amounts with abi.encodePacked, applies the eth-signed prefix and requires OpenZeppelin ECDSA recover to equal the private signer. The signer sits in slot 453, between baseURI at 452 (the string uri(0) appends the id to) and _transferValidator at 454 (returned by getTransferValidator), so the two getters fix the layout; a claim signed by a test key stubbed into slot 453 passes, and reverts without the stub. A mismatch reverts MismatchedSignature, and recover reverts on a zero result. On success _claimParts sets currentNonce[msg.sender] and mints the parts to the caller. setSigner (121-125) is gated by DEFAULT_ADMIN_ROLE, held by one member, Safe 1.4.1 0xac40822f with threshold 3 of 4 owners; an eth_call of setSigner from it passes, from another address it reverts. The same role authorises upgrades (227-229). At block 26,438,999 the signer is 0x155e46665a89f8282dbbea3daf5b4236250bdcdf, an account with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wrong storage slot: with slot 453 stubbed to a test key, a claim signed by that key passes, and the same claim reverts without the stub, so slot 453 is the signer _verify reads.
- Ruled out: an ERC-1271 route for a signer with real code: the implementation has no 0x1626ba7e selector, and _verify compares only the ECDSA result.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover builtin, which forwards all gas; the dossier lists no replay.
- Ruled out: another way to mint without the signer: _mintBatch is internal and called only from _claimParts, and no role mints.
- Ruled out: a signature another party already acted on: a claim is checked in the same call that mints it, and the admin can void every outstanding claim at any time with setSigner.
- Ruled out: a closed path: claimParts has no deadline or pause; the signer is set at the block, and the admin Safe, a live 3-of-4, can set another.
- Ruled out: the implementation used alone: this address is the initialized proxy, its implementation slot points to ShipParts, and the implementation's constructor disables its own initializers.
- Ruled out: a team name: the verified source's banner spells Yuga Labs in art but carries no author, copyright, contact or repository line, and no call names a team, so project is left empty.
- Ruled out: whose money: the tool reads no ETH and no priced tokens held here; the claim mints new parts to the caller, so no holder balance is at stake in this path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
