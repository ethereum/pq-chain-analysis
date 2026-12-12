---
id: m4arena-afbfd4e7-sender-gas-limits
format: 2
title: Arena fight disputes sent with a tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real dispute runs out of gas at its sender's limit under EIP-8151; a higher gas limit is a simple
  fix.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  name: M4Arena
  code: verified
  code_url: https://etherscan.io/address/0xafbfd4e71045a12ee032848d9f965efc16a7d2af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbeed5427b0e728ac7efaad279c51d511472f9ee2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Re-estimate the gas limit of arena transactions that carry signed turns under EIP-8151, and leave a margin.
evidence_level: executed
checks:
- id: settle-replays
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 264
  - 270
  has: FightRules.State memory st = _replay(id, f, turns);
  says: settle checks the signed turns through _replay and pays the result
  for:
  - action
  - what
- id: dispute-replays
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 275
  - 297
  has: FightRules.State memory st = _replay(id, f, turns);
  says: dispute checks the signed turns through _replay
  for:
  - action
  - evidence-1
  - what
- id: turn-sigs
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 488
  - 489
  has: if (!_signedBy(digest, x.sigA, f.keyA)) revert BadSignature(t, 0); if (!_signedBy(digest, x.sigB, f.keyB))
    revert BadSignature(t, 1);
  says: each turn reverts unless both browser keys signed it
  for:
  - evidence-1
  - what
- id: signedby
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  lines:
  - 497
  - 500
  has: (address who, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, sig);
  says: the key is recovered with ECDSA and compared with the stored key
  for:
  - evidence-1
  - what
- id: all-gas
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which forwards all remaining gas; no gas amount is fixed in code
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: paused()(bool)
  is: false
  says: new challenges and accepts are not paused
  for:
  - what
- id: count
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: fightCount()(uint256)
  is: 6
  says: six fights exist
  for:
  - what
- id: fight1
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: fights(uint256)(address,uint96,address,uint16,uint16,uint8,uint8,address,uint40,uint40,address,address,uint160)
  args:
  - 1
  is:
  - '0xd12bf4c31b4ae8de5a89d0cdd05a1a5014560569'
  - '500000000000000000000'
  - '0x65db3ffcf5f4da01095302b5418a6f12173658f2'
  - 702
  - 372
  - 4
  - 0
  - '0xc4cd3d4cf80f482fcf1198504d76464fb960ceae'
  - 1794265583
  - 1794262343
  - '0xbaf909a7b85fb935c3d88c1cb8735d3aabad422c'
  - '0x0000000000000000000000000000000000000000'
  - '959345832372954816452116332406228614452282111'
  says: fight 1 is Done (status 4)
  for:
  - what
- id: fight2
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: fights(uint256)(address,uint96,address,uint16,uint16,uint8,uint8,address,uint40,uint40,address,address,uint160)
  args:
  - 2
  is:
  - '0xd12bf4c31b4ae8de5a89d0cdd05a1a5014560569'
  - '500000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 758
  - 0
  - 1
  - 0
  - '0x9dd32259de58122e5298dc5475774890e566ca02'
  - 1794350279
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '1826348138126341112279'
  says: fight 2 is an open challenge (status 1) whose 500 SPORE entry belongs to player 0xd12b...0569, lapsed on
    2026-11-10
  for:
  - what
  - whose
- id: fight3
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: fights(uint256)(address,uint96,address,uint16,uint16,uint8,uint8,address,uint40,uint40,address,address,uint160)
  args:
  - 3
  is:
  - '0x36b3bea0ac8431ce54f48cb81eb05001c143466a'
  - '200000000000000000000'
  - '0xd12bf4c31b4ae8de5a89d0cdd05a1a5014560569'
  - 725
  - 879
  - 4
  - 1
  - '0xb1b5a7513402b69956de1ec5024adf2f9953a9f5'
  - 1794489359
  - 1794404963
  - '0xcc0975d508fd1d1b08856e8573a828b53531ead1'
  - '0x0000000000000000000000000000000000000000'
  - '89267976543536577389767525116279338283238555'
  says: fight 3, the one the failing dispute was about, is Done; its keys are 0xb1b5...a9f5 and 0xcc09...ead1
  for:
  - what
