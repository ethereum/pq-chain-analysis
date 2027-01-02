---
id: locksteptoken-5f9314ff-dvn-mint
format: 2
title: "Forged bridge messages mint Ξ without backing"
status: candidate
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
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of Ξ: it mints Ξ when a message from BNB Chain says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers two keys mints Ξ at will.

## Evidence

- [Its code](https://etherscan.io/address/0x5f9314ff28817500bf3c556f372766e7919dc8f6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2b439e3bcb24a5832811977dcffcbafccd52c809/message-minters-below-33/run-1.txt), test keys in the verifiers' place mint 1,000,000,000 Ξ; the balances on Ethereum add up to 857,747,467.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 3 chains; the run uses BNB Chain. Who can change it: nobody. Its owner, the launch factory 0x75831a60, set the delegate to the dead address at launch and has no other call that names one, so nobody can call setConfig, setReceiveLibrary or setDelegate. The receive library and its verifiers are the app's own setting, so a change of LayerZero's default does not reach it.

Rating: a forged mint creates new units, so the loss falls on holders by dilution and on whoever buys the minted tokens. Nothing in the token's administration can change the verifiers, and the only fix is a new token holders move to: HIGH. The verifiers' own admins are outside the token's administration, which is no fix.

### Checks

- eth_getCode at block 26,740,000: 13,332 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x75831a60b2fbe664e558e75d07cec63dedcd01d9
- Sourcify for 0x5f9314ff28817500bf3c556f372766e7919dc8f6: verified, name LockstepToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply the platform reports; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Peers on other chains (record: check peers-read), read with public RPCs on 2027-01-02: on BNB Chain, Base and Robinhood, token() is the peer itself and its own balance is 0, so those peers burn and mint and hold no escrow.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token.
