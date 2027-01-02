---
id: testcrosstoken-7bbcf1b6-dvn-mint
format: 2
title: "Forged bridge messages mint PRFI without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  name: "TestCrossToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7bbcf1b600565ae023a1806ef637af4739de3255#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x24bdd195378ab4ce4d353bb9f19dc36b30bb4540"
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
  source: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "symbol()(string)"
  is: "PRFI"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "totalSupply()(uint256)"
  is: 2405434315000000000000
  says: "the supply here is 2,405 PRFI"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7bbcf1b600565ae023a1806ef637af4739de3255", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x7bbcf1b600565ae023a1806ef637af4739de3255"]
  is: "0x24bdd195378ab4ce4d353bb9f19dc36b30bb4540"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x24bdd195378ab4ce4d353bb9f19dc36b30bb4540"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x24bdd195378ab4ce4d353bb9f19dc36b30bb4540"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x24bdd195378ab4ce4d353bb9f19dc36b30bb4540"
  min: 10
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "owner()(address)"
  is: "0x24bdd195378ab4ce4d353bb9f19dc36b30bb4540"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork (test_7bbcf1b6): minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "ecdsa-373a6e5c"
  source: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-38027580"
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-a4fe5a5b"
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "ecdsa-a59ba433"
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "owner-mint"
  source: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  file: "contracts/cross-chain/CrossToken.sol"
  line: 22
  has: "function mint(address to, uint256 amount) external onlyOwner {"
  says: "the owner may also mint PRFI directly, with one key"
  for: [what, notes]
- id: "owner-setpeer"
  source: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 43
  has: "function setPeer(uint32 _eid, bytes32 _peer) public virtual onlyOwner {"
  says: "the owner sets the peer for a route"
  for: [notes]
- id: "owner-setdelegate"
  source: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 80
  has: "function setDelegate(address _delegate) public onlyOwner {"
  says: "the owner can name another delegate, which sets the verifiers"
  for: [justification, notes]
- id: "owner-inspector"
  source: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  file: "@layerzerolabs/oft-evm/contracts/OFTCore.sol"
  line: 96
  has: "function setMsgInspector(address _msgInspector) public virtual onlyOwner {"
  says: "the owner can set a message inspector"
  for: [notes]
- id: "inspector"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "msgInspector()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no message inspector is set"
  for: [notes]
- id: "no-pause"
  selector: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "pause()"
  absent: true
  says: "the code has no pause function"
  for: [notes]
- id: "no-cap"
  selector: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "cap()"
  absent: true
  says: "the code has no supply cap function"
  for: [notes]
- id: "peer-30184"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "peer-30365"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "peers(uint32)(bytes32)"
  args: [30365]
  is: "0x00000000000000000000000081b244d0be055ef3bef1b09b7826cc2b108b2cbd"
  says: "a sender is set for XDC, so its messages are accepted"
  for: [what, notes]
- id: "peer-30367"
  call: "0x7bbcf1b600565ae023a1806ef637af4739de3255"
  fn: "peers(uint32)(bytes32)"
  args: [30367]
  is: "0x0000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255"
  says: "a sender is set for Hyperliquid, so its messages are accepted"
  for: [what, notes]
- id: "library-30184"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7bbcf1b600565ae023a1806ef637af4739de3255", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "library-30365"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7bbcf1b600565ae023a1806ef637af4739de3255", 30365]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from XDC counts"
  for: [evidence-2, notes]
- id: "library-30367"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7bbcf1b600565ae023a1806ef637af4739de3255", 30367]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Hyperliquid counts"
  for: [evidence-2, notes]
- id: "verifiers-30184"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007bbcf1b600565ae023a1806ef637af4739de325500000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "verifiers-30365"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255000000000000000000000000000000000000000000000000000000000000769d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from XDC counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "verifiers-30367"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007bbcf1b600565ae023a1806ef637af4739de3255000000000000000000000000000000000000000000000000000000000000769f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Hyperliquid counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2, notes]
- id: "ecdsa-589dedbd"
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: "contracts/uln/dvn/MultiSig.sol"
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9cbe75635c14b849ebda894cedadea66d479d577/minter-homes-7429/README.md"
  says: "the other ends on Arbitrum, Base, XDC and Hyperliquid mint too and hold none locked"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every re-runnable check holds at block 26,740,000: four ECDSA verifiers (five keys), the delegate's key switches them and can mint PRFI directly, and the other ends mint and hold nothing locked."
  claims: "b7da228436ecdb5c33469c6b6c67a02586ff6a5ed3ac6585ac469a1a35c02383"
- who: "skylenet:T-01a2d444-d270-7737-bae0-7555104d50ad, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,740,000: Arbitrum, Base and Hyperliquid need five ECDSA keys (weakest), XDC six; one plain key, the delegate, switches them and mints, fewer than the five the front names; other ends hold nothing."
  claims: "a9958b88d155e9a06aeca32127e56ca4fbc5649cf093aea47571f6f4c5166744"
related: []
---

## What happens

This contract is the LayerZero bridge of PRFI: it mints PRFI on a message from Arbitrum, Base, Hyperliquid or XDC. Arbitrum, Base and Hyperliquid need four verifiers, five ECDSA keys; XDC needs six. A quantum attacker who recovers five keys mints PRFI at will; the owner's key alone can also mint.

## Evidence

- [Its code](https://etherscan.io/address/0x7bbcf1b600565ae023a1806ef637af4739de3255#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum, Base or Hyperliquid through once four verifiers have signed it: five ECDSA keys. On XDC four other verifiers need six.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 2,405 PRFI, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85 (its `_credit`), with no cap, pause or rate-limit function in the code and no message inspector set. The owner sets the peer and the delegate, can set a message inspector, and can also mint PRFI directly (CrossToken.sol line 22).

Peers are set for 4 chains: Arbitrum, Base, XDC and Hyperliquid. Arbitrum, Base and Hyperliquid each require four verifiers (373a6e5c, 38027580, a4fe5a5b and a59ba433; quorums 1, 2, 1, 1: five keys); XDC requires 38027580, 589dedbd, a4fe5a5b and a59ba433 (quorums 2, 2, 1, 1: six keys). The run uses Arbitrum. Who can change it: 0x24bdd195, a plain account that has sent 10 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,632 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x24bdd195378ab4ce4d353bb9f19dc36b30bb4540
- Sourcify for 0x7bbcf1b600565ae023a1806ef637af4739de3255: verified, name TestCrossToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- No pause function, rate limit or supply cap exists; no message inspector is set. The owner can set the peer, the delegate and a message inspector, and can mint PRFI directly.
- A shorter way in: the account's own key can name other verifiers at once (switch), and can mint PRFI directly; it is ECDSA too, and one key is fewer than the five the verifiers need.
- Where forged PRFI can go: nowhere that pays out something else; on Arbitrum, Base, XDC and Hyperliquid the other ends mint too and hold none locked. Sending PRFI home from Ethereum is accepted (home, read on 2 January 2027).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the guards, the owner's mint, the shorter way in and where forged PRFI goes (#7429).