- id: fight4
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: fights(uint256)(address,uint96,address,uint16,uint16,uint8,uint8,address,uint40,uint40,address,address,uint160)
  args:
  - 4
  is:
  - '0xbeed5427b0e728ac7efaad279c51d511472f9ee2'
  - '200000000000000000000'
  - '0x36b3bea0ac8431ce54f48cb81eb05001c143466a'
  - 864
  - 319
  - 4
  - 0
  - '0x24a96c906c9a75f15fb7274dd5ac6cabbc9946db'
  - 1794406871
  - 1794403391
  - '0xf7e4a8371fa0791194dc010083254528dc4ae5d4'
  - '0x0000000000000000000000000000000000000000'
  - '2029539659265118435424959989250040695147528639'
  says: fight 4 is Done
  for:
  - what
- id: fight5
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: fights(uint256)(address,uint96,address,uint16,uint16,uint8,uint8,address,uint40,uint40,address,address,uint160)
  args:
  - 5
  is:
  - '0x9235d4e609e6b5faec86a96512b248c1d062bd0c'
  - '500000000000000000000'
  - '0xd12bf4c31b4ae8de5a89d0cdd05a1a5014560569'
  - 596
  - 679
  - 4
  - 1
  - '0xb229990853b85828fccfa48b9782ec1b0ad0783a'
  - 1794434855
  - 1794431363
  - '0x5192f0127b29aa06dc67054175a747fd35cc7a54'
  - '0x0000000000000000000000000000000000000000'
  - '1695029502186198824202526703771046417330799824'
  says: fight 5 is Done
  for:
  - what
- id: fight6
  call: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  fn: fights(uint256)(address,uint96,address,uint16,uint16,uint8,uint8,address,uint40,uint40,address,address,uint160)
  args:
  - 6
  is:
  - '0x9235d4e609e6b5faec86a96512b248c1d062bd0c'
  - '500000000000000000000'
  - '0xd12bf4c31b4ae8de5a89d0cdd05a1a5014560569'
  - 596
  - 702
  - 4
  - 0
  - '0xc22d548299f21b61ab61129780d4b3244dee2445'
  - 1794435191
  - 1794431723
  - '0x9dcbfad92be1407013492339d6e58f27eea615e4'
  - '0x0000000000000000000000000000000000000000'
  - '959059993829467132101137263329747407008367824'
  says: fight 6 is Done
  for:
  - what
- id: held
  call: '0x34fee42698a94c7c6aa5ff674dcc26655ee9990c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  is: '500000000000000000000'
  says: the arena holds 500 SPORE, the amount of fight 2's open entry
  for:
  - whose
- id: entry-in
  source: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  file: src/M4Arena.sol
  line: 221
  has: spore.safeTransferFrom(msg.sender, address(this), entry);
  says: a challenge's entry is the player's own SPORE, held here
  for:
  - whose
- id: keys-empty-a
  code: '0xb1b5a7513402b69956de1ec5024adf2f9953a9f5'
  is: empty
  says: fight 3's key A has no code
  for:
  - justification
  - what
- id: keys-empty-b
  code: '0xcc0975d508fd1d1b08856e8573a828b53531ead1'
  is: empty
  says: fight 3's key B has no code
  for:
  - justification
  - what
- id: tight-tx
  tx: '0x1adf656dcf91d3160fc76e0857f2f3de122c244935a54212e3e49c98d2b2dac9'
  to: '0xafbfd4e71045a12ee032848d9f965efc16a7d2af'
  ok: true
  says: a real dispute to this address that succeeded
  for:
  - evidence-2
  - what
