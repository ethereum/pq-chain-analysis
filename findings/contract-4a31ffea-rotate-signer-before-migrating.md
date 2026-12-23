---
id: contract-4a31ffea-rotate-signer-before-migrating
format: 2
title: An oracle's round advance stops if one selected relayer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the owners pair can replace the selected keys through the authority it owns.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  code: bytecode
  code_url: https://etherscan.io/address/0x4a31ffeac276cc5e508cac0568d932d398c4dd84#code
  proxy_of: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3fc31610b366995707b7d574008e1a966e6fb0f7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any selected relayer key whose account will take real code before it does, through the authority's
  selection.
evidence_level: executed
checks:
- id: impl-slot
  storage: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  says: 'the proxy''s EIP-1967 implementation slot holds 0xeb2accda06c1ea8e1baa53d01c5dc9584581c239: the code that
    runs is that implementation''s'
  for:
  - notes
- id: impl-code
  code: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  is: contract
  bytes: 20355
  says: the implementation is a contract of 20,355 bytes with no verified source anywhere
  for:
  - notes
- id: sig-selector
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0xe648dd1a'
  says: the runtime code contains the selector 0xe648dd1a of the batch signature-verification entry the row was
    filed for
  for:
  - evidence-1
  - what
- id: latest-round-selector
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x6f31dd98'
  says: the runtime code contains the selector of latest_round(), which the code calls on the contract it keeps
    in storage slot 7
  for:
  - notes
- id: str-not-contain
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x3737ba1031b7b73a30b4b7'
  says: the runtime code contains the revert text 'not contain', beside a loop that compares recovered addresses
    with a stored list
  for:
  - notes
- id: str-relayers-sort
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x1c995b185e595c9cc81cdbdc9d'
  says: the runtime code contains the revert text 'relayers sort'
  for:
  - evidence-1
- id: str-latest-round
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x1b185d195cdd081c9bdd5b99'
  says: the runtime code contains the revert text 'latest round'
  for:
  - notes
- id: str-round-up-recover
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x3937bab732103ab8103932b1b7bb32b9'
  says: the runtime code contains the revert text 'round up recover'
  for:
  - notes
- id: gas-forwarded
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x5afa'
  says: the runtime code contains staticcalls that forward all remaining gas (the GAS, STATICCALL byte pair)
  for:
  - notes
- id: no-fixed-3000
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x610bb85afa'
  absent: true
  says: no staticcall in the runtime code passes a fixed 3,000 gas, so the recoveries are not a fixed-gas finding
  for:
  - what
- id: no-erc1271
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 interface selector 0x1626ba7e appears nowhere in the runtime code, so an account with code
    is not asked through it
  for:
  - what
- id: authority-getter
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  fn: authority()(address)
  is: '0xadcaa90cabdc730855064d5b0f5242c16a9b7e10'
  says: the implementation's authority() returns 0xadcaa90cabdc730855064d5b0f5242c16a9b7e10, an access-control contract
  for:
  - evidence-3
- id: authority-round
  call: '0xadcaa90cabdc730855064d5b0f5242c16a9b7e10'
  fn: latest_round()(uint256)
  is: 2805
  says: the authority round counter is 2,805 at the block, so the system is configured and has advanced rounds
  for:
  - notes
- id: initialized
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  data: '0xe1c7392a'
  reverts_with: contract is already initialized
  says: 'executed: initialize() reverts ''Initializable: contract is already initialized'', so the implementation
    was initialized and configured'
  for:
  - notes
