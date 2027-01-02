---
id: omni2-e76b4bd9-dvn-mint
format: 2
title: "Forged LayerZero messages mint OMNI2.0 without backing"
status: candidate
severity: HIGH
justification: "Forged verifier keys mint OMNI2.0 at will; its owner is renounced, so its administration cannot switch the verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  name: "OMNI2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask LayerZero to set post-quantum default verifiers once they exist, or move holders to a new token; this app's owner is renounced."
evidence_level: executed
checks:
- id: "mint"
  source: "0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  file: "OMNI2.sol"
  line: 2267
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  fn: "token()(address)"
  is: "0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  says: "it is the token itself, OMNI2.0"
  for: [what]
- id: "supply"
  call: "0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  fn: "totalSupply()(uint256)"
  is: 230999001000000000000000000
  says: "the supply here is 230,999,001 OMNI2.0"
  for: [evidence-3, notes]
- id: "remote"
  call: "0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [102]
  is: "0xb259b03faa5ce9cb26ccee0c56171bdb6fe51d00e76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  says: "a sender is trusted on BNB Chain"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000e76b4bd9b889e34c4b7d9ce888ec2c3954f980c90000000000000000000000000000000000000000000000000000000000000066"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts once four verifiers confirm it"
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
- id: "owner"
  call: "0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "its owner: none, ownership was renounced"
  for: [justification, action, notes]
- id: "app-config"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x39e3f938000000000000000000000000e76b4bd9b889e34c4b7d9ce888ec2c3954f980c90000000000000000000000000000000000000000000000000000000000000066"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the app set no verifiers of its own, so the route follows the library's default"
  for: [justification, action, notes]
- id: "library-owner"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "the owner of LayerZero's library, who sets the default"
  for: [justification, action, notes]
- id: "default-switch"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  is: "0x"
  says: "called by that owner, a new default for BNB Chain is set"
  for: [justification, action]
- id: "default-switch-other"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/Lz1Minters2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/72282c222b6656bab11e50d8a8215a0849952a4a/minter-peer-escrow/peers.md"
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

This LayerZero v1 bridge mints OMNI2.0 when a message from BNB Chain says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints OMNI2.0 at will.

## Evidence

- [Its code](https://etherscan.io/address/0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9#code) mints whatever amount a delivered transfer states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt), test keys in the verifiers' place mint 230,999,001 OMNI2.0, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (OMNI2.sol line 2267). The route from BNB Chain needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: nobody on the app's side: its ownership is renounced and it set no verifiers of its own, so the route follows ReceiveUln301's default, which the library's owner 0xbe010a7e (a contract of 7,197 bytes) can change in one call.

Rating: nobody in the app's own administration can switch the verifiers. LayerZero's default is shared infrastructure: its owner's setting could be made, but it counts only from the day LayerZero says it will (census, 2027-01-02). HIGH.

### Checks

- eth_getCode at block 26,740,000: 17,587 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xe76b4bd9b889e34c4b7d9ce888ec2c3954f980c9: verified, name OMNI2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: other routes, and a pause by the team.
- Peers on other chains (record: check peers-read), read with public RPCs on 2027-01-02: on BNB Chain, Polygon and Optimism, token() is the peer itself and its own balance is 0, so those peers burn and mint and hold no escrow.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: HIGH on the census's ruling (via the lead on #6611): a messaging layer's operator is shared infrastructure, not the app's administration.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token.
