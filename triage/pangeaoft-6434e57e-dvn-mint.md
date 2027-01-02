---
id: pangeaoft-6434e57e-dvn-mint
format: 2
title: "Forged bridge messages mint PANGEA through verifiers pinned at launch"
status: candidate
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; nobody can change the verifiers, and no pool is held."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  name: "PangeaOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6434e57e8d12b92bb4d0b1efb3274748b75196ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x30e1e81772aa21a2e7924ea448062d52ff55d52c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give PANGEA a way to change its verifiers, or move holders to a token whose verifiers check post-quantum signatures."
evidence_level: executed
checks:
- id: mint
  source: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  fn: "token()(address)"
  is: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  fn: "symbol()(string)"
  is: "PANGEA"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  fn: "totalSupply()(uint256)"
  is: 1773243036417203059
  says: "the supply the token reports is 1,773,243,036 PANGEA"
  for: [evidence-3, notes]
- id: peer
  call: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xf559c835728ff24c7dbd348917fc93df5d39767b91a540b473aa75af72d5b64e"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6434e57e8d12b92bb4d0b1efb3274748b75196ea", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006434e57e8d12b92bb4d0b1efb3274748b75196ea00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Solana counts with 0 required verifiers and two of five optional ones"
  for: [what, evidence-2, justification]
- id: local-supply
  call: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  fn: "localSupply()(uint256)"
  is: 498696333417787000
  says: "the balances on Ethereum add up to 498,696,333 PANGEA"
  for: [evidence-3, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"]
  is: "0x1d583e6ea4aa7c5e167a7e69b07b83dd5b813f53"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006434e57e8d12b92bb4d0b1efb3274748b75196ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1d583e6ea4aa7c5e167a7e69b07b83dd5b813f53"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006434e57e8d12b92bb4d0b1efb3274748b75196ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: owner
  call: "0x6434e57e8d12b92bb4d0b1efb3274748b75196ea"
  fn: "owner()(address)"
  is: "0x30e1e81772aa21a2e7924ea448062d52ff55d52c"
  says: "the token's owner is its LaunchOwner contract"
  for: [justification, notes]
- id: owner-no-delegate
  bytecode: "0x30e1e81772aa21a2e7924ea448062d52ff55d52c"
  has: 'ca5eb5e1'
  absent: true
  says: "the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate"
  for: [justification, notes]
- id: owner-sealed
  call: "0x30e1e81772aa21a2e7924ea448062d52ff55d52c"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [notes]
- id: factory-pins
  source: "0x1d583e6ea4aa7c5e167a7e69b07b83dd5b813f53"
  file: "src/LaunchFactoryBase.sol"
  lines: [75, 78]
  has: 'It then never calls'
  says: "the factory's source says it pins each route at launch and never calls the endpoint for that token again"
  for: [justification, notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/run-5.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/MintersBelow5.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

PANGEA is a LayerZero token: it mints PANGEA when a message from Solana says so. The message counts once two verifiers have signed it with ECDSA keys, and nothing read here shows an account that can change them. A quantum attacker who recovers four keys mints to itself at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x6434e57e8d12b92bb4d0b1efb3274748b75196ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/ca10cedb4d5b35d131ef138ccf6a25b2aa0b011e/message-minters-below/run-5.txt), test keys in the verifiers' place mint 1,773,243,036 PANGEA. Before, the balances on Ethereum added up to 498,696,333.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Solana, that takes no required verifier and two of five optional ones: 0x38027580, 0x589dedbd. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA. totalSupply() returns a figure the platform reports; localSupply() is the sum of the balances here, which a mint moves.

Who can change it: the endpoint lets the delegate, the launch factory 0x1d583e6e, set the verifiers; its source says it pins each route at launch and never calls the endpoint for that token again. The owner, a LaunchOwner contract 0x30e1e817, has no setDelegate and its peers are sealed. So nobody can change the verifiers, as read from the chain.

Rating: the token holds nothing and releases no pooled funds; a forged mint creates new units, so the loss falls on holders by dilution and on whoever buys the minted tokens. What holders hold stays forgeable whatever each does with his own account, in a contract that cannot change, and the only fix is a new token that an issuer deploys and every holder moves to: HIGH. It would be CRITICAL only with a shown escrow or reserve that the forged mint can redeem, such as a lockbox on Solana holding real PANGEA; none is shown. The verifiers' own admins could act on their verifiers, but they are outside the token's administration, which is no fix ("A fix").

### Checks

- eth_getCode at block 26,738,500: 12,900 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x30e1e81772aa21a2e7924ea448062d52ff55d52c
- Sourcify for 0x6434e57e8d12b92bb4d0b1efb3274748b75196ea: verified, name PangeaOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,773,243,036 PANGEA, as many as the token reports; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611, fifth batch); judgment, checks and run written.
- 2027-01-02: re-rated from CRITICAL to HIGH by the census ruling on #7302 (2027-01-01), step 3: no pooled funds the contract holds or can release, and holders' own tokens stay forgeable in a contract that cannot change; `whose` set to users.
