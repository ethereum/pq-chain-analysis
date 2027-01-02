---
id: pangeaoft-3379bb6c-dvn-mint
format: 2
title: "Forged bridge messages mint PANGEA without backing"
status: confirmed
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; the launch factory pinned the verifiers for good."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  name: "PangeaOFT"
  project: pangea
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3379bb6c7c0d743b36fed2909e89ab29008c36ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd21a8a0a669c549d40df92dcaed045d12b7fccab"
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
  source: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "symbol()(string)"
  is: "PANGEA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "totalSupply()(uint256)"
  is: 1034507105218021000
  says: "the supply here is 1,034,507,105 PANGEA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000007d488ddeefc106622ccc04cd1ed456bec6f8e6ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3379bb6c7c0d743b36fed2909e89ab29008c36ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003379bb6c7c0d743b36fed2909e89ab29008c36ea0000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"]
  is: "0x1d583e6ea4aa7c5e167a7e69b07b83dd5b813f53"
  says: "the endpoint lets the launch factory, its delegate, set the verifiers"
  for: [justification, notes]
- id: "factory-pins"
  source: "0x1d583e6ea4aa7c5e167a7e69b07b83dd5b813f53"
  file: "src/LaunchFactoryBase.sol"
  lines: [75, 78]
  has: "It then never calls"
  says: "the factory's source says it pins each route at launch and the LaunchOwner cannot change the delegate"
  for: [justification, action, notes]
- id: "owner"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "owner()(address)"
  is: "0xd21a8a0a669c549d40df92dcaed045d12b7fccab"
  says: "the token's owner is its LaunchOwner contract"
  for: [justification, notes]
- id: "owner-no-delegate"
  bytecode: "0xd21a8a0a669c549d40df92dcaed045d12b7fccab"
  has: "ca5eb5e1"
  absent: true
  says: "the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate"
  for: [justification, notes]
- id: "owner-sealed"
  call: "0xd21a8a0a669c549d40df92dcaed045d12b7fccab"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [notes]
- id: "local-supply"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "localSupply()(uint256)"
  is: 1034507105218021000
  says: "the balances on Ethereum add up to this; totalSupply() is the figure the platform reports"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/MintersBelow28.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/72282c222b6656bab11e50d8a8215a0849952a4a/minter-peer-escrow/peers.md"
  says: "on every EVM peer token() is the peer itself with a balance of 0; the Solana peer is not read"
  for: [notes]
- id: "solana-peers"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/cdd6be4431c23650a2cb865f58600b778b2237f8/launch-solana-peers/README.md"
  says: "on Solana the peer is a Native OFT store: it mints on receive, burns on send, and holds fees only"
  for: [what, notes]
- id: "peer-solana"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xa07cd096a50b0a6b9d30bdf596bbae0399b88fd9d27aba13e2464357bd249a66"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "peer-base"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000001a0631f3ab2b5218d51fe46c016366fc697da6ea"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "peer-robinhood"
  call: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x000000000000000000000000516be63d412bcfe476202a71a3bcee44a906c6ea"
  says: "a sender is set for Robinhood, so its messages are accepted"
  for: [what, notes]
- id: "verifiers-solana"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003379bb6c7c0d743b36fed2909e89ab29008c36ea00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003379bb6c7c0d743b36fed2909e89ab29008c36ea00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "verifiers-robinhood"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003379bb6c7c0d743b36fed2909e89ab29008c36ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Robinhood counts with 0 required verifiers, and two of 3 optional"
  for: [what, evidence-2, justification]
- id: "project"
  source: "0x3379bb6c7c0d743b36fed2909e89ab29008c36ea"
  file: "src/ITokenParams.sol"
  line: 12
  has: "Pangea launch"
  says: "the verified source names Pangea as the launch platform"
  for: [project]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5e2-622a-77ab-a89e-00083917df3d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: all four routes need two keys, no peer escrows originals (the Solana peer is a Native OFT store), and nobody can switch the verifiers."
  claims: "aedb58055e0cbc330e351a0abe46e5de142b8c665062d4a66f213f6bd1081d9d"
related: []
---

## What happens

This contract is the LayerZero bridge of PANGEA: it mints PANGEA when a message from any of its four routes (BNB Chain, Solana, Base, Robinhood) says so. Each counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers two keys mints PANGEA at will.

## Evidence

- [Its code](https://etherscan.io/address/0x3379bb6c7c0d743b36fed2909e89ab29008c36ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from any of its four routes through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt), test keys in the verifiers' place mint 1,034,507,105 PANGEA; the balances on Ethereum add up to 1,034,507,105.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains; the run uses BNB Chain. All four routes need two keys: no required verifier and two optional verifiers with quorum 1 (two of five on BNB Chain, Solana and Base; two of three on Robinhood). Who can change it: nobody. The endpoint lets the delegate, the launch factory 0x1d583e6e, set the verifiers; its source says it pins each route at launch and cannot change one afterwards. The owner, a LaunchOwner contract 0xd21a8a0a, has no setDelegate and its peers are sealed.

Rating: the token holds nothing; a forged mint creates new units, so the loss falls on holders by dilution and on whoever buys the minted tokens. Nothing in the token's administration can change the verifiers, and the only fix is a new token holders move to: HIGH, as for PANGEA (pangeaoft-6434e57e). The verifiers' own admins are outside the token's administration, which is no fix.

### Checks

- eth_getCode at block 26,740,000: 12,900 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xd21a8a0a669c549d40df92dcaed045d12b7fccab
- Sourcify for 0x3379bb6c7c0d743b36fed2909e89ab29008c36ea: verified, name PangeaOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply the platform reports; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Peers on other chains (record: check peers-read), read with public RPCs on 2027-01-02: on BNB Chain, Base and Robinhood, token() is the peer itself and its own balance is 0, so those peers burn and mint and hold no escrow. The Solana peer (eid 30168, check solana-peers) is a Native OFT store that mints on receive and burns on send; its escrow holds fees only.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token; the Solana peer is a Native OFT store, not a lockbox (check solana-peers).
- 2027-01-02: confirmed by a second reader; all four routes read and the Solana peer is a Native OFT store, not a lockbox (#7535).
