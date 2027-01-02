---
id: streamvault-e2fc85bf-dvn-mint
format: 2
title: "Forged bridge messages mint xUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  name: "StreamVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  file: "src/layerzero/OFT.sol"
  line: 95
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  fn: "symbol()(string)"
  is: "xUSD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  fn: "totalSupply()(uint256)"
  is: 87839844853076
  says: "the supply here is 87,839,844 xUSD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000006eaf19b2fc24552925db245f9ff613157a7dbb4c"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e2fc85bfb48c4cf147921fbe110cf92ef9f26f940000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
  args: ["0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"]
  is: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  says: "this account may change the verifiers"
  for: [what, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e2fc85bfb48c4cf147921fbe110cf92ef9f26f94000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e2fc85bfb48c4cf147921fbe110cf92ef9f26f94000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-key"
  code: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  min: 644
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner"
  call: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  fn: "owner()(address)"
  is: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "owner-code"
  code: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  is: "contract"
  says: "the owner is a contract"
  for: [notes]
- id: "owner-threshold"
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, notes]
- id: "owner-owners"
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "getOwners()(address[])"
  is: ["0xf57fdac97d50d58d092fca367e710a5c50d65146", "0x8336f299a91a453b970e92a626ef89dd4d627c92", "0x53d10544b04b6860e7f15e806f8d915e4cb92de6", "0x40e6f00b065ac26288870fb24e8a82f3c0ad2c56", "0x2278a9463774fc0b538b7d52087a00405ca9e1ac"]
  says: "the Safe's five owners"
  for: [notes]
- id: "owner-sent-8336"
  nonce: "0x8336f299a91a453b970e92a626ef89dd4d627c92"
  min: 1
  says: "transactions this owner has sent"
  for: [notes]
- id: "owner-sent-53d1"
  nonce: "0x53d10544b04b6860e7f15e806f8d915e4cb92de6"
  min: 1
  says: "transactions this owner has sent"
  for: [notes]
- id: "owner-sent-40e6"
  nonce: "0x40e6f00b065ac26288870fb24e8a82f3c0ad2c56"
  min: 1
  says: "transactions this owner has sent"
  for: [notes]
- id: "owner-sent-2278"
  nonce: "0x2278a9463774fc0b538b7d52087a00405ca9e1ac"
  min: 1
  says: "transactions this owner has sent"
  for: [notes]
- id: "self-token"
  call: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  fn: "token()(address)"
  is: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what, notes]
- id: "peer-30109"
  call: "0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x0000000000000000000000006eaf19b2fc24552925db245f9ff613157a7dbb4c"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library-30109"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers-30109"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e2fc85bfb48c4cf147921fbe110cf92ef9f26f94000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every route read at block 26,740,000: its peer, verifier set, quorum keys and the delegate's keys"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Eight routes need three keys (quorum 2 plus quorum 1), six need six; the delegate is a plain key that has sent 644 transactions, its setConfig passes and is refused from another."
  claims: "069ee03560d6911ef04caf090088c837adeb255801a28c909fbc667a6a075a28"
related: []
---

## What happens

xUSD is a LayerZero token: it mints xUSD when a message from another chain says so. One forged key of the delegate can switch the verifiers first; otherwise three forged verifier keys on eight of its routes, such as Polygon, mint xUSD at will.

## Evidence

- [Its code](https://etherscan.io/address/0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once two verifiers' quorums sign it: three keys; six routes need six.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt), test keys in the verifiers' place mint 87,839,844 xUSD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 95.

Peers are set for 14 chains. Eight routes (Polygon, Linea, Sei, Sonic, Hyperliquid, Plume Phoenix, Katana and Plasma) take two required verifiers, 0x589dedbd (2 signers) and 0xa59ba433 (1): three keys. Six routes (BNB Chain, Avalanche, Arbitrum, Optimism, Base and Bera) take four, 0x38027580 (2), 0x589dedbd (2), 0xa4fe5a5b (1) and 0xa59ba433 (1): six keys. Who can change it: 0x7447b127, a plain account that has sent 644 transactions, is the delegate: one forged key switches the verifiers first. The owner, the Safe 0x14bcd9da with 3 of 5 owners, could set another delegate but needs three keys.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,146 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550
- Sourcify for 0xe2fc85bfb48c4cf147921fbe110cf92ef9f26f94: verified, name StreamVault
- Every route read at block 26,740,000: 14 routes; eight need three keys (0x589dedbd, quorum 2; 0xa59ba433, quorum 1), six need six keys. The run uses BNB Chain.
- value.usd is $0: the contract holds no ETH and no priced token; whose stays empty. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front and checks corrected for the census's front rule (#7194) and the route table (#7526): eight routes need three keys, not six; one key of the delegate switches the verifiers first.
