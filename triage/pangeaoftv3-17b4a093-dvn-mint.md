---
id: pangeaoftv3-17b4a093-dvn-mint
format: 2
title: "Forged bridge messages mint the launch token called 1 without backing"
status: candidate
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; the launch factory pinned the verifiers for good."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"
  name: "PangeaOFTV3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x626817a58717d9e4f06548bff4db9256b7a6bd53"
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
  source: "0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"
  fn: "symbol()(string)"
  is: "1"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"
  fn: "totalSupply()(uint256)"
  is: 1023761086027975772
  says: "the supply here is 1,023,761,086 1"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000f7cf89369bd84ebfdfa40f47538cc4c32212b6ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000017b4a0931fefbe9c7a77e5543dde23b1ca5046ea0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000006a9f3126c0ea3eeb9cbe53205175c9673da6565f000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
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
- id: "quorum-6a9f3126"
  call: "0x6a9f3126c0ea3eeb9cbe53205175c9673da6565f"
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
  args: ["0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"]
  is: "0x228cf77d91f7edd0c69538336196ca0acacca30e"
  says: "the endpoint lets the launch factory, its delegate, set the verifiers"
  for: [justification, notes]
- id: "factory-pins"
  source: "0x228cf77d91f7edd0c69538336196ca0acacca30e"
  file: "src/v3/LaunchFactoryBaseV3.sol"
  lines: [145, 151]
  has: "LaunchOwner has no way to change the delegate"
  says: "the factory's source says it pins each route at launch and the LaunchOwner cannot change the delegate"
  for: [justification, action, notes]
- id: "owner"
  call: "0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"
  fn: "owner()(address)"
  is: "0x626817a58717d9e4f06548bff4db9256b7a6bd53"
  says: "the token's owner is its LaunchOwner contract"
  for: [justification, notes]
- id: "owner-no-delegate"
  bytecode: "0x626817a58717d9e4f06548bff4db9256b7a6bd53"
  has: "ca5eb5e1"
  absent: true
  says: "the LaunchOwner's code has no setDelegate selector, so it cannot name another delegate"
  for: [justification, notes]
- id: "owner-sealed"
  call: "0x626817a58717d9e4f06548bff4db9256b7a6bd53"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [notes]
- id: "local-supply"
  call: "0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea"
  fn: "localSupply()(uint256)"
  is: 1042633821726617000
  says: "the balances on Ethereum add up to this; totalSupply() is the figure the platform reports"
  for: [evidence-3, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3c732d235909ae8cc7404eae04f22b3fb2bd6a23/message-minters-below-41/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3c732d235909ae8cc7404eae04f22b3fb2bd6a23/message-minters-below-41/MintersBelow41.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3c732d235909ae8cc7404eae04f22b3fb2bd6a23/message-minters-below-41/peers.md"
  says: "on every EVM peer token() is the peer itself with a balance of 0; the Solana peer is not read"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of 1: it mints 1 when a message from BNB Chain says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers two keys mints 1 at will.

## Evidence

- [Its code](https://etherscan.io/address/0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/3c732d235909ae8cc7404eae04f22b3fb2bd6a23/message-minters-below-41/run-1.txt), test keys in the verifiers' place mint 1,023,761,086 1; the balances on Ethereum add up to 1,042,633,821.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains; the run uses BNB Chain. Who can change it: nobody. The endpoint lets the delegate, the launch factory 0x228cf77d, set the verifiers; its source says it pins each route at launch and cannot change one afterwards. The owner, a LaunchOwner contract 0x626817a5, has no setDelegate and its peers are sealed.

Rating: the token holds nothing; a forged mint creates new units, so the loss falls on holders by dilution and on whoever buys the minted tokens. Nothing in the token's administration can change the verifiers, and the only fix is a new token holders move to: HIGH, as for PANGEA (pangeaoft-6434e57e). The verifiers' own admins are outside the token's administration, which is no fix.

### Checks

- eth_getCode at block 26,740,000: 14,448 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,740,000: 0x626817a58717d9e4f06548bff4db9256b7a6bd53
- Sourcify for 0x17b4a0931fefbe9c7a77e5543dde23b1ca5046ea: verified, name PangeaOFTV3
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply the platform reports; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Peers on other chains (record: check peers-read), read with public RPCs on 2027-01-02: on BNB Chain, Base and Robinhood, token() is the peer itself and its own balance is 0, so those peers burn and mint and hold no escrow. The Solana peer (eid 30168) is not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token; the Solana peer is a question.

### Questions

- Is the Solana peer (eid 30168) a lockbox holding real tokens? Nothing here reads it. If it is, forged tokens minted here and sent there redeem it, which makes this CRITICAL by the home-lockbox rule (#7524).
