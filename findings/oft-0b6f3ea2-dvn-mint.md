---
id: oft-0b6f3ea2-dvn-mint
format: 2
title: "Forged bridge messages mint UNA up to its cap without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  name: "OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xab1cef7f6cb9ba03d8027ad1ca3597fe374b1329"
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
  source: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  file: "project:/contracts/lib/layerzero/oft/OFT.sol"
  line: 55
  has: '_mint(_toAddress, _amount);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  fn: "symbol()(string)"
  is: "UNA"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  fn: "totalSupply()(uint256)"
  is: 761131164512918162181876003
  says: "the supply here is 761,131,164 UNA"
  for: [evidence-3, notes]
- id: remote
  call: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [184]
  is: "0x24569d33653c404f90af10a2b98d6e0030d3d2670b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  says: "a sender is trusted on Base, LayerZero v1 chain 184, so its messages are accepted"
  for: [what, notes]
- id: version
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"]
  is: 5
  says: "the token takes messages through library version 5 of LayerZero's first endpoint"
  for: [notes]
- id: library
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that library, ReceiveUln301, which counts a message once the verifiers in its settings have signed it"
  for: [evidence-2, notes]
- id: verifiers
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000000b6f3ea2814f3fff804ba5d5c237aebbc364fba900000000000000000000000000000000000000000000000000000000000000b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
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
  call: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  fn: "owner()(address)"
  is: "0xab1cef7f6cb9ba03d8027ad1ca3597fe374b1329"
  says: "the owner, who may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xab1cef7f6cb9ba03d8027ad1ca3597fe374b1329"
  is: "0x"
  says: "called by the owner, the token sets a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: cap
  call: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  fn: "cap()(uint256)"
  is: 1000000000000000000000000000
  says: "the token is capped at 1,000,000,000 UNA"
  for: [what, evidence-3, notes]
- id: cap-line
  source: "0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9"
  file: "@openzeppelin/contracts/token/ERC20/extensions/ERC20Capped.sol"
  line: 34
  has: 'require(ERC20.totalSupply() + amount <= cap(), "ERC20Capped: cap exceeded");'
  says: "a mint past the cap fails"
  for: [what, notes]
- id: owner-delay
  call: "0xab1cef7f6cb9ba03d8027ad1ca3597fe374b1329"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the owner is a timelock that waits two days"
  for: [notes]
- id: owner-proposer
  call: "0xab1cef7f6cb9ba03d8027ad1ca3597fe374b1329"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x43dbfe8f16348a676b619209a034995cf2ce053c"]
  is: true
  says: "a Safe may propose calls to the timelock"
  for: [justification, action, notes]
- id: owner-executor
  call: "0xab1cef7f6cb9ba03d8027ad1ca3597fe374b1329"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: "and anyone may execute them after the wait"
  for: [justification, action, notes]
- id: proposer-threshold
  call: "0x43dbfe8f16348a676b619209a034995cf2ce053c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe needs three signatures"
  for: [notes]
- id: proposer-owners
  call: "0x43dbfe8f16348a676b619209a034995cf2ce053c"
  fn: "getOwners()(address[])"
  is: ["0x2650cab2c54eb4db464cc1d8f3d5032726d9969e", "0x0fd3e2c50ee69fd59e3ad545fc07587adb6fb39e", "0xb21fe53fee2e77f8411df9c9af5e23be98338cc8", "0x43238e15e519dda40b7fb8536e6b485cf3a96991", "0xa6ffdaa4d8c429597ebe4d906e3c8141716e5cc2"]
  says: "of its five owners"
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
  note: "tools/verify_card.py, another model, from --prepare: Re-read: four verifiers (six keys) recover with ECDSA, the cap bounds the mint, and the timelock that sets verifiers takes calls from a 3-of-5 Safe (checks added); the run mints up to the cap"
  claims: "ed2efa8adefa308341bccf55404ca1a79f6adedfdd725e3b49d5fafd43fc6721"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

UNA is a token on LayerZero's first endpoint: it mints UNA when a message from Base says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can mint what its cap still allows, 238,868,835 UNA, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/37a132fd959a6984fa9c4974376c876a35fcdff3/message-minters-below/run-6.txt), test keys in the verifiers' place mint 238,868,835 UNA, all its cap allows; a message for one more mints nothing. Before, the supply was 761,131,164.

## Reviewer notes

### Mechanism

LayerZero's first endpoint takes this token's messages through ReceiveUln301 (version 5). That library counts a packet once the verifiers in the token's settings have signed its header and payload; the route's executor then delivers it, and the token checks the sender it trusts for that chain and mints at OFT.sol line 55. On the route run, Base, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA. The token is capped at 1,000,000,000 UNA, so a message for more than what is left mints nothing.

Who can change it: 0xab1cef7f, a timelock that waits two days, owns the token and sets its verifiers. The Safe 0x43dbfe8f, three of five owners, proposes its calls, and anyone may execute them.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 14,550 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xab1cef7f6cb9ba03d8027ad1ca3597fe374b1329
- Sourcify for 0x0b6f3ea2814f3fff804ba5d5c237aebbc364fba9: verified, name OFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 238,868,835 UNA; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26738500.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611), fifth batch; judgment, checks and run written.
