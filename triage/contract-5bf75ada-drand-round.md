---
id: contract-5bf75ada-drand-round
format: 2
title: UGPWinners raffles pick winners from drand rounds a key holder foresees
status: candidate
severity: CRITICAL
justification: "A drand key holder buys the winning tickets; an open raffle's check is fixed in code and its buyers can't leave."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-28
block: 26731353
contract:
  address: "0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x59ad410823197b040ac5b3532d42b54337097185#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x9f91f1a97c628814d3490f2e22036c3c1a90c3fc"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Open raffles on a contract whose draw nobody can foresee; this one's drand verifier is fixed in its code."
evidence_level: source
checks:
- id: delegation
  code: "0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9"
  is: delegation
  target: "0x59ad410823197b040ac5b3532d42b54337097185"
  says: the account runs UGPWinners through an EIP-7702 delegation
  for: [what, evidence-2]
- id: draw-verifies
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  line: 498
  has: "if (!DRAND.verify(round, signature)) revert BadSignature();"
  says: a raffle is drawn with the drand signature of its round, checked by the verifier
  for: [what, evidence-1]
- id: draw-seed
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  line: 507
  has: "uint256[] memory tickets = _pick(keccak256(abi.encode(signature, block.chainid, address(this), id)), sold, k);"
  says: the winning tickets follow from that signature alone, given the raffle and the tickets sold
  for: [what, evidence-1, justification]
- id: prizes-delivered
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  line: 514
  has: "for (uint256 i = 0; i < n; i++) _deliver(items[i], i < k ? who[i] : creator);"
  says: each prize NFT goes to the buyer of a winning ticket
  for: [what, justification]
- id: round-after-close
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  line: 600
  has: "return r.round != 0 ? r.round : _roundAt(r.end) + DRAW_DELAY;"
  says: the deciding round is fixed by the raffle's end, so it is known while tickets are on sale
  for: [notes]
- id: drand-immutable
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  line: 168
  has: "IDrandQuicknet public immutable DRAND;"
  says: the round verifier is fixed in the code
  for: [justification, action]
- id: drand-verifier
  call: "0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9"
  fn: "DRAND()(address)"
  is: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  says: the account checks rounds with DrandQuicknet at 0xf7f7…2194, a BLS12-381 check against drand's fixed key
  for: [what, evidence-1]
- id: no-raffles-yet
  call: "0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9"
  fn: "raffleCount()(uint256)"
  is: 0
  says: no raffle has been opened at the block
  for: [notes]
- id: refund-only-failed
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  lines: [533, 535]
  has: "if (r.status != FAILED) revert NotReady();"
  says: a buyer gets a refund only once the raffle has failed
  for: [justification, notes]
- id: fails-only
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  lines: [522, 526]
  has: "Close a raffle that sold fewer tickets than its minimum, or was not drawn for 7 days."
  says: a raffle fails only when too few tickets sold or nobody drew it for seven days
  for: [justification, notes]
- id: pause-new-only
  source: "0x59ad410823197b040ac5b3532d42b54337097185"
  file: UGPWinners.sol
  lines: [844, 845]
  has: "stop NEW listings and deposits. Running ones go on to their end."
  says: the owner's pause doesn't stop a raffle that is open
  for: [justification, notes]
- id: verifier-pairing
  source: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  file: DrandQuicknet.sol
  lines: [92, 95]
  has: "(bool ok, bytes memory out) = PAIRING.staticcall(input);"
  says: "the verifier accepts a round only when the pairing of its signature against drand's key holds"
  for: [what, evidence-1, evidence-2, notes]
- id: verifier-precompile
  source: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  file: DrandQuicknet.sol
  line: 39
  has: "address private constant PAIRING = address(0x0f);"
  says: "that pairing is the BLS12-381 precompile"
  for: [what, evidence-1, evidence-2, notes]
- id: verifier-key
  source: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  file: DrandQuicknet.sol
  line: 53
  has: "bytes private constant PK ="
  says: "drand's key is a constant of the verifier"
  for: [what, justification, action, notes]
- id: no-auctions-yet
  call: "0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9"
  fn: "auctionCount()(uint256)"
  is: 0
  says: "no auction has been opened at the block"
  for: [notes]
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9"]
  is: 0
  says: "the account holds no ETH"
  for: [notes]
sources:
- who: "skylenet:T-01a2be7e-376b-747c-abad-0806d1f6d783, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews: []
related:
- drandquicknet-f7f785d0-drand-beacon
---

## What happens

This account runs UGPWinners NFT raffles through an EIP-7702 delegation. A raffle's winners follow from the drand signature of a round fixed when sales close, checked with BLS12-381. Whoever recovers drand's key knows that signature while tickets are still on sale, and can buy the winning tickets.

## Evidence

- The [verified UGPWinners source](https://etherscan.io/address/0x59ad410823197b040ac5b3532d42b54337097185#code) draws winners from a round's drand signature, checked by a verifier fixed in its code.
- The [account](https://etherscan.io/address/0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9) delegates to that code and checks rounds with [DrandQuicknet](https://etherscan.io/address/0xf7f785d0f234d79c83bded8d624f6cd326182194#code).

## Reviewer notes

### Mechanism

draw(id, signature) (UGPWinners.sol 494-520) requires the raffle closed, verifies the signature for round _roundOf (the round at its end plus DRAW_DELAY, line 600) with DRAND, then seeds _pick with keccak256 of the signature, chain, address and id, and delivers each prize NFT to a winning ticket's buyer; the creator gets the ticket money less the fee. BLS signatures are unique: a drand key holder cannot choose a round, but it knows the round's signature in advance, so it can compute the winning tickets for each sold count and buy them before sales close. DRAND is immutable, and the owner's powers (source 45-48) do not touch draws: a pause stops new raffles only (844-845). A buyer can't leave an open raffle: a refund needs a failed one (533-535), and it fails only when too few tickets sold or no draw came for seven days (522-526). The key holder can bring the draw. So an open raffle has no fix: CRITICAL, as the census ruled on #6268. That new raffles can start elsewhere, and that none is open now, doesn't change the rating. No raffle or auction is open at the block, and the account holds no ETH.

### Checks

- eth_getCode at block 26,731,353: 23 bytes (an EIP-7702 delegation to 0x59ad410823197b040ac5b3532d42b54337097185)
- the delegate 0x59ad410823197b040ac5b3532d42b54337097185 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() at block 26,731,353: 0x9f91f1a97c628814d3490f2e22036c3c1a90c3fc
- Sourcify and Routescan for 0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9: not verified
- Sourcify for 0x59ad410823197b040ac5b3532d42b54337097185: verified, name UGPWinners
- value at block 26,731,353: 0.00 ETH + 0 priced tokens = $0
- Not established: who can change the delegation. The source says the account has no private key; its authorization in transaction 0xab629b9f51be1fb77434bea0d8ec811cf63fc12ee0fafda77132be6fae769aa6 (block 26,727,729) has nonce 0, which proves neither that nor the opposite. The rating is as if nobody can. If a live key holder is shown, that is an upgrade path, and the card becomes MEDIUM.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26731353.
- 2026-12-28: filed for #6226; delegated to UGPWinners at block 26,727,729, one block after the code was created.
- 2026-12-28: the delegation question restated as not established, from the reading on #6249.
- 2026-12-29: re-rated from MEDIUM to CRITICAL by the census on #6268 (severity steps 1 to 4): buyers in an open raffle can neither leave nor be helped.
- 2026-12-29: checks added for the verifier's curve and key, and that no auction is open and no ETH is held (batch 28, #6034).
