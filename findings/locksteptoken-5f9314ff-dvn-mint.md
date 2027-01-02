---
id: locksteptoken-5f9314ff-dvn-mint
format: 2
title: "Forged bridge messages mint Ξ without backing"
status: confirmed
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; its launch factory set the delegate to the dead address for good."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  name: "LockstepToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5f9314ff28817500bf3c556f372766e7919dc8f6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x75831a60b2fbe664e558e75d07cec63dedcd01d9"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a token whose verifiers can switch to post-quantum ones; nobody can change this token's verifiers."
evidence_level: executed
checks:
- id: "mint"
  source: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  fn: "symbol()(string)"
  is: "Ξ"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  fn: "totalSupply()(uint256)"
  is: 1000000000000000000000000000
  says: "the supply here is 1,000,000,000 Ξ"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f6"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5f9314ff28817500bf3c556f372766e7919dc8f6", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with 0 required verifiers, and two of 4 optional"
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
  args: ["0x5f9314ff28817500bf3c556f372766e7919dc8f6"]
  is: "0x000000000000000000000000000000000000dead"
  says: "the delegate is the dead address, so nobody may change the library or the verifiers"
  for: [justification, action, notes]
- id: "owner"
  call: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  fn: "owner()(address)"
  is: "0x75831a60b2fbe664e558e75d07cec63dedcd01d9"
  says: "the token's owner is its launch factory"
  for: [justification, notes]
- id: "factory-dead-delegate"
  source: "0x75831a60b2fbe664e558e75d07cec63dedcd01d9"
  file: "src/LockstepFactory.sol"
  lines: [432, 434]
  has: "LockstepToken(token).setDelegate(DEAD);"
  says: "at launch the factory sets the endpoint delegate to the dead address for good"
  for: [justification, action, notes]
- id: "local-supply"
  call: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  fn: "localSupply()(uint256)"
  is: 857747467703018999999985789
  says: "the balances on Ethereum add up to this; totalSupply() is the figure the platform reports"
  for: [evidence-3, notes]
