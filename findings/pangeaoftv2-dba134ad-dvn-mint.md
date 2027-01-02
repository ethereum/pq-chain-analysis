---
id: pangeaoftv2-dba134ad-dvn-mint
format: 2
title: "Forged bridge messages mint ZGAP without backing"
status: confirmed
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; the launch factory pinned the verifiers for good."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  name: "PangeaOFTV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdba134ad399e15d9175ce6bc97beca7001fb96ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3deeebea373a1d1e3c2d0b51d79c08151a78f2db"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a token whose verifiers can switch to post-quantum ones; this token's routes are pinned for good."
evidence_level: executed
checks:
- id: "mint"
  source: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "symbol()(string)"
  is: "ZGAP"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "totalSupply()(uint256)"
  is: 1082587607608801607
  says: "the supply here is 1,082,587,607 ZGAP"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000dba134ad399e15d9175ce6bc97beca7001fb96ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xdba134ad399e15d9175ce6bc97beca7001fb96ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000dba134ad399e15d9175ce6bc97beca7001fb96ea0000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0xdba134ad399e15d9175ce6bc97beca7001fb96ea"]
  is: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  says: "the endpoint lets the launch factory, its delegate, set the verifiers"
  for: [what, justification, action, notes]
- id: "factory-pins"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/LaunchFactoryBaseV2.sol"
  lines: [110, 116]
  has: "LaunchOwner has no way to change the delegate"
  says: "the factory's source says it pins each route at launch and the LaunchOwner cannot change the delegate"
  for: [what, justification, action, notes]
- id: "owner"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "owner()(address)"
  is: "0x3deeebea373a1d1e3c2d0b51d79c08151a78f2db"
  says: "the token's owner is its LaunchOwner contract"
  for: [what, justification, notes]
- id: "owner-no-delegate"
  bytecode: "0x3deeebea373a1d1e3c2d0b51d79c08151a78f2db"
  has: "ca5eb5e1"
  absent: true
  says: "the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate"
  for: [what, justification, notes]
- id: "owner-sealed"
  call: "0x3deeebea373a1d1e3c2d0b51d79c08151a78f2db"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [what, notes]
- id: "local-supply"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "localSupply()(uint256)"
  is: 878237299965073000
  says: "the balances on Ethereum add up to this; totalSupply() is the figure the platform reports"
  for: [evidence-3, notes]
- id: "self-token"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "token()(address)"
  is: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what, notes]
- id: "peer-30168"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x308c8e8e532652518b3de495ed41313421e1221bbae6b30e49a3982975530f4a"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library-30168"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xdba134ad399e15d9175ce6bc97beca7001fb96ea", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers-30168"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000dba134ad399e15d9175ce6bc97beca7001fb96ea00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30184"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000dba134ad399e15d9175ce6bc97beca7001fb96ea"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xdba134ad399e15d9175ce6bc97beca7001fb96ea", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000dba134ad399e15d9175ce6bc97beca7001fb96ea00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30416"
  call: "0xdba134ad399e15d9175ce6bc97beca7001fb96ea"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x000000000000000000000000dba134ad399e15d9175ce6bc97beca7001fb96ea"
  says: "a sender is set for Robinhood Chain, so its messages are accepted"
  for: [what, notes]
- id: "library-30416"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xdba134ad399e15d9175ce6bc97beca7001fb96ea", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Robinhood Chain counts"
  for: [evidence-2, notes]
- id: "verifiers-30416"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000dba134ad399e15d9175ce6bc97beca7001fb96ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Robinhood Chain counts with 0 required verifiers, and two of 3 optional"
  for: [what, evidence-2, justification]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every route read at block 26,740,000: its peer, verifier set, quorum keys and the delegate's keys"
  for: [what, notes]
- id: "peers-read"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/3645ab6784b673008879c6ed74e70fcf9834e8bc/minter-homes/pangea-launch-peers/README.md"
  says: "the peers on BNB Chain, Base, Robinhood Chain and Solana read at the block: none locks originals"
  for: [what, justification, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/MintersBelow26.t.sol"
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
  note: "tools/verify_card.py, another model, from --prepare: Four routes each need two keys (0 required, 2 optional: 2 of 5, or 2 of 3 on Robinhood Chain); the factory pins the routes and the LaunchOwner is sealed; no peer locks originals."
  claims: "9750eddc057c315d8dfce23157c9e2c64dc1a39a50b3ff3b821987f759fb7612"
related: []
---

## What happens

ZGAP is a LayerZero launch token: it mints ZGAP when a message from BNB Chain, Base, Solana or Robinhood Chain says so. Two forged keys, one each from two single-signer verifiers on any route, mint ZGAP at will; nobody can change the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0xdba134ad399e15d9175ce6bc97beca7001fb96ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two of five optional verifiers approve; the two cheapest need one signature each.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt), test keys in the verifiers' place mint 1,082,587,607 ZGAP; the balances on Ethereum add up to 878,237,299.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals asked for; the token checks its sender and mints at OFT.sol:85.

Peers: BNB Chain, Base, Solana and Robinhood Chain. Each route takes 0 required, 2 optional: 2 of 5 on the first three, 2 of 3 on Robinhood Chain. Verifiers: 0x38027580 (2 signers), 0x589dedbd (2), 0x5fa03555 (1), 0xa4fe5a5b (1), 0xa59ba433 (1). Two keys suffice: 0x5fa03555 with 0xa4fe5a5b or 0xa59ba433 (0xa59ba433 on Robinhood Chain). Who can change them: nobody. The delegate, launch factory 0x42cbf0f8, pins each route at launch; the owner, LaunchOwner 0x3deeebea, has no setDelegate and is sealed.

Every peer burns and mints: the BNB Chain, Base and Robinhood Chain peers are the same OFT token, and Solana's is an OFT store that mints on receive ([record](https://github.com/skylenet/pq-chain-analysis/blob/3645ab6784b673008879c6ed74e70fcf9834e8bc/minter-homes/pangea-launch-peers/README.md)). None locks originals, so a forged mint creates new units and dilutes holders.

Rating: HIGH. Nobody can change the verifiers; a forged message mints ZGAP to one account, and holders' tokens stay forgeable in a contract that cannot change. The token holds nothing and value.usd stays 0. The only fix is a new token holders move to. The verifiers' own admins are outside the token's administration, which is no fix.

### Checks

- eth_getCode at block 26,740,000: 13,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x3deeebea373a1d1e3c2d0b51d79c08151a78f2db
- Sourcify for 0xdba134ad399e15d9175ce6bc97beca7001fb96ea: verified, name PangeaOFTV2
- value.usd is $0: the contract holds no ETH and no priced token; whose stays empty. The run minted the supply the platform reports; what the tokens would sell for was not measured.
- All four routes at block 26,740,000: 0 required, 2 optional (2, 2, 1, 1, 1 keys on the first three; 2, 1, 1 on Robinhood Chain); two keys each. The run uses BNB Chain.
- Peers on the other chains: all burn and mint; none locks originals.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected for the census's front rule (#7194): two keys on every route, one each from two single-signer verifiers; nobody can change the verifiers; every peer read, none locks originals, so HIGH stands.
