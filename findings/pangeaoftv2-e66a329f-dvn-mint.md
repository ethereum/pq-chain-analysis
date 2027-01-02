---
id: pangeaoftv2-e66a329f-dvn-mint
format: 2
title: "Forged bridge messages mint GINNAN without backing"
status: confirmed
severity: CRITICAL
justification: "Forged verifier keys mint GINNAN and redeem the 818,440,628 locked on Solana; the verifiers are pinned for good."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  name: "PangeaOFTV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe66a329f70cb1a5c17bf55fde2741320253df6ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9a20136cb8f101bb5fc948943729e912217fa4d1"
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
  source: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "symbol()(string)"
  is: "GINNAN"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "totalSupply()(uint256)"
  is: 1000000000000000000
  says: "the supply here is 1,000,000,000 GINNAN"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000026501dc5565cc19ff5ce40adbf64f2f492e076ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe66a329f70cb1a5c17bf55fde2741320253df6ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e66a329f70cb1a5c17bf55fde2741320253df6ea0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30168"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x0399c56c9d8a2d3205961f7093e0c20ae0b47259ef4a6d3090a0365a19f5a1a0"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library-30168"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe66a329f70cb1a5c17bf55fde2741320253df6ea", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers-30168"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e66a329f70cb1a5c17bf55fde2741320253df6ea00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30184"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000f63f97d4097a5f7fac78bbdd175b2de956eee6ea"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe66a329f70cb1a5c17bf55fde2741320253df6ea", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e66a329f70cb1a5c17bf55fde2741320253df6ea00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30416"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x0000000000000000000000000b04f0555ccc51885400c045018fb8204adfc6ea"
  says: "a sender is set for Robinhood Chain, so its messages are accepted"
  for: [what, notes]
- id: "library-30416"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe66a329f70cb1a5c17bf55fde2741320253df6ea", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Robinhood Chain counts"
  for: [evidence-2, notes]
- id: "verifiers-30416"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e66a329f70cb1a5c17bf55fde2741320253df6ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Robinhood Chain counts with 0 required verifiers, and two of 3 optional"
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
  args: ["0xe66a329f70cb1a5c17bf55fde2741320253df6ea"]
  is: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  says: "the endpoint lets the launch factory, its delegate, set the verifiers"
  for: [justification, notes]
- id: "factory-pins"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/LaunchFactoryBaseV2.sol"
  lines: [110, 116]
  has: "LaunchOwner has no way to change the delegate"
  says: "the factory's source says it pins each route at launch and the LaunchOwner cannot change the delegate"
  for: [justification, action, notes]
- id: "owner"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "owner()(address)"
  is: "0x9a20136cb8f101bb5fc948943729e912217fa4d1"
  says: "the token's owner is its LaunchOwner contract"
  for: [justification, notes]
- id: "owner-no-delegate"
  bytecode: "0x9a20136cb8f101bb5fc948943729e912217fa4d1"
  has: "ca5eb5e1"
  absent: true
  says: "the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate"
  for: [justification, notes]
- id: "owner-sealed"
  call: "0x9a20136cb8f101bb5fc948943729e912217fa4d1"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [notes]
- id: "local-supply"
  call: "0xe66a329f70cb1a5c17bf55fde2741320253df6ea"
  fn: "localSupply()(uint256)"
  is: 193577261881737000
  says: "the balances on Ethereum add up to this; totalSupply() is the figure the platform reports"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/MintersBelow32.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/peers.md"
  says: "on every EVM peer token() is the peer itself with a balance of 0"
  for: [notes]
- id: "solana-peer"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/peers.md"
  says: "the Solana peer is an adapter store locking 818,440,628.713715 GINNAN; a return message unlocks it"
  for: [what, evidence-3, justification, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/routes.txt"
  says: "every route at block 26,740,000: its peer, verifier set, quorum keys and minimum keys"
  for: [what, justification, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d635-567e-72b0-bff3-9537c2a832c6, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four routes need two keys each; the factory pins the routes and the LaunchOwner is sealed; the Solana adapter store locks 818,440,628.713715 and a return message redeems it."
  claims: "3450024ef510e91309746b3c405556159ed59eeb6d78776d3bab9e3aa4bc3cf3"
related: []
---

## What happens

GINNAN is a LayerZero launch token: it mints on a message from BNB Chain, Base, Solana or Robinhood Chain. Two forged keys mint it, and forged units sent home to Solana redeem the 818,440,628 GINNAN locked there; nobody can change the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0xe66a329f70cb1a5c17bf55fde2741320253df6ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from any route through once two of its optional verifiers approve; the two cheapest need one signature each.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/cdb327e684971056bc9667c5e86bcab8cf58ccc5/message-minters-below-32/run-1.txt), test keys in the verifiers' place mint 1,000,000,000 GINNAN; the balances on Ethereum add up to 193,577,261. [Solana's lock](https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/peers.md) holds 818,440,628.713715 GINNAN.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals asked for; the token checks its sender and mints at OFT.sol:85.

Peers: BNB Chain, Base, Solana and Robinhood Chain. Each route takes 0 required, 2 optional (2 of 5 on the first three, 2 of 3 on Robinhood Chain), verifiers 0x38027580 (2), 0x589dedbd (2), 0x5fa03555 (1), 0xa4fe5a5b (1), 0xa59ba433 (1); two keys suffice (two of the three single-signer verifiers). Nobody can change them. The delegate, launch factory 0x42cbf0f8, pins each route at launch; its admin's addChain adds only from the same table; LaunchOwner 0x9a20136cb8f101bb5fc948943729e912217fa4d1, the owner, has no setDelegate and is sealed.

The Solana peer is an adapter store, F4Di6P2zNwN9xo7HRP5k4fWfqNJV5HBedBBCaWUkqom, locking 818,440,628.713715 GINNAN; a genuine return message unlocks it ([record](https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/peers.md)). Its admin can pause it or replace its peer; closing the route leaves holders stuck: not a fix. Not matched to the deployed program.

Rating: CRITICAL. Forged keys mint GINNAN and the units redeem the 818,440,628.713715 locked on Solana (census #7302). Nobody can change the Ethereum verifiers; the Solana admin's switch only closes the route: not a fix. The token holds nothing; value.usd is $0, basis escrow.

### Checks

- eth_getCode at block 26,740,000: 13,095 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone or proxy
- owner() at block 26,740,000: 0x9a20136cb8f101bb5fc948943729e912217fa4d1
- Sourcify for 0xe66a329f70cb1a5c17bf55fde2741320253df6ea: verified, name PangeaOFTV2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0; the run minted the reported supply; what the tokens would sell for was not measured.
- All four routes at block 26,740,000: 0 required, 2 optional (2, 2, 1, 1, 1 keys on the first three; 2, 1, 1 on Robinhood Chain); two keys each.
- What is at stake: 818,440,628.713715 GINNAN in Solana's escrow (tvl_ld 818440628713715000; escrow 818440628.713715); unpriced, so value.usd is $0 (basis escrow).
- Who could stop it: the Solana store admin 46orND2UWkrM1tDAVwUGTGJf96GerymaP4wVJXbir9Zo, a plain key, can pause or re-peer the store; none has acted; closing it leaves holders stuck.
- Refused in the run: the same message with one verifier missing. Not run: a team pause.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected for the census's front rule (#7194): two keys on every route, one each from two single-signer verifiers; nobody can change the verifiers.
- 2027-01-02: HIGH to CRITICAL (step 3): Solana's adapter store locks 818,440,628.713715 GINNAN that forged units sent home redeem; the admin's switch is no fix (#7302).
