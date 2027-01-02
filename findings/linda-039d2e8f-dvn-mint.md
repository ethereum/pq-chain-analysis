---
id: linda-039d2e8f-dvn-mint
format: 2
title: "Forged bridge messages mint LINDA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged keys mint tokens and release locked originals; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  name: "Linda"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x039d2e8f097331278bd6c1415d839310e0d5ece4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1922c71c62fb8e15c81e779d0791a1ed5016e344"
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
  source: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  file: "contracts/Linda.sol"
  line: 450
  has: "_mint(_to, amountToCreditLDAfterFee);"
  says: "a delivered transfer mints the amount the message states, less the fee"
  for: [what, evidence-1]
- id: "fee"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "bridgeInFee()(uint256)"
  is: 5
  says: "the fee on what arrives is 5 in 10,000"
  for: [evidence-1, notes]
- id: "symbol"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "symbol()(string)"
  is: "LINDA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "totalSupply()(uint256)"
  is: 5756773563586280532000000000
  says: "the supply here is 5,756,773,563 LINDA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "peers(uint32)(bytes32)"
  args: [30183]
  is: "0x000000000000000000000000f2dd6dd5410f15e0e7b5cfff6a655d70484e3099"
  says: "a sender is set for Linea, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x039d2e8f097331278bd6c1415d839310e0d5ece4", 30183]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Linea counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000039d2e8f097331278bd6c1415d839310e0d5ece400000000000000000000000000000000000000000000000000000000000075e7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Linea counts with four required verifiers, no optional one"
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
  args: ["0x039d2e8f097331278bd6c1415d839310e0d5ece4"]
  is: "0x1922c71c62fb8e15c81e779d0791a1ed5016e344"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000039d2e8f097331278bd6c1415d839310e0d5ece4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1922c71c62fb8e15c81e779d0791a1ed5016e344"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000039d2e8f097331278bd6c1415d839310e0d5ece4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x1922c71c62fb8e15c81e779d0791a1ed5016e344"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x1922c71c62fb8e15c81e779d0791a1ed5016e344"
  min: 17
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "owner()(address)"
  is: "0x1922c71c62fb8e15c81e779d0791a1ed5016e344"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork (test_039d2e8f): minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "ecdsa-38027580"
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: "ecdsa-589dedbd"
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: "ecdsa-a4fe5a5b"
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: "ecdsa-a59ba433"
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: "owner-setpeer"
  source: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol"
  line: 43
  has: "function setPeer(uint32 _eid, bytes32 _peer) public virtual onlyOwner {"
  says: "the owner sets the peer for a route"
  for: [notes]
- id: "owner-setdelegate"
  source: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppCore.sol"
  line: 67
  has: "function setDelegate(address _delegate) public onlyOwner {"
  says: "the owner can name another delegate, which sets the verifiers"
  for: [justification, notes]
- id: "owner-inspector"
  source: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFTCore.sol"
  line: 80
  has: "function setMsgInspector(address _msgInspector) public virtual onlyOwner {"
  says: "the owner can set a message inspector"
  for: [notes]
- id: "inspector"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "msgInspector()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no message inspector is set"
  for: [notes]
- id: "no-pause"
  selector: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "pause()"
  absent: true
  says: "the code has no pause function"
  for: [notes]
- id: "no-cap"
  selector: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "cap()"
  absent: true
  says: "the code has no supply cap function"
  for: [notes]
- id: "fee-mint"
  source: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  file: "contracts/Linda.sol"
  line: 449
  has: "_mint(liquidityWallet, fee);"
  says: "the fee is minted to the liquidity wallet and the rest to the receiver"
  for: [what, evidence-1, notes]
- id: "fee-setter"
  source: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  file: "contracts/Linda.sol"
  line: 206
  has: "function setBridgeInFee(uint256 _amount) external onlyOwner {"
  says: "the owner sets the inbound bridge fee"
  for: [notes]
- id: "liquidity-wallet"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "liquidityWallet()(address)"
  is: "0x80d47ef41e415bdb23e87a383e97ad133c2d0fce"
  says: "the liquidity wallet receives the bridge fee"
  for: [notes]
- id: "self-balance"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "balanceOf(address)(uint256)"
  args: ["0x039d2e8f097331278bd6c1415d839310e0d5ece4"]
  is: 4226687613910817885987788
  says: "the contract holds 4,226,687 LINDA of its own token, unpriced"
  for: [notes]
- id: "out-fee"
  call: "0x039d2e8f097331278bd6c1415d839310e0d5ece4"
  fn: "bridgeOutFee()(uint256)"
  is: 20
  says: "sending LINDA home charges 0.2%"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9cbe75635c14b849ebda894cedadea66d479d577/minter-homes-7429/README.md"
  says: "on Linea the bridge locks 12.59 billion LINDA and pays them out to whoever sends LINDA home"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-d270-7737-bae0-7555104d50ad, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every re-runnable check holds at block 26,740,000: four ECDSA verifiers with quorums 2,2,1,1 (six keys), a live delegate key switches them, the fee mints to its liquidity wallet, and Linea's bridge releases 12.59 billion LINDA sent home."
  claims: "eb3c2f81c07b14776752eb21b1a0402fa4ed58e95669539bb7f700c9346b9ccc"
- who: "skylenet:T-01a2d444-d270-7737-bae0-7555104d50ad, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,740,000: four ECDSA verifiers, quorums 2,2,1,1 (six keys); one plain key, the delegate, switches them, fewer than the six the front names; the fee and Linea's 12.59 billion release stand."
  claims: "9c33cc4c55542b92465d5c8dde43fc9abbbada0b3887b41d6a53a742eb0590f1"
related: []
---

## What happens

This bridge mints LINDA when a message from Linea says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints LINDA at will, and sent home to Linea, releases the 12.59 billion LINDA locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x039d2e8f097331278bd6c1415d839310e0d5ece4#code) mints whatever amount a delivered message states, less a 0.05% fee it mints to its liquidity wallet.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Linea through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place grow the supply by 5,756,773,563 LINDA, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints in its own `_credit` (Linda.sol lines 441 to 456, which replaces the library's): it mints 5 in 10,000 of the amount to its liquidity wallet (line 449) and the rest to the receiver (line 450), which is why the run's stranger got slightly less than the supply grew by. The owner sets the inbound fee (at most 0.10%), the liquidity wallet, the peer and the delegate; no cap, pause or rate-limit function exists in the code, and no message inspector is set.

A sender is set for one chain, Linea, its only route. Who can change it: 0x1922c71c, a plain account that has sent 17 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 21,545 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x1922c71c62fb8e15c81e779d0791a1ed5016e344
- Sourcify for 0x039d2e8f097331278bd6c1415d839310e0d5ece4: verified, name Linda
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds; LINDA has no price here (it holds 4,226,687 LINDA of its own token). The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- No pause function, rate limit or supply cap exists; no message inspector is set. The owner can set the peer, the delegate and a message inspector, and sets the inbound fee and liquidity wallet.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the six keys the verifiers need.
- Where forged LINDA can go: its bridge on Linea locks 12.59 billion LINDA and pays them out to whoever sends LINDA home, 5% to its owner and the rest to the sender less the token's 1.5% transfer fee. That message is genuine, so no further key is needed; sending LINDA home from Ethereum is accepted (home, read on Linea on 2 January 2027).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the guards, the shorter way in and where forged LINDA goes (#7429).
