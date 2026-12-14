---
id: watchraffle-b4cd9cc6-rotate-signer-before-migrating
format: 2
title: Raffle ticket sales stop if its server key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the server key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  name: WatchRaffle
  code: verified
  code_url: https://etherscan.io/address/0xa06cd17da0b873d6d8695fece39f89cc42b7a412#code
  proxy_of: '0xa06cd17da0b873d6d8695fece39f89cc42b7a412'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5ae9ae8086aa04c440a7675e7bc5068457bf322a'
value:
  usd: 75
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the server signer with setServerSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa06cd17da0b873d6d8695fece39f89cc42b7a412'
  file: contracts/WatchRaffle.sol
  line: 514
  has: if (ECDSA.recover(digest, _signature) != serverSigner) revert InvalidPurchaseSignature();
  says: a purchase reverts unless the ECDSA signature recovers the stored serverSigner
  for:
  - evidence-1
  - justification
  - what
- id: pausemod
  source: '0xa06cd17da0b873d6d8695fece39f89cc42b7a412'
  file: contracts/WatchRaffle.sol
  line: 503
  has: external nonReentrant whenNotPaused validCompetition(_competitionId)
  says: purchases are blocked while paused
  for:
  - what
- id: window
  source: '0xa06cd17da0b873d6d8695fece39f89cc42b7a412'
  file: contracts/WatchRaffle.sol
  lines:
  - 516
  - 517
  has: if (block.timestamp >= competition.endTime) revert CompetitionEnded();
  says: a purchase needs an Active raffle before its end time
  for:
  - what
