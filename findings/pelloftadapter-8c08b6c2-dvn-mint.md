---
id: pelloftadapter-8c08b6c2-dvn-mint
format: 2
title: "Forged bridge messages mint PELL without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  name: "PellOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c08b6c290ca205d11b88b456ecb2ecd183ee530#code
  proxy_of: "0xa6c00c534f2d92cdd30bee48797d7a7096a71289"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf16f0ab6fd6046b62495a63d4a15aed8d6f83294"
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
  source: "0xa6c00c534f2d92cdd30bee48797d7a7096a71289"
  file: "contracts/PellOFTAdapter.sol"
  line: 65
  has: "IPell(address(innerToken)).mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "flow-rule"
  source: "0xa6c00c534f2d92cdd30bee48797d7a7096a71289"
  file: "contracts/PellOFTAdapter.sol"
  line: 64
  has: "_addFlowIn(_amountLD);"
  says: "each mint counts against a flow limit"
  for: [what, notes]
- id: "flow-limit"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "flowLimit()(uint256)"
  is: 2100000000000000000000000
  says: "the flow limit is 2,100,000 PELL for each six-hour epoch, beyond what flowed out"
  for: [what, notes]
- id: "flow-in"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "flowInAmount()(uint256)"
  is: 0
  says: "none of it is used in the epoch of the block"
  for: [notes]
- id: "token"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "token()(address)"
  is: "0xc65d8d96cdddb31328186efa113a460b0af9ec63"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xc65d8d96cdddb31328186efa113a460b0af9ec63"
  fn: "symbol()(string)"
  is: "PELL"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xc65d8d96cdddb31328186efa113a460b0af9ec63"
  fn: "totalSupply()(uint256)"
  is: 45801999999999980000003
  says: "the supply here is 45,801 PELL"
  for: [evidence-3, notes]
- id: "peer-coredao"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "peers(uint32)(bytes32)"
  args: [30153]
  is: "0x0000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530"
  says: "a sender is set for CoreDAO, so its messages are accepted"
  for: [what, notes]
- id: "peer-bitlayer"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "peers(uint32)(bytes32)"
  args: [30314]
  is: "0x0000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530"
  says: "a sender is set for Bitlayer, so its messages are accepted"
  for: [what, notes]
- id: "peer"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [notes]
- id: "peer-arbitrum"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [notes]
- id: "peer-mantle"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "peers(uint32)(bytes32)"
  args: [30181]
  is: "0x0000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530"
  says: "a sender is set for Mantle, so its messages are accepted"
  for: [notes]
- id: "library-coredao"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8c08b6c290ca205d11b88b456ecb2ecd183ee530", 30153]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from CoreDAO counts"
  for: [evidence-2, notes]
