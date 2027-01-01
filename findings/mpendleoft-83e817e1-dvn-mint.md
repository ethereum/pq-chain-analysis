---
id: mpendleoft-83e817e1-dvn-mint
format: 2
title: "Forged bridge messages mint mPendleOFT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  name: "mPendleOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x83e817e1574e2201a005ec0f7e700ed5606f555e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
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
- id: mint
  source: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  file: "@layerzerolabs/solidity-examples/contracts/token/oft/v2/OFTV2.sol"
  line: 40
  has: '_mint(_toAddress, _amount);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  fn: "symbol()(string)"
  is: "mPendleOFT"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  fn: "totalSupply()(uint256)"
  is: 917408564811428763467006
  says: "the supply here is 917,408 mPendleOFT"
  for: [evidence-3, notes]
- id: remote
  call: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [110]
  is: "0xb688ba096b7bb75d7841e47163cd12d18b36a5bf83e817e1574e2201a005ec0f7e700ed5606f555e"
  says: "a sender is trusted on Arbitrum, LayerZero v1 chain 110, so its messages are accepted"
  for: [what, notes]
- id: version
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x83e817e1574e2201a005ec0f7e700ed5606f555e"]
  is: 5
  says: "the token takes messages through library version 5 of LayerZero's first endpoint"
  for: [notes]
- id: library
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x83e817e1574e2201a005ec0f7e700ed5606f555e"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that library, ReceiveUln301, which counts a message once the verifiers in its settings have signed it"
  for: [evidence-2, notes]
- id: verifiers
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa900000000000000000000000083e817e1574e2201a005ec0f7e700ed5606f555e000000000000000000000000000000000000000000000000000000000000006e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: ecdsa-38027580
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: ecdsa-589dedbd
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: ecdsa-a4fe5a5b
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: ecdsa-a59ba433
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: owner
  call: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  fn: "owner()(address)"
  is: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  says: "the owner, who may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  is: "0x"
  says: "called by the owner, the token sets a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x83e817e1574e2201a005ec0f7e700ed5606f555e"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: owner-threshold
  call: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that needs this many signatures"
  for: [notes]
- id: owner-owners
  call: "0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866"
  fn: "getOwners()(address[])"
  is: ["0x1fea50c1fcead0b583f02f55044f229543d3533a", "0xdbab20bfb67497df4f506d6f57fe5a91a7be70dc", "0x49c7602d0366cb07377a036601228e0b9150a9b2", "0x4c626bf3e7a01867658dac228ba0750f24fd8b39", "0xdc7c4497848a47ad631633dfdceafc6a075ee09b", "0x5ee1f0cc33f0a9b4eb7e153a497243b09a578ce7", "0xc26afb02a918940760b0da79cc10ede68962500f"]
  says: "the Safe's owners"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/run-6.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/MintersBelow6.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read on the node: library, route settings, four verifiers' quorums (six keys) and ECDSA lines, the mint line, the 3-of-7 Safe that sets verifiers; the run mints with test keys and refuses one short"
  claims: "176500cafb02ceade983605d13aa5a80fc761ac4c2a3a899dc1f318fe9d42c91"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

mPendleOFT is a token on LayerZero's first endpoint: it mints mPendleOFT when a message from Arbitrum says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x83e817e1574e2201a005ec0f7e700ed5606f555e#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Arbitrum through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/run-6.txt), test keys in the verifiers' place mint 917,408 mPendleOFT. Before, the supply was 917,408.

## Reviewer notes

### Mechanism

LayerZero's first endpoint takes this token's messages through ReceiveUln301 (version 5). That library counts a packet once the verifiers in the token's settings have signed its header and payload; the route's executor then delivers it, and the token checks the sender it trusts for that chain and mints at OFTV2.sol line 40. On the route run, Arbitrum, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xf433c2a2, a Safe that needs 3 of its 7 owners, owns the token and sets its verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 17,977 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xf433c2a2d6facecdd9edd7b8ce9ceaab96f41866
- Sourcify for 0x83e817e1574e2201a005ec0f7e700ed5606f555e: verified, name mPendleOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 917,408 mPendleOFT; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
