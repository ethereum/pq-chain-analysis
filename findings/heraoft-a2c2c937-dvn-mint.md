---
id: heraoft-a2c2c937-dvn-mint
format: 2
title: "Forged bridge messages mint HERA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  name: "HeraOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb#code
  proxy_of:
  copies: 2
  family: '0x9e5d8d57e40f7f87a248ce8e0f851a786dc1d88a572f1afca4294a597eff6e8b'
  upgradeable: "no"
  admin: "0x000000d1c7b1f6730cf854c0185748f1e132ea2e"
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
  source: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  file: "lib/solidity-examples/contracts/token/oft/v2/OFTV2.sol"
  line: 53
  has: '_mint(_toAddress, _amount);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  fn: "symbol()(string)"
  is: "HERA"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  fn: "totalSupply()(uint256)"
  is: 582980028917020000000000
  says: "the supply here is 582,980 HERA"
  for: [evidence-3, notes]
- id: remote
  call: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [151]
  is: "0x9c598da94c840147c9a1eabe1ae8df750674ddf6a2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  says: "a sender is trusted on Metis, LayerZero v1 chain 151, so its messages are accepted"
  for: [what, notes]
- id: version
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"]
  is: 5
  says: "the token takes messages through library version 5 of LayerZero's first endpoint"
  for: [notes]
- id: library
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that library, ReceiveUln301, which counts a message once the verifiers in its settings have signed it"
  for: [evidence-2, notes]
- id: verifiers
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000a2c2c937333165d4c5f2dc5f31a43e1239fecfeb0000000000000000000000000000000000000000000000000000000000000097"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Metis counts with four required verifiers, no optional one"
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
- id: owner
  call: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  fn: "owner()(address)"
  is: "0x000000d1c7b1f6730cf854c0185748f1e132ea2e"
  says: "the owner, who may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000970000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000d1c7b1f6730cf854c0185748f1e132ea2e"
  is: "0x"
  says: "called by the owner, the token sets a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000970000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: owner-key
  code: "0x000000d1c7b1f6730cf854c0185748f1e132ea2e"
  is: "empty"
  says: "the owner is a plain key"
  for: [notes]
- id: owner-sent
  nonce: "0x000000d1c7b1f6730cf854c0185748f1e132ea2e"
  min: 22
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/MintersBelowV1.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Remote, library v5 and the four-verifier config re-ran ok; the owner, a plain key with 22 txs, can switch verifiers, others refused. MEDIUM fits (nothing to switch to)."
  claims: "f59ea6a5f4e690a948135650634574ef98dbd4763f194af637a0712062fd5a7f"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

HERA is a token on LayerZero's first endpoint: it mints HERA when a message from Metis says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Metis through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt), test keys in the verifiers' place mint 582,980 HERA. Before, the supply was 582,980.

## Reviewer notes

### Mechanism

LayerZero's first endpoint takes this token's messages through ReceiveUln301 (version 5). That library counts a packet once the verifiers in the token's settings have signed its header and payload; the route's executor then delivers it, and the token checks the sender it trusts for that chain and mints at OFTV2.sol line 53. On the route run, Metis, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x000000d1, a plain account, owns the token and sets its verifiers. It has sent 22 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 16,855 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x000000d1c7b1f6730cf854c0185748f1e132ea2e
- Sourcify for 0xa2c2c937333165d4c5f2dc5f31a43e1239fecfeb: verified, name HeraOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 582,980 HERA; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