- id: setter
  source: '0xa06cd17da0b873d6d8695fece39f89cc42b7a412'
  file: contracts/WatchRaffle.sol
  lines:
  - 1126
  - 1130
  has: function setServerSigner(address _serverSigner) external onlyOwner {
  says: the owner can replace the server signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: keyrole
  source: '0xa06cd17da0b873d6d8695fece39f89cc42b7a412'
  file: contracts/WatchRaffle.sol
  line: 320
  has: Backend key that authorizes purchases after the skill gate
  says: the server signer is the team's backend key
  for:
  - action
- id: signer
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: serverSigner()(address)
  is: '0x1420247bec443f416da6b9b80af16bc3996133d4'
  says: the server key is set at the block
  for:
  - what
- id: signer-code
  code: '0x1420247bec443f416da6b9b80af16bc3996133d4'
  is: empty
  says: the server key has no code at the block
  for:
  - notes
- id: signer-then
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: serverSigner()(address)
  is: '0x1420247bec443f416da6b9b80af16bc3996133d4'
  at: 26203493
  says: the same server key was set when the purchase went through
  for:
  - evidence-3
- id: owner
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: owner()(address)
  is: '0x5ae9ae8086aa04c440a7675e7bc5068457bf322a'
  says: the owner that can call setServerSigner
  for:
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x5ae9ae8086aa04c440a7675e7bc5068457bf322a'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner is a Safe with a threshold of 1
  for:
  - evidence-2
  - what
- id: paused
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: counter
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: competitionCounter()(uint256)
  is: 3
  says: raffles 1 and 2 exist
  for:
  - what
- id: comp2
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: competitions(uint256)(string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,address,uint8,address)
  args:
  - 2
  is:
  - Win a Rolex Submariner
  - 25000000
  - 600
  - 3
  - 1796068799
  - 0
  - 75000000
  - 1792124843
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: raffle 2 is Active with 3 of 600 tickets sold, ending at 1796068799 (2026-11-30)
  for:
  - what
- id: comp1
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: competitions(uint256)(string,uint256,uint256,uint256,uint256,uint256,uint256,uint256,address,uint8,address)
  args:
  - 1
  is:
  - Win a Rolex Datejust
  - 50000000
  - 500
  - 6
  - 1790884799
  - 0
  - 300000000
  - 1788328247
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 3
  - '0x0000000000000000000000000000000000000000'
  says: raffle 1 is Cancelled
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  is: 75000000
  says: the contract holds 75 USDT
  for:
  - whose
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  is: 0
  says: the contract holds no USDC
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: reserve
  call: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  fn: totalRefundReserve(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 75000000
  says: all the USDT held is reserved for buyers' refunds
  for:
  - whose
- id: tx
  tx: '0xb39bf3be7a376533be5b5609737282901073c721a4a98af229ae111da1493e4d'
  to: '0xb4cd9cc6c0e8dbc71ae4a38e321bddeb3ac4c366'
  ok: true
  says: a signed ticket purchase succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b4cd9cc6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WatchRaffle proxy 0xb4cd9cc6 (EIP-1967, runs 0xa06cd17d): ticket purchases need an ECDSA signature
    recovering the stored serverSigner 0x1420 (no code, nonce 0); no ERC-1271. INFORMATIONAL PQ-17 migration notice.
    Sales live: not paused, raffle 2 active with 597 of 600 tickets left until 2026-11-30. Fix: the owner, a 1-of-2
    Safe (1.4.1), can setServerSigner. Holds 75 USDT, all refund reserve, so withdrawFunds takes none (whose users).
    Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseTickets requires ECDSA.recover == serverSigner (WatchRaffle.sol:514), owner can rotate it (:1126); not paused and raffle 2 Active to 2026-11-30, so the path is live"
  claims: "d5bcdb03d40eabb28bd244cf86ea730dc11ceb7667f0b97a4313c90d7751ae3d"
related: []
---

## What happens

Ticket sales need an ECDSA signature from a stored server key. Sales are open: the contract is not paused, and one raffle has 597 of 600 tickets left until 30 November 2026. If that key's account takes real code, sales stop until the owner Safe sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [purchaseTickets](https://etherscan.io/address/0xa06cd17da0b873d6d8695fece39f89cc42b7a412#code) recovers the signature with ECDSA and reverts unless it is the stored serverSigner.
- [setServerSigner](https://etherscan.io/address/0xa06cd17da0b873d6d8695fece39f89cc42b7a412#code) lets the owner, a Safe with a threshold of 1, replace the key.
- [A signed purchase](https://etherscan.io/tx/0xb39bf3be7a376533be5b5609737282901073c721a4a98af229ae111da1493e4d) went through on 16 October 2026 with the same server key.

## Reviewer notes

### Mechanism

The proxy delegates to WatchRaffle. purchaseTickets (lines 495-588) is whenNotPaused, checks the beneficiary's nonce and deadline, builds an EIP-712 digest and requires ECDSA.recover(digest, signature) == serverSigner (line 514), then requires the competition to be Active and before its endTime (lines 516-517) and enough tickets left. A wrong recovery reverts the purchase. setServerSigner (line 1126, onlyOwner) replaces the key; the initializer comment calls it the backend key that authorizes purchases (line 320). The owner is a Safe 1.4.1 with threshold 1 of 2 owners. Guards at the block: paused() false (owner can pause and unpause, lines 1172-1178); competitionCounter 3, so raffles 1 and 2 exist; raffle 1 is Cancelled (status 3), raffle 2 is Active with 3 of 600 sold and endTime 1796068799 (2026-11-30). The owner or operator can extend an end time (extendCompetition) and open new raffles (createCompetitionWithConfig). Refunds (claimRefund), draws and resolution are owner, operator or buyer calls without a signature, so they are not affected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: purchaseTickets uses ECDSA.recover only (line 514); the source has no isValidSignature.
- Ruled out: a direct path: even a call from the server key's own address needs the signature; no other function sells tickets.
- Ruled out: key state: serverSigner 0x1420247b... is set at the block, has no code and nonce 0 (it only signs off chain), so it is presumed live.
- Ruled out: unused implementation: this address is the proxy in use; its EIP-1967 slot names 0xa06cd17d, whose own serverSigner is zero.
- Ruled out: holdings: Etherscan lists USDC and USDT transfers only; USDC balance is 0, USDT is 75 USDT, all of it in the refund reserve; ETH is 0. withdrawFunds (onlyOwner) can move only the part above the reserve.
- Ruled out: a fixed gas amount or another signed step: none on the recovery path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