- id: "library-bitlayer"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8c08b6c290ca205d11b88b456ecb2ecd183ee530", 30314]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Bitlayer counts"
  for: [evidence-2, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8c08b6c290ca205d11b88b456ecb2ecd183ee530", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [notes]
- id: "library-arbitrum"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8c08b6c290ca205d11b88b456ecb2ecd183ee530", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [notes]
- id: "library-mantle"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8c08b6c290ca205d11b88b456ecb2ecd183ee530", 30181]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Mantle counts"
  for: [notes]
- id: "verifiers-coredao"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee53000000000000000000000000000000000000000000000000000000000000075c9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from CoreDAO counts with one required verifier, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "verifiers-bitlayer"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530000000000000000000000000000000000000000000000000000000000000766a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Bitlayer counts with one required verifier, no optional one"
  for: [what, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee5300000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with 2 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers-arbitrum"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with 2 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers-mantle"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee53000000000000000000000000000000000000000000000000000000000000075e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Mantle counts with 2 required verifiers, no optional one"
  for: [notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"]
  is: "0x35e010ce360087dd36df8433374ece0858b63606"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x35e010ce360087dd36df8433374ece0858b63606"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008c08b6c290ca205d11b88b456ecb2ecd183ee530000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x35e010ce360087dd36df8433374ece0858b63606"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x35e010ce360087dd36df8433374ece0858b63606"
  min: 25
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x8c08b6c290ca205d11b88b456ecb2ecd183ee530"
  fn: "owner()(address)"
  is: "0xc094d6f90cffd607fa0359f3c2c8f245f75fab94"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork for BNB Chain: minted with test keys, and refused with one verifier missing"
  for: [evidence-3, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "owner-owners"
  call: "0xc094d6f90cffd607fa0359f3c2c8f245f75fab94"
  fn: "getOwners()(address[])"
  is: ["0xaa48302bc82e1a13d44a5ac5c81179bad714502a", "0x7c49d0b8ef7573a7e7cb1f0b9ae9931ced0c1bee", "0x9087bddfe3a56bdaf8b55317011df86bf8f12378", "0x32b9890a7208a1f8ccecf8ffa2c7d77e74f5ea58", "0x0c1b8fd34ee015ffebba20099909934d906affb5"]
  says: "the owners of that Safe"
  for: [notes]
- id: "owner-threshold"
  call: "0xc094d6f90cffd607fa0359f3c2c8f245f75fab94"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [notes]
- id: "owner-owner-1"
  code: "0xaa48302bc82e1a13d44a5ac5c81179bad714502a"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "owner-owner-2"
  code: "0x7c49d0b8ef7573a7e7cb1f0b9ae9931ced0c1bee"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "owner-owner-3"
  code: "0x9087bddfe3a56bdaf8b55317011df86bf8f12378"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "owner-owner-4"
  code: "0x32b9890a7208a1f8ccecf8ffa2c7d77e74f5ea58"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "owner-owner-5"
  code: "0x0c1b8fd34ee015ffebba20099909934d906affb5"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "flow-setter"
  source: "0xa6c00c534f2d92cdd30bee48797d7a7096a71289"
  file: "contracts/PellOFTAdapter.sol"
  line: 28
  has: "function setFlowLimit(uint256 flowLimit_) external onlyOwner {"
  says: "the owner sets the flow limit"
  for: [notes]
- id: "mint-role"
  source: "0xc65d8d96cdddb31328186efa113a460b0af9ec63"
  file: "contracts/tokens/PELL.sol"
  line: 28
  has: "function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {"
  says: "only the adapter's role can mint PELL"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on BNB Chain, Arbitrum, CoreDAO and Bitlayer the other end mints and burns and holds none; the Mantle peer has no code"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CoreDAO and Bitlayer need two verifier keys (one verifier), or one forged key of the delegate 0x35e010ce, a plain key, which can switch the verifiers first; the flow limit is 2.1M PELL per six hours."
  claims: "d7ba82f203b728d2fd483739ad609c883aac210525a1c2526600ef23e1ecef21"
related: []
---

## What happens

This LayerZero bridge mints PELL when a message from CoreDAO or Bitlayer says so. Two forged verifier keys on either route are enough, or one forged key of the delegate 0x35e010ce, a plain key, which can switch the verifiers first. They mint up to 2,100,000 PELL every six hours, the flow limit.

## Evidence

- [Its code](https://etherscan.io/address/0xa6c00c534f2d92cdd30bee48797d7a7096a71289#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x35e010ce360087dd36df8433374ece0858b63606) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from CoreDAO or Bitlayer through once one verifier has signed it; a message from BNB Chain needs two.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt) on the BNB Chain route, test keys in the verifiers' place mint 45,801 PELL, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at PellOFTAdapter.sol line 65.

Its own `_credit` adds each mint to the epoch's inflow (line 64), which may not pass the flow limit, 2,100,000 PELL per six hours, beyond what flowed out that epoch; none is used at the block. The owner sets the limit.

Peers are set for 5 chains; the run uses BNB Chain. From CoreDAO or Bitlayer one verifier must sign, two keys in all; from Mantle two must sign, three keys; from BNB Chain or Arbitrum two must sign, four keys. Who can change it: 0x35e010ce, a plain account, sets the verifiers; its owner 0xc094d6f9, a Safe that needs 3 of its 5 owners, sets the flow limit, senders and delegate.

A shorter way in: the account's own key can name other verifiers at once (switch). That is fewer than the two keys the verifiers need.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 1,382 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xa6c00c534f2d92cdd30bee48797d7a7096a71289
- EIP-1967 admin slot at block 26,740,000: 0xf16f0ab6fd6046b62495a63d4a15aed8d6f83294
- Etherscan for 0x8c08b6c290ca205d11b88b456ecb2ecd183ee530: verified, name TransparentUpgradeableProxy
- Sourcify for 0xa6c00c534f2d92cdd30bee48797d7a7096a71289: verified, name PellOFTAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract holds; the run minted the supply again, not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: CoreDAO and Bitlayer need one verifier (two keys); Mantle two (three); BNB Chain and Arbitrum two (four).
- Fewest keys: two, through CoreDAO or Bitlayer (verifiers-coredao, quorum-589dedbd); the delegate 0x35e010ce needs one key, fewer than that (delegate, switch).
- Guards: the flow limit is 2,100,000 PELL per six hours, set by the owner (flow-setter); owner Safe 3 of 5. PELL's mint needs the adapter's role (mint-role).
- Where forged PELL can go: nowhere that pays out something else; BNB Chain, Arbitrum, CoreDAO and Bitlayer mint and burn and hold none; the Mantle peer has no code (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the owner Safe, the flow limit's setter and where forged PELL can go (#7428).
- 2027-01-02: every open route read; the card now names CoreDAO and Bitlayer, whose one verifier needs two keys, the fewest (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
