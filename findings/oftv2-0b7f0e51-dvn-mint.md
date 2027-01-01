---
id: oftv2-0b7f0e51-dvn-mint
format: 2
title: "Forged bridge messages mint DMT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  name: "OFTV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9"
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
  source: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  file: "contracts/token/oft/v2/OFTV2.sol"
  line: 40
  has: '_mint(_toAddress, _amount);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  fn: "symbol()(string)"
  is: "DMT"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  fn: "totalSupply()(uint256)"
  is: 489607992678000000000000
  says: "the supply here is 489,607 DMT"
  for: [evidence-3, notes]
- id: remote
  call: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [110]
  is: "0xa9aa07f082d9c15d0b6d7e9e5b68b1f898399c290b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  says: "a sender is trusted on Arbitrum, LayerZero v1 chain 110, so its messages are accepted"
  for: [what, notes]
- id: version
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"]
  is: 5
  says: "the token takes messages through library version 5 of LayerZero's first endpoint"
  for: [notes]
- id: library
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that library, ReceiveUln301, which counts a message once the verifiers in its settings have signed it"
  for: [evidence-2, notes]
- id: verifiers
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000000b7f0e51cd1739d6c96982d55ad8fa634dd43a9c000000000000000000000000000000000000000000000000000000000000006e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-06559ee3
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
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
- id: ecdsa-06559ee3
  source: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: "this verifier recovers each signature with ECDSA"
  for: [what, justification, notes]
- id: ecdsa-373a6e5c
  source: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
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
  call: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  fn: "owner()(address)"
  is: "0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9"
  says: "the owner, who may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9"
  is: "0x"
  says: "called by the owner, the token sets a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: owner-threshold
  call: "0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that needs this many signatures"
  for: [notes]
- id: owner-owners
  call: "0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9"
  fn: "getOwners()(address[])"
  is: ["0x45931634c4496e9cdc3d0cca700a387d581b6009", "0x201598e7f51dd57ff41a1743abd5892eafed97a0", "0xa1d59233c5cda6b1af6a129c7e12c9ffba348eaa", "0x82ef0cbb725852d7cc30adea95415e23b8f433e3", "0x6e4d47dad1e97833f4ecb0ef56347ba8e6fd1c0e"]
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
  note: "tools/verify_card.py, another model, from --prepare: Re-read: four verifiers with one key each recover with ECDSA, the mint line, and the 3-of-5 Safe that sets verifiers; the run mints with four test keys and refuses one short"
  claims: "71ffbb8a435549dc63ab7cfb7c4735fd388c1e654384032aa8fa04d2afbef983"
related: [dvn-06559ee3-dvn-ecdsa-signers, dvn-06559ee3-rotate-signer-before-migrating, dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

DMT is a token on LayerZero's first endpoint: it mints DMT when a message from Arbitrum says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Arbitrum through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/run-6.txt), test keys in the verifiers' place mint 489,607 DMT. Before, the supply was 489,607.

## Reviewer notes

### Mechanism

LayerZero's first endpoint takes this token's messages through ReceiveUln301 (version 5). That library counts a packet once the verifiers in the token's settings have signed its header and payload; the route's executor then delivers it, and the token checks the sender it trusts for that chain and mints at OFTV2.sol line 40. On the route run, Arbitrum, that takes four required verifiers, no optional one: 0x06559ee3, 0x373a6e5c, 0xa4fe5a5b, 0xa59ba433. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x17d10bcb, a Safe that needs 3 of its 5 owners, owns the token and sets its verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 17,213 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x17d10bcbac2a5b9c4c857302e3a82ae0ebdeccf9
- Sourcify for 0x0b7f0e51cd1739d6c96982d55ad8fa634dd43a9c: verified, name OFTV2
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 489,607 DMT; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
