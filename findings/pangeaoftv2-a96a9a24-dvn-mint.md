---
id: pangeaoftv2-a96a9a24-dvn-mint
format: 2
title: "Forged bridge messages mint THALASSA without backing"
status: confirmed
severity: CRITICAL
justification: "Forged verifier keys mint THALASSA and redeem the 802,380,050 locked on Solana; the verifiers are pinned for good."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  name: "PangeaOFTV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa96a9a24d9d18471339419dd00ef896394abd6ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0a36b77179f3efcdecfdbff926914ce4380e8433"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a token whose verifiers can switch to post-quantum ones; this token's routes are pinned for good."
evidence_level: executed
checks:
- id: "mint"
  source: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "symbol()(string)"
  is: "THALASSA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "totalSupply()(uint256)"
  is: 1000000000000000000
  says: "the supply here is 1,000,000,000 THALASSA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa96a9a24d9d18471339419dd00ef896394abd6ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-5fa03555"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xa96a9a24d9d18471339419dd00ef896394abd6ea"]
  is: "0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4"
  says: "the endpoint lets the launch factory, its delegate, set the verifiers"
  for: [what, justification, action, notes]
- id: "factory-pins"
  source: "0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4"
  file: "src/v2/LaunchFactoryBaseV2.sol"
  lines: [130, 136]
  has: "LaunchOwner has no way to change the delegate"
  says: "the factory's source says it pins each route at launch and the LaunchOwner cannot change the delegate"
  for: [what, justification, action, notes]
- id: "owner"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "owner()(address)"
  is: "0x0a36b77179f3efcdecfdbff926914ce4380e8433"
  says: "the token's owner is its LaunchOwner contract"
  for: [what, justification, notes]
- id: "owner-no-delegate"
  bytecode: "0x0a36b77179f3efcdecfdbff926914ce4380e8433"
  has: "ca5eb5e1"
  absent: true
  says: "the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate"
  for: [what, justification, notes]
- id: "owner-sealed"
  call: "0x0a36b77179f3efcdecfdbff926914ce4380e8433"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [what, notes]
- id: "local-supply"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "localSupply()(uint256)"
  is: 200812996902506000
  says: "the balances on Ethereum add up to this; totalSupply() is the figure the platform reports"
  for: [evidence-3, notes]
- id: "self-token"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "token()(address)"
  is: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what, notes]
- id: "peer-30168"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x9e5067339d659c6f53fea9efd4482cf965f1fdd455477570c39951168aa52c6d"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library-30168"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa96a9a24d9d18471339419dd00ef896394abd6ea", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers-30168"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30184"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa96a9a24d9d18471339419dd00ef896394abd6ea", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30416"
  call: "0xa96a9a24d9d18471339419dd00ef896394abd6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea"
  says: "a sender is set for Robinhood Chain, so its messages are accepted"
  for: [what, notes]
- id: "library-30416"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xa96a9a24d9d18471339419dd00ef896394abd6ea", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Robinhood Chain counts"
  for: [evidence-2, notes]
- id: "verifiers-30416"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000a96a9a24d9d18471339419dd00ef896394abd6ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Robinhood Chain counts with 0 required verifiers, and two of 3 optional"
  for: [what, evidence-2, justification]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every route read at block 26,740,000: its peer, verifier set, quorum keys and the delegate's keys"
  for: [what, notes]
