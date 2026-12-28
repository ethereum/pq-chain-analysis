---
id: contract-5bf75ada-drand-round
format: 2
title: UGPWinners raffles pick winners from drand rounds a key holder foresees
status: candidate
severity: MEDIUM
justification: "A drand key holder knows each draw before tickets close and buys the winners; the round source is fixed in code."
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

draw(id, signature) (UGPWinners.sol 494-520) requires the raffle closed, verifies the signature for round _roundOf (the round at its end plus DRAW_DELAY, line 600) with DRAND, then seeds _pick with keccak256 of the signature, chain, address and id, and delivers each prize NFT to a winning ticket's buyer; the creator gets the ticket money less the fee. BLS signatures are unique: a drand key holder cannot choose a round, but it knows the round's signature in advance, so it can compute the winning tickets for each sold count and buy them before sales close. DRAND is immutable, and the owner's powers (source 45-48) do not touch draws. No raffle or auction is open at the block, and the account holds no ETH.

### Checks

- eth_getCode at block 26,731,353: 23 bytes (an EIP-7702 delegation to 0x59ad410823197b040ac5b3532d42b54337097185)
- the delegate 0x59ad410823197b040ac5b3532d42b54337097185 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() at block 26,731,353: 0x9f91f1a97c628814d3490f2e22036c3c1a90c3fc
- Sourcify and Routescan for 0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9: not verified
- Sourcify for 0x59ad410823197b040ac5b3532d42b54337097185: verified, name UGPWinners
- value at block 26,731,353: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26731353.
- 2026-12-28: filed for #6226; delegated to UGPWinners at block 26,727,729, one block after the code was created.
- 2026-12-28: the delegation question restated as not established, from the reading on #6249.

### Questions

- Who can change the delegation is not established. The source says this account has no private key; its authorization in transaction 0xab629b9f51be1fb77434bea0d8ec811cf63fc12ee0fafda77132be6fae769aa6 (block 26,727,729) has nonce 0, and nothing in it proves that no one holds the key. If someone does, they can delegate to other code, so whether it is upgradeable is open.
- MEDIUM follows the drand consumer cards, where the fix is raffles moving elsewhere. Entrants of a raffle that is already open cannot leave it before the draw; does that make it CRITICAL?
