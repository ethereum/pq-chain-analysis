---
id: rifachain-e434f0d4-fixed-signer
format: 2
title: Private raffles stop admitting buyers if their creator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a raffle's creator moves to real code; draws, refunds and prize claims need no signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  name: RifaChain
  code: verified
  code_url: https://etherscan.io/address/0xe434f0d464d442e3b5015f5f0be00e0426184a64#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe813eb2a3081263c9251aa2e1643852e79f3be92'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Let your private raffles end before moving the creating account to real code; that account signs every buyer's
  pass.
evidence_level: source
checks:
- id: join
  source: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  file: contracts/RifaChain.sol
  lines:
  - 618
  - 623
  has: if (signer != raffle.creator) revert InvalidSignature();
  says: a private raffle's join recovers the pass with ECDSA and requires the raffle's creator as signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: creator
  source: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  file: contracts/RifaChain.sol
  lines:
  - 532
  - 534
  has: 'creator: msg.sender,'
  says: createRaffle records its caller as the raffle's creator
  for:
  - action
  - evidence-2
  - what
- id: draw
  source: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  file: contracts/RifaChain.sol
  line: 669
  has: if (msg.sender != raffle.creator && msg.sender != owner() && !(isParticipant && isGracePeriodOver)) revert
    Unauthorized();
  says: requesting the draw checks the caller, not a signature
  for:
  - evidence-2
  - justification
- id: refund
  source: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  file: contracts/RifaChain.sol
  lines:
  - 831
  - 837
  has: uint256 tickets = ticketCounts[_raffleId][msg.sender];
  says: a refund goes to the caller by its tickets, with no signature
  for:
  - evidence-2
  - justification
- id: claim
  source: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  file: contracts/RifaChain.sol
  lines:
  - 936
  - 938
  has: uint256 amount = pendingWinnings[_raffleId][msg.sender];
  says: a prize is paid to the caller by its pending winnings, with no signature
  for:
  - evidence-2
  - justification
- id: count
  call: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  fn: raffleCount()(uint256)
  is: '1'
  says: one raffle has been created at this address
  for:
  - evidence-3
  - what
- id: counter
  source: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  file: contracts/RifaChain.sol
  line: 524
  has: raffleCount++;
  says: createRaffle increments raffleCount once per raffle, so a count of 1 means one raffle
  for:
  - evidence-3
  - what
- id: open-create
  source: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  file: contracts/RifaChain.sol
  lines:
  - 491
  - 506
  has: ) external payable {
  says: 'createRaffle has no owner or pause modifier: anyone can open a new raffle, private or public'
  for:
  - evidence-3
  - what
- id: only-raffle
  call: '0xe434f0d464d442e3b5015f5f0be00e0426184a64'
  fn: raffles(uint256)(uint256,address,string,string,uint256,uint256,uint256,uint256,bool,uint8,address,uint256,address,bool,bool,uint256,bool,uint256,uint256,uint256,bool,bool)
  args:
  - '72809441333233815857962241066423678292473979041567907033666645394750735137326'
  is:
  - '72809441333233815857962241066423678292473979041567907033666645394750735137326'
  - '0xe813eb2a3081263c9251aa2e1643852e79f3be92'
  - 'Genesis Drop: New Year''s Special Edition'
  - Be part of history. This is the inaugural raffle of the RifaChains protocol. To mark the beginning of a new
    era in decentralized gaming, we present the 'Genesis Drop'. Fully transparent, immutable, and verifiable on
    the blockchain. Don't just watch the future—win it.
  - '1765166100'
  - '1767758100'
  - '25'
  - '150'
  - true
  - '1'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '500000'
  - '0xe813eb2a3081263c9251aa2e1643852e79f3be92'
  - false
  - true
  - '57311278441744281224997640043865599147722422609565545416782039728691845605972'
  - true
  - '100000000'
  - '100000000'
  - '15000000'
  - false
  - true
  says: the one raffle is public (isPublic true), inactive, its winners selected, and ended at 1767758100 (2026-01-07)
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e434f0d4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the only raffle was public and ended on 2026-01-07 with winners drawn, so no private
    raffle exists and no creator''s pass is checked today; the card should state this dormancy (the mechanism applies
    only to future private raffles) (the card was edited after this answer)'
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17 INFORMATIONAL): RifaChain private raffles need the creator''s ECDSA
    pass and the creator cannot be replaced. Corrected after a refuter: the card says its one raffle was public
    and ended (dormant), and anyone can open private raffles.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4ac421da35202eab95b86a8ce47ac2f28b8b96f4b40a603da97d9cf301265a52"
related: []
---

## What happens

RifaChain runs raffles; joining a private one needs an ECDSA pass signed by its creator. If the creator's account moves to real code, nobody new can join; an EIP-7702 delegation keeps working. It is dormant: its one raffle was public and has ended. Anyone can still create private ones.

## Evidence

- [joinRaffle](https://etherscan.io/address/0xe434f0d464d442e3b5015f5f0be00e0426184a64#code) recovers a private raffle's pass with ECDSA and reverts unless the signer is the raffle's creator.
- [createRaffle](https://etherscan.io/address/0xe434f0d464d442e3b5015f5f0be00e0426184a64#code) records the caller as creator; drawing winners, refunds and prize claims take no signature.
- [raffles](https://etherscan.io/address/0xe434f0d464d442e3b5015f5f0be00e0426184a64#readContract) shows the one raffle public, inactive and drawn; createRaffle has no owner or pause check.

## Reviewer notes

### Mechanism

joinRaffle (RifaChain.sol, lines 603-656): for a raffle with isPublic false, lines 618-623 hash (raffleId, msg.sender), apply the eth_sign prefix, recover the signer with OpenZeppelin ECDSA.recover and revert InvalidSignature unless it equals raffle.creator. raffle.creator is set to msg.sender in createRaffle (line 534); no function in the source writes it afterwards, and the contract is not a proxy. Public raffles skip the check. requestRandomWinner (663-680), the VRF callback (guarded by the coordinator address, not a signature), cancelRaffle (793-825), withdrawRefund (831-853), withdrawCreatorEarnings (859-882) and claimPrize (936-951) check msg.sender or time only, so buyers already in a raffle keep their draw, refund and prize under EIP-8151. raffleCount is 1 at the block and createRaffle increments it once per raffle (line 524), so one raffle exists: id 7280…7326, read with raffles(), is public (isPublic true), inactive, winners selected, end time 1767758100 (2026-01-07), creator 0xe813…be92 (no code). No creator pass is checked today; createRaffle (491-506) has no owner or pause modifier, so anyone can open a private raffle later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier row's stored key, setKeyHash (line 405), sets the Chainlink VRF gas-lane key hash, not a signer; the only signature check compares with the raffle's creator, which nothing can replace, so the root issue is a fixed signer per raffle, not a rotation.
- Ruled out: an ERC-1271 path for a creator with code: joinRaffle has none (lines 618-623); ECDSA.recover forwards all gas to the precompile, so no gas amount is fixed.
- Ruled out: a direct path: no function lets a creator admit a buyer to a private raffle without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