- id: tight-today
  replay: '0x1adf656dcf91d3160fc76e0857f2f3de122c244935a54212e3e49c98d2b2dac9'
  run: today
  ok: true
  says: the replay reproduces the dispute's success under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: tight-8151
  replay: '0x1adf656dcf91d3160fc76e0857f2f3de122c244935a54212e3e49c98d2b2dac9'
  run: eip8151
  ok: false
  says: under EIP-8151 the same dispute with its own gas limit fails
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-afbfd4e7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: M4Arena dispute 0x1adf656d out of gas at its own limit under EIP-8151 (2,491 spare < 6,200); recovery
    gets all gas; candidate until a more-gas replay; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Arena fight disputes sent with a tight gas limit run out of gas under EIP-8151: all 18 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card"
  claims: "7a3a6f9850c36599ef9b457ec76ec032d1844cba2c886baf48b406caa9664b9f"
related: []
---

## What happens

Players settle or dispute SPORE battles here with turns both players' browser keys signed, each checked with ECDSA; no fight is under way and new challenges are open. Each check costs more under EIP-8151, so a real dispute sent with almost no gas margin runs out of gas.

## Evidence

- [dispute](https://etherscan.io/address/0xafbfd4e71045a12ee032848d9f965efc16a7d2af#code) replays the signed turns and reverts unless each side's browser key signed each turn.
- [A real dispute](https://etherscan.io/tx/0x1adf656dcf91d3160fc76e0857f2f3de122c244935a54212e3e49c98d2b2dac9) succeeds today and runs out of gas when replayed under EIP-8151 with its own gas limit.

## Reviewer notes

### Mechanism

dispute (M4Arena.sol lines 275-297) and settle (lines 264-270) call _replay (lines 477-492), which for each signed turn recovers sigA and sigB with ECDSA.tryRecover and reverts unless they equal the fight's keyA and keyB (lines 488-489, _signedBy lines 497-500). OpenZeppelin's tryRecover uses Solidity's ecrecover (ECDSA.sol line 148), which forwards all remaining gas, so the contract fixes no gas amount and the higher price is paid out of the transaction's own gas. Transaction 0x1adf656d... (block 26,392,320) is player B's dispute of fight 3 with one signed turn, so two recoveries, of keys 0xb1b5...a9f5 and 0xcc09...ead1, neither the sender nor the contract, with an empty access list, so both are cold. Its gas limit is 169,283 and its receipt used 166,792, leaving 2,491. Fits test: gas used plus refund (unmeasured, at least 0) plus 2 x 3,100 is at least 172,992, above the 169,283 limit, so the limit alone explains the revert; even one cold recovery (3,100) exceeds the 2,491 spare. The study's replay under EIP-8151 fails with OutOfGasError at 169,283 gas used, the whole limit. State at the block: paused() is false and entries of 200 and 500 SPORE are allowed, so challenges can open; fights 1 and 3-6 are Done and fight 2 is an open challenge that lapsed on 2026-11-10, which anyone can cancel without a signature (lines 248-257). The pause flag (lines 71, 205, 229) gates only challenge and accept, never dispute or settle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: Solidity's ecrecover forwards gas() to the precompile (ECDSA.sol line 148), so this is not a fixed-gas finding.
- Ruled out: a revert caused by signer code: both recovered keys of 0x1adf656d... have no code at the block, and the replay's error is OutOfGasError.
- Ruled out: gas not explaining the revert: gas used 166,792 plus a refund of at least 0 plus 2 x 3,100 for two cold recoveries is at least 172,992, above the 169,283 limit, so it does not fit.
- Ruled out: a closed path: dispute and settle are not gated by the pause flag, paused() is false, and challenge and accept are open, so new fights reach the signed path.
- Ruled out: a separate migration notice on the same contract: a player whose browser key moves to real code can no longer have turns, lockCommit seals or proveCheat signatures counted; that is a notice for the reader to link, not folded here.
- Ruled out: copies: the dossier lists none; this card covers this address only. The 500 SPORE it holds is fight 2's open entry, unpriced, so value.usd is 0.

### Questions

- No replay of 0x1adf656dcf91d3160fc76e0857f2f3de122c244935a54212e3e49c98d2b2dac9 with more gas (eip8151_more_gas) is on record; that a higher limit fixes it rests on the recovery forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