- id: "app-config"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x39e3f9380000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "these verifiers are the app's own setting, not LayerZero's default, so a change of the default does not reach it"
  for: [justification, action, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/MintersBelow33.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0015bda9e930cf170c5b6525d31e1e78ff783207/message-minters-peers-35/xi-peers.md"
  says: "on every EVM peer token() is the peer itself with a balance of 0"
  for: [notes]
- id: "peer-base"
  call: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f6"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "peer-robinhood"
  call: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x0000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f6"
  says: "a sender is set for Robinhood, so its messages are accepted"
  for: [what, notes]
- id: "library-base"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5f9314ff28817500bf3c556f372766e7919dc8f6", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "library-robinhood"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5f9314ff28817500bf3c556f372766e7919dc8f6", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Robinhood counts"
  for: [evidence-2, notes]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f600000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with 0 required verifiers, and two of 4 optional"
  for: [what, evidence-2, justification]
- id: "verifiers-robinhood"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f600000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Robinhood counts with 0 required verifiers, and two of 2 optional"
  for: [what, evidence-2, justification]
- id: "factory-owner"
  call: "0x75831a60b2fbe664e558e75d07cec63dedcd01d9"
  fn: "owner()(address)"
  is: "0x17de200ac6b555fe9faf8482c9b1be8f950b96f7"
  says: "the factory's owner is a plain account, which cannot name the token's delegate or config"
  for: [justification, action, notes]
- id: "factory-pending-owner"
  call: "0x75831a60b2fbe664e558e75d07cec63dedcd01d9"
  fn: "pendingOwner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no ownership change of the factory is pending"
  for: [notes]
- id: "factory-owner-code"
  code: "0x17de200ac6b555fe9faf8482c9b1be8f950b96f7"
  is: "empty"
  says: "the factory's owner is a plain key"
  for: [notes]
- id: "factory-receive-gas"
  source: "0x75831a60b2fbe664e558e75d07cec63dedcd01d9"
  file: "src/LockstepFactory.sol"
  line: 340
  has: "LockstepToken(token).setEnforcedOptions("
  says: "the only call the factory makes on a live token sets the gas floor, not the verifiers"
  for: [justification, action, notes]
- id: "deployer-not-factory"
  source: "0xebfec8a9ea678432587856c9d0612c98e82257f2"
  file: "src/LockstepDeployer.sol"
  line: 49
  has: "if (msg.sender != factory) revert NotFactory();"
  says: "only the factory can call the deployer"
  for: [justification, notes]
- id: "deployer-create2"
  source: "0xebfec8a9ea678432587856c9d0612c98e82257f2"
  file: "src/LockstepDeployer.sol"
  line: 50
  has: "token = Create2.deploy(0, salt, abi.encodePacked(type(LockstepToken).creationCode, args));"
  says: "the deployer only CREATE2-deploys a new token, so it cannot reconfigure an existing one"
  for: [justification, notes]
- id: "token-sealed"
  source: "0x5f9314ff28817500bf3c556f372766e7919dc8f6"
  file: "src/LockstepToken.sol"
  lines: [194, 203]
  has: "revert Sealed();"
  says: "setPeer, setMsgInspector and setPreCrime revert sealed"
  for: [notes]
- id: "launch-pool"
  source: "0x75831a60b2fbe664e558e75d07cec63dedcd01d9"
  file: "src/LockstepFactory.sol"
  line: 448
  has: "uint256 positionId = _mintPosition(key, token, o, localSupply);"
  says: "the launch's local supply goes into a Uniswap v4 position held by the factory, a market pool"
  for: [notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005f9314ff28817500bf3c556f372766e7919dc8f6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account the endpoint refuses to set a config for this token"
  for: [notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/minter-routes-7573/routes.txt"
  says: "every route with its peer, library, verifiers and fewest keys; the delegate and owner"
  for: [what, notes]
- id: "routes-read"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/minter-routes-7573/README.md"
  says: "two keys on BNB Chain and Base, three on Robinhood; nobody can switch the verifiers"
  for: [what, justification, action, notes]
- id: "switch-read"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/33b0fb43c597d5aefe37d7b4da6f3f9e6d5a0b1b/minter-routes-7573/switch.txt"
  says: "the endpoint's setConfig passes from the delegate and is refused from another account; no library setter selector in the token or factory"
  for: [justification, action, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d66a-6298-7422-85b2-9556eecc139f, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All three routes read: BNB Chain and Base need two keys, Robinhood three; delegate 0xdead, factory has no setter path, no upgrade, launch pool is a market pool."
  claims: "20c3d6baa58c4b41c03dde83af7b83a4c6c9ffbacb2d8a3ed33a7e41b9e72e25"
related: []
---

## What happens

This contract is the LayerZero bridge of Ξ: it mints Ξ on a message from BNB Chain, Base or Robinhood. On BNB Chain and Base, two of four optional verifiers sign with ECDSA keys; the two quorum-1 verifiers need two keys, and Robinhood three. A quantum attacker who recovers two keys mints Ξ at will.

## Evidence

- [Its code](https://etherscan.io/address/0x5f9314ff28817500bf3c556f372766e7919dc8f6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain or Base through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt), test keys in the verifiers' place mint 1,000,000,000 Ξ; the balances on Ethereum add up to 857,747,467.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals the settings ask for; the token checks its sender and mints at OFT.sol line 85.

Peers are set for 3 chains (BNB Chain, Base, Robinhood); the run uses BNB Chain. Two keys on BNB Chain and Base, three on Robinhood (routes). Who can change it: nobody. The delegate is 0xdead; the owner is the launch factory 0x75831a60, which sets the delegate to 0xdead at launch (factory-dead-delegate) and has no other call that names setDelegate or a library config: its only call on a live token sets the gas floor (factory-receive-gas), its plain-key owner 0x17de200a has no pending owner (factory-owner, factory-owner-code, factory-pending-owner), and its deployer only CREATE2-deploys a new token (deployer-not-factory, deployer-create2). The receive library and its verifiers are the app's own setting, so a change of LayerZero's default does not reach it (app-config).

The launch pool is a market pool, not pooled value (launch-pool).

Rating: a forged mint creates new units, so the loss falls on holders by dilution and on buyers. Nothing in the token's administration can change the verifiers; the only fix is a new token holders move to: HIGH. The verifiers' own admins are outside its administration, which is no fix.

### Checks

- 13,332 bytes at block 26,740,000; proxy slots empty; no DELEGATECALL or upgrade selector
- owner(): 0x75831a60b2fbe664e558e75d07cec63dedcd01d9; verified on Sourcify as LockstepToken
- value: $0; `value.usd` is what the contract holds; the run minted the reported supply, and what the tokens would sell for was not measured.
- Refused in the run: one verifier short. Not run: the other routes on a fork, and a pause by the team (the token has no pause).
- Peers on other chains (peers-read), read on 2027-01-02: BNB Chain, Base and Robinhood burn and mint, balance 0, no escrow; no Solana peer.
- Routes at block 26,740,000 (routes): BNB Chain and Base two keys, Robinhood three; the run uses BNB Chain.
- Who can change the verifiers: delegate 0xdead (no code), owner factory 0x75831a60, plain-key owner 0x17de200a, no pending owner; the factory's only call on a live token sets the gas floor (switch-read).
- The launch pool is a market pool held by the factory (launch-pool), not pooled value.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token; no Solana peer.
- 2027-01-02: confirmed by a second reader; three routes read, the factory cannot switch the verifiers, and the launch pool is a market pool (#7573).