- id: "home-lock"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/3645ab6784b673008879c6ed74e70fcf9834e8bc/minter-homes/pangea-launch-peers/README.md"
  says: "Solana's adapter store, its 802,380,050.744415 THALASSA escrow, its peer and limit, and the admin who could close the route"
  for: [what, evidence-3, justification, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/MintersBelow24.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-ed74-7567-b273-5eba497448bb, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four routes need two keys; Solana's adapter locks 802,380,050.744415 THALASSA that forged units sent home redeem; the factory pins the routes and the store admin's switch is not a fix."
  claims: "85f5d6d65cf593704deb543803fe29891b491b9ac6530b52d34dd6e1fb7f5153"
related: []
---

## What happens

THALASSA is a LayerZero launch token: it mints on a message from BNB Chain, Base, Solana or Robinhood Chain. Two forged keys mint it, and forged units sent home to Solana redeem the 802,380,050 THALASSA locked there; nobody can change the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0xa96a9a24d9d18471339419dd00ef896394abd6ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two of five optional verifiers approve; the two cheapest need one signature each.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt), test keys in the verifiers' place mint 1,000,000,000 THALASSA; the balances on Ethereum add up to 200,812,996. [Solana's lock](https://github.com/skylenet/pq-chain-analysis/blob/3645ab6784b673008879c6ed74e70fcf9834e8bc/minter-homes/pangea-launch-peers/README.md) holds 802,380,050.744415 THALASSA.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals asked for; the token checks its sender and mints at OFT.sol:85.

Peers: BNB Chain, Base, Solana and Robinhood Chain. Each route takes 0 required, 2 optional: 2 of 5 on the first three, 2 of 3 on Robinhood Chain. Verifiers: 0x38027580 (2 signers), 0x589dedbd (2), 0x5fa03555 (1), 0xa4fe5a5b (1), 0xa59ba433 (1). Two keys suffice: 0x5fa03555 with 0xa4fe5a5b or 0xa59ba433 (0xa59ba433 on Robinhood Chain). Who can change them: nobody. The delegate, launch factory 0xf7052a4e, pins each route at launch; the owner, LaunchOwner 0x0a36b771, has no setDelegate and is sealed.

The Solana peer is an adapter store, BezXTiYoTFZ8f5WwJuxQycoEyLuysoZY2bQdDfeS4zMz, locking 802,380,050.744415 THALASSA; a genuine return message unlocks it ([record](https://github.com/skylenet/pq-chain-analysis/blob/3645ab6784b673008879c6ed74e70fcf9834e8bc/minter-homes/pangea-launch-peers/README.md)). Its admin can pause the store or replace its peer; closing the route leaves holders stuck, so it is not a fix. Not matched to the deployed program.

Rating: CRITICAL. Forged verifier keys mint THALASSA and the units redeem the 802,380,050.744415 locked on Solana (census #7302). Nobody can change the Ethereum verifiers, and the Solana admin's switch only closes the route and leaves funds stuck: not a fix. The token holds nothing; value.usd is $0, basis escrow.

### Checks

- eth_getCode at block 26,740,000: 13,095 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone or proxy
- owner() at block 26,740,000: 0x0a36b77179f3efcdecfdbff926914ce4380e8433
- Sourcify for 0xa96a9a24d9d18471339419dd00ef896394abd6ea: verified, name PangeaOFTV2
- All four routes at block 26,740,000: 0 required, 2 optional (2, 2, 1, 1, 1 keys on the first three; 2, 1, 1 on Robinhood Chain); two keys each. The run uses BNB Chain.
- What is at stake: 802,380,050.744415 THALASSA in Solana's escrow; no feed prices it, so value.usd is $0 (basis escrow). The token holds no ETH or priced token; whose stays empty; the run minted the reported supply.
- Who could stop it: Solana's store admin 46orND2UWkrM1tDAVwUGTGJf96GerymaP4wVJXbir9Zo, a plain key, can pause the store or replace its peer; none has acted; closing it leaves holders stuck, not a fix.
- Refused in the run: the same message with one verifier missing. Not run: a team pause.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected for the census's front rule (#7194): two keys on every route, one each from two single-signer verifiers; nobody can change the verifiers.
- 2027-01-02: HIGH to CRITICAL (step 3): Solana's adapter store locks 802,380,050.744415 THALASSA that forged units sent home redeem; the admin's pause or peer switch is no fix (#7302).