- id: reg-owner-eoa-ok
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  fn: registerOwner(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xf98e8601a1eef3bce943f9b002e83db8a0951aa5'
  is: 1
  says: registerOwner passes its 'Only Owner' gate for the owners EOA, so the key set is replaceable by a function
    the owners can call
  for:
  - justification
  - what
- id: reg-owner-zero
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  fn: registerOwner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000000'
  reverts_with: Only Owner
  says: a caller with no owner flag cannot replace the owners list
  for:
  - notes
- id: reg-admin-zero
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  fn: registerAdmin(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000000'
  reverts_with: Only Owner
  says: the admins list is also replaced behind an owner gate, not an admin gate
  for:
  - notes
- id: revoke-admin-vault
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  fn: revokeAdmin(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x2f95c102cc26875406bc689fb01ae382b82aa535'
  reverts_with: Only Owner
  says: the admins-list member itself cannot revoke, confirming the owners run both lists
  for:
  - notes
- id: owners-list
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  data: '0xa4298ab6'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f98e8601a1eef3bce943f9b002e83db8a0951aa5000000000000000000000000fdf0f03168391f996fa8d1fe6d62f4a41ab42dbc'
  says: 'the stored owners list is exactly the EOA and the contract: the management pair'
  for:
  - notes
- id: admins-list
  call: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  data: '0x8794b69d'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002f95c102cc26875406bc689fb01ae382b82aa535'
  says: the stored admins list is exactly the vault proxy, which vault() also returns
  for:
  - notes
- id: sel-relayer-true
  call: '0xadcaa90cabdc730855064d5b0f5242c16a9b7e10'
  data: '0xf6bdf20200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000006405b1a493f0791ef92d6479c3d40575ea97fe9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'relayer 0x06405b1a...97fe9 is selected for round 2805: the twelve relayers in the round event are the live
    signing set'
  for:
  - action
  - evidence-1
  - what
- id: sel-eoa-false
  call: '0xadcaa90cabdc730855064d5b0f5242c16a9b7e10'
  data: '0xf6bdf202000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f98e8601a1eef3bce943f9b002e83db8a0951aa5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the owners EOA is not among the selected signers: the management pair and the signature set are different
    addresses'
  for:
  - notes
- id: latest-round
  call: '0xadcaa90cabdc730855064d5b0f5242c16a9b7e10'
  fn: latest_round()(uint256)
  is: 2805
  says: the authority's round counter is 2805 at the block, matching the last submitted round
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: logs-batch-events
  logs: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  topic: '0xd1f50abae69cf199b6758e9d7a1cb28f0201cd2f48f1c1a359be45adc985b0eb'
  from: 26432300
  to: 26438999
  min: 1
  says: the batch entry emitted its round event in the days before the pinned block (rounds 2804 and 2805), so the
    signed path was in use
  for:
  - evidence-2
  - what
- id: submit-tx-ok
  tx: '0x91f1376baf04b26ed0e5ff7695b0b5b483082770d1bc2471f30060604dca2ecc'
  to: '0x4a31ffeac276cc5e508cac0568d932d398c4dd84'
  ok: true
  says: the round-2805 submission transaction called this proxy and succeeded; its sender is relayer 0xfA5a1F6079bc27Aa50C96a066dc27f92A58ec5C8
  for:
  - evidence-2
  - what
- id: relayer1-code
  code: '0x06405b1a493f0791ef92d6479c3d40575ea97fe9'
  is: empty
  says: 'the selected relayer is a code-less EOA: a pre-quantum signing key that EIP-8151 would break if its account
    took code'
  for:
  - what
- id: auth-flag-eoa
  storage: '0xadcaa90cabdc730855064d5b0f5242c16a9b7e10'
  slot: '0x4e21f7acd7e279694414454a8cc9de97b2540ae57b5e25d54fcdf4e966b605b5'
  is: '0x000000ff00000000000000000000000000000000000000000000000000000000'
  says: the owners EOA carries the same owner flag byte on the authority, so one key set governs the whole system
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xeb2accda06c1ea8e1baa53d01c5dc9584581c239'
  has: '0x1626ba7e'
  absent: true
  says: 'the ERC-1271 selector is not in the runtime code: no alternative check for an account with code'
  for:
  - notes
- id: "reselect-owner"
  call: "0xadcaa90cabdc730855064d5b0f5242c16a9b7e10"
  data: "0xfa37315c0000000000000000000000000000000000000000000000000000000000000af50000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000100000000000000000000000000000000000000000000000000000000001000020000000000000000000000000000000000000000000000000000000000100003000000000000000000000000000000000000000000000000000000000010000400000000000000000000000000000000000000000000000000000000001000050000000000000000000000000000000000000000000000000000000000100006000000000000000000000000000000000000000000000000000000000010000700000000000000000000000000000000000000000000000000000000001000080000000000000000000000000000000000000000000000000000000000100009000000000000000000000000000000000000000000000000000000000010000a000000000000000000000000000000000000000000000000000000000010000b"
  from: "0xf98e8601a1eef3bce943f9b002e83db8a0951aa5"
  is: "0x"
  says: "an owner's plain call replaces round 2805's selected relayers"
  for:
  - action
  - justification
  - notes
  - what
- id: "reselect-other"
  call: "0xadcaa90cabdc730855064d5b0f5242c16a9b7e10"
  data: "0xfa37315c0000000000000000000000000000000000000000000000000000000000000af50000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000100000000000000000000000000000000000000000000000000000000001000020000000000000000000000000000000000000000000000000000000000100003000000000000000000000000000000000000000000000000000000000010000400000000000000000000000000000000000000000000000000000000001000050000000000000000000000000000000000000000000000000000000000100006000000000000000000000000000000000000000000000000000000000010000700000000000000000000000000000000000000000000000000000000001000080000000000000000000000000000000000000000000000000000000000100009000000000000000000000000000000000000000000000000000000000010000a000000000000000000000000000000000000000000000000000000000010000b"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Only Owner"
  says: "the same call from another account reverts"
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a31ffea, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: question-1 (which function replaces the lists, which role): settleable - registerOwner/revokeOwner
    replace get_owners() and registerAdmin/revokeAdmin replace get_admins(), all four gated ''Only Owner''; executed
    calls from either owners member pass and from the admins member or the zero address they revert; the pending
    lists are empty.; question-2 (who sends 0xe648dd1a): settleable - the entry advances a round and the round transactions
    are sent by the selected relayers themselves (round 2805 was  (the card was edited after this answer)'
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A price-oracle round verifier behind an EIP-1967 proxy (implementation unverified): one call carries
    one signature from each of the twelve relayer keys the authority selects per round, and the entry requires the
    recovered set to equal the current selection, so one migrated key fails the whole round advance. PQ-17, INFORMATIONAL:
    a migration notice. The author answered question (five points it could not settle from bytecode); the refuter
    settled all five with executed checks — the owners pair (which owns the authority) replaces keys behind an Only
    Owner gate, the submissions are sent by the selected relayers themselves (round 2805, 18 blocks before the pin),
    and the ERC-1271 selector is absent. Per patterns.md PQ-17''s owner rulings I filed the card with no unfixed
    reason: the key set is operator-replaceable through the authority the owners pair governs, so nothing is lost
    for good, and the refuter''s third-party reading is recorded here as the dissent. The reader corrected the draft
    into the card from the refuter''s facts and checks; the model check accepted. The card is a candidate: the implementation
    has no verified source.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the refuter's settled facts hold on the node: the batch entry recovers one signature per selected relayer against the authority's current selection, round 2805 was submitted by a selected relayer 18 blocks before the pin, one migrated key fails the whole advance, the owners pair carries the owner flag on the authority and its registerOwner passes the Only Owner gate, so the replacement path supports the covered reading with no unfixed"
  claims: "430f6e62dc466accb4856289777d205d6ec6ff2d1aafd14ccdd299ecf73a29f5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: an owner's plain call to 0xfa37315c replaces the round's selected relayers (run at the block; a stranger reverts), so the card stays covered"
  claims: "92878517a7fbee0cce9d00996869be4414cbcc146f508f6c702b9267308417ec"
related: []
---

## What happens

A price oracle advances its round when one call carries one signature from each of twelve selected relayer keys; a relayer sends the call. If one selected key's account takes real code, the recovery fails and round advances stop until the owners pair replaces the selection.

## Evidence

- The [verifier](https://etherscan.io/address/0x4a31ffeac276cc5e508cac0568d932d398c4dd84#code) recovers one signature per selected relayer and requires the set to match the round's selection.
- A [round submission](https://etherscan.io/tx/0x91f1376baf04b26ed0e5ff7695b0b5b483082770d1bc2471f30060604dca2ecc) from a selected relayer succeeded 18 blocks before the pinned one.
- The [authority](https://etherscan.io/address/0xadcaa90cabdc730855064d5b0f5242c16a9b7e10#code) holds the round counter and the relayer selection; the owners pair owns both it and this verifier.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation (20,355 bytes, unverified) carries the batch entry 0xe648dd1a, which reads the round's selected relayers from the access-control authority in slot 7 (0xadcaa90cabdc730855064d5b0f5242c16a9b7e10), staticcalls the precompile with all remaining gas for each signature, and requires the recovered set to equal the selected set (the 'relayers sort', 'not contain' and 'round up recover' reverts). A submission carries exactly one signature per selected relayer; round 2805 was submitted 18 blocks before the pinned block by relayer 0xfA5a1F6079bc27Aa50C96a066dc27f92A58ec5C8, one of the twelve. One migrated key therefore fails the whole round advance. The authority's selection is governed by the owners pair (get_owners(): the EOA 0xf98e8601a1eef3bce943f9b002e83db8a0951aa5 and the contract 0xfdf0f03168391f996fa8d1fe6d62f4a41ab42dbc), which carries the same owner flag on the authority; an owner's call to 0xfa37315c(round, addresses) replaces the round's selected relayers with no signature: run at the block, the new keys read as selected and the old ones do not. registerOwner/revokeOwner replace only the management lists. The runtime code has no ERC-1271 selector and no fixed-gas staticcall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing account with code: the selector appears nowhere in the runtime code.
- Ruled out: a gas amount fixed in the code: every recovery staticcall forwards all remaining gas.
- Ruled out: the stored owner and admin lists being the signing keys: the twelve keys are the authority's per-round selection; the owners pair and the vault are management, not signers.
- Ruled out: the path being closed or idle: round events were emitted through rounds 2804 and 2805, and round 2805 was submitted 18 blocks before the pinned block.
- Ruled out: this address not being in use: the round submission transaction called this proxy and succeeded.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: the owner's direct replacement of the selected relayers run and added as checks (#4903).
