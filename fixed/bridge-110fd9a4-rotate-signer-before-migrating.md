---
id: bridge-110fd9a4-rotate-signer-before-migrating
format: 2
title: Root Network bridge stops verifying if its validators move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless validator accounts take real code; validators can sign in a new set, or the
  owner force one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  name: Bridge
  project: root-network
  code: verified
  code_url: https://etherscan.io/address/0x110fd9a44a056cb418d07f7d9957d0303f0020e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2'
value:
  usd: 10817
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have Root Network validators get a new set signed before a validator account takes real code; the owner
  can force a set.
evidence_level: source
checks:
- id: recover
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  lines:
  - 175
  - 178
  has: digest.recover(proof.v[i], proof.r[i], proof.s[i])
  says: each supplied signature is recovered with ECDSA and must equal the validator at its index
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  line: 167
  has: uint acceptanceTreshold = ((_validators.length * thresholdPercent) /
  says: the signatures needed are a share of the validator set, set by thresholdPercent
  for:
  - evidence-1
  - justification
  - what
- id: pct
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: thresholdPercent()(uint256)
  is: '60'
  says: the share is 60 percent
  for:
  - evidence-1
  - what
- id: update
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  lines:
  - 193
  - 203
  has: function onMessageReceived(address source, bytes calldata message)
  says: a verified message from the pallet installs a new validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: force
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  lines:
  - 244
  - 247
  has: function forceActiveValidatorSet(
  says: the owner can install a new active validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: owner()(address)
  is: '0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2'
  says: the owner of the contract
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2'
  is: empty
  says: the owner is an account with no code, so its calls do not depend on a signature check
  for:
  - action
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  is: '5994400000000000481'
  says: the bridge holds 5.9944 ETH
  for:
  - whose
- id: fees
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: accumulatedMessageFees()(uint256)
  is: '5994400000000000481'
  says: all of it is accumulated message fees
  for:
  - whose
- id: withdraw
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  line: 342
  has: function withdrawMsgFees(address payable _to, uint256 _amount) public onlyOwner {
  says: only the owner withdraws the fees
  for:
  - whose
- id: setid-now
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: activeValidatorSetId()(uint32)
  is: '1334'
  says: the validator set number at this block
  for:
  - evidence-3
- id: setid-then
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: activeValidatorSetId()(uint32)
  is: '1334'
  at: 26000000
  says: the same number at block 26,000,000
  for:
  - evidence-3
- id: team
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  line: 12
  has: /// @author Root Network
  says: the source names Root Network as its author
  for:
  - project
- id: id-25-8m
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: activeValidatorSetId()(uint32)
  is: '1334'
  at: 25809839
  says: the set id was already 1334 before the last traced call
  for:
  - what
- id: id-now
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: activeValidatorSetId()(uint32)
  is: '1334'
  says: and is still 1334 at the pinned block
  for:
  - what
- id: sent-25-8m
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: sentEventId()(uint256)
  is: '29713'
  at: 25809839
  says: outgoing event counter before the last traced call
  for:
  - what
- id: sent-now
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: sentEventId()(uint256)
  is: '29714'
  says: counter at the pinned block, unchanged since block 26,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-110fd9a4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: a new set cannot be ''signed in'' once too many validators stopped counting, since only
    the same stored set can sign it; only the owner''s force works then; evidence-3 / What happens: the bridge looks
    dormant: set id 1334 since before block 25,809,839 and no message since block 25,809,840; the card cites only
    26,000,000 and does not say so (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Root Network bridge (verified): messages need 60 percent of the active validators to sign with ECDSA,
    no ERC-1271; the validators'' addresses are stored only as a digest, so how many are migratable cannot be read;
    owner is a no-code account and forceActiveValidatorSet is the fallback. The refuter objected to ''until a new
    set is signed in'' (a new set is verified by the same stored set, so validators that no longer count cannot
    sign one in; only the owner''s forced set works): I changed the sentence and the justification; and to the missing
    idleness: I added the refuter''s set-id and event-counter checks (unchanged since block 25.8M). whose=operator
    rests on the held ETH equalling accumulatedMessageFees. INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol 175-178 recovers each validator signature, 60% threshold, onlyOwner forceActiveValidatorSet with codeless owner; set id and counter checks pass"
  claims: "b885fcfcc5a97b5573c773127e62a49748be49c9531e34ca488a1b98fdd139c5"
related: []
---

## What happens

The bridge accepts Root Network messages once 60 percent of its validators sign with ECDSA. A validator whose account takes real code stops counting; an EIP-7702 delegation works. If too many do, only the owner can force a new set. Its set id and event counter are unchanged since block 25.8M.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x110fd9a44a056cb418d07f7d9957d0303f0020e4#code) recovers each validator signature with ECDSA and needs 60 percent of the set to sign.
- The [owner](https://etherscan.io/address/0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2) can force a new set with forceActiveValidatorSet; the current validators can also sign one in.
- The [validator set number](https://etherscan.io/address/0x110fd9a44a056cb418d07f7d9957d0303f0020e4#readContract) is 1,334 at block 26,000,000 and at this block: no new set was signed in between.

## Reviewer notes

### Mechanism

_verifyMessage (Bridge.sol, lines 140-189) checks that the supplied validator list hashes to the stored digest of the claimed set, then for each non-omitted signature requires digest.recover(v, r, s) to equal the validator at the same index (OpenZeppelin ECDSA only; no ERC-1271 path). It needs floor(len * thresholdPercent / 100) signatures, 60 at this block. A recovery that returns another address reverts the whole call, so a relayer leaves out the signatures that no longer match. The set is replaced by a message from the pallet address (onMessageReceived, lines 193-204, only via receiveMessage with a valid proof) or by the owner (forceActiveValidatorSet, lines 244-254, msg.sender based, owner is an account with no code). The validators' addresses are not in storage (only a digest), so how many of them are accounts that could move to real code is not read here. The ETH held equals accumulatedMessageFees, which only the owner withdraws.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: _verifyMessage uses ECDSA recover only (lines 175-178).
- Ruled out: a fixed-gas recovery: the code uses OpenZeppelin ECDSA with no gas amount, so no PQ-14 or PQ-18 issue was found.
- Ruled out: a signature held by another party and re-checked later: signatures are fresh proofs per message, not vouchers.
- Ruled out: a direct path for validators: validators have no function of their own; only the owner can force a set, by msg.sender, unaffected by account migration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
