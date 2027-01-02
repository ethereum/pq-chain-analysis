---
id: brs-00000062-dvn-mint
format: 2
title: "Forged bridge messages mint BRS without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x0000006238e3c7797ae71827da303560bae1b125"
  name: "BRS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0000006238e3c7797ae71827da303560bae1b125#code
  proxy_of: "0x55540408f327636c7e16994fd10ee5b46c0825d1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xaaaaafeed42dfc6384249758271bef2e8324b125"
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
  source: "0x55540408f327636c7e16994fd10ee5b46c0825d1"
  file: "lib/devtools/packages/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "symbol()(string)"
  is: "BRS"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "totalSupply()(uint256)"
  is: 356111164
  says: "the supply here is 356 BRS"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x0000000000000000000000000000006238e3c7797ae71827da303560bae1b125"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0000006238e3c7797ae71827da303560bae1b125", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000000006238e3c7797ae71827da303560bae1b125000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-optimism"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "peers(uint32)(bytes32)"
  args: [30111]
  is: "0x0000000000000000000000000000006238e3c7797ae71827da303560bae1b125"
  says: "a sender is set for Optimism, so its messages are accepted"
  for: [notes]
- id: "library-optimism"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0000006238e3c7797ae71827da303560bae1b125", 30111]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Optimism counts"
  for: [notes]
- id: "verifiers-optimism"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000000006238e3c7797ae71827da303560bae1b125000000000000000000000000000000000000000000000000000000000000759f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Optimism counts with 3 required verifiers, no optional one"
  for: [notes]
- id: "peer-solana"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x051efdea885ea3ab9e2947dbf52838452179819777d4ba6d00b2963f5eb999d1"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [notes]
- id: "library-solana"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0000006238e3c7797ae71827da303560bae1b125", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [notes]
- id: "verifiers-solana"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000000006238e3c7797ae71827da303560bae1b12500000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with 3 required verifiers, no optional one"
  for: [notes]
- id: "peer-base"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000000000006238e3c7797ae71827da303560bae1b125"
  says: "a sender is set for Base, so its messages are accepted"
  for: [notes]
- id: "library-base"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0000006238e3c7797ae71827da303560bae1b125", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000000006238e3c7797ae71827da303560bae1b12500000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with 3 required verifiers, no optional one"
  for: [notes]
- id: "peer-stellar"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "peers(uint32)(bytes32)"
  args: [30600]
  is: "0x1c59da2bb387a1aceeea1f2552b9558ad768cf3498e5ffb5b59e72cf57c845cc"
  says: "a sender is set for Stellar, so its messages are accepted"
  for: [notes]
- id: "library-stellar"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0000006238e3c7797ae71827da303560bae1b125", 30600]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Stellar counts"
  for: [notes]
- id: "verifiers-stellar"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000000006238e3c7797ae71827da303560bae1b1250000000000000000000000000000000000000000000000000000000000007788"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Stellar counts with 3 required verifiers, no optional one"
  for: [notes]
- id: "quorum-3a4636e9"
  call: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
  fn: "quorum()(uint64)"
  is: 1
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
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x0000006238e3c7797ae71827da303560bae1b125"]
  is: "0xaaaaafeed42dfc6384249758271bef2e8324b125"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000000006238e3c7797ae71827da303560bae1b125000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xaaaaafeed42dfc6384249758271bef2e8324b125"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000000006238e3c7797ae71827da303560bae1b125000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0xaaaaafeed42dfc6384249758271bef2e8324b125"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, notes]
- id: "delegate-threshold"
  call: "0xaaaaafeed42dfc6384249758271bef2e8324b125"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "owner()(address)"
  is: "0xaaaaafeed42dfc6384249758271bef2e8324b125"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xaaaaafeed42dfc6384249758271bef2e8324b125"
  fn: "getOwners()(address[])"
  is: ["0x8fca0e7c4f0ba24463b14bf505ef65f34d29834d", "0xcfeb5d122df5c93d356f69242a93056fb6109eed", "0x59f69dfa4f69112caa69855baec671ce701896ab", "0xa1506fd8ae623e5003160fe52db008985b69bf30", "0x2416fd64366565cd2c31526289957a56b7cb53b5"]
  says: "the owners of that Safe"
  for: [what, evidence-2, notes]
- id: "delegate-owner-1"
  code: "0x8fca0e7c4f0ba24463b14bf505ef65f34d29834d"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0xcfeb5d122df5c93d356f69242a93056fb6109eed"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0x59f69dfa4f69112caa69855baec671ce701896ab"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-4"
  code: "0xa1506fd8ae623e5003160fe52db008985b69bf30"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "delegate-owner-5"
  code: "0x2416fd64366565cd2c31526289957a56b7cb53b5"
  is: "empty"
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: "pause-rule"
  source: "0x55540408f327636c7e16994fd10ee5b46c0825d1"
  file: "src/BRS.sol"
  line: 380
  has: "if (_from == address(0) || _to == address(0)) _requireNotPaused();"
  says: "the bridge mint is blocked while the token is paused"
  for: [notes]
- id: "paused"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "paused()(bool)"
  is: false
  says: "the token is not paused at the block"
  for: [notes]
- id: "pauser"
  call: "0x0000006238e3c7797ae71827da303560bae1b125"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a", "0xaaaaafeed42dfc6384249758271bef2e8324b125"]
  is: true
  says: "the owner holds PAUSER_ROLE and can pause"
  for: [notes]
- id: "unpause-rule"
  source: "0x55540408f327636c7e16994fd10ee5b46c0825d1"
  file: "src/BRS.sol"
  line: 295
  has: "function unpause() external onlyOwner whenPaused {"
  says: "the owner can unpause"
  for: [notes]
- id: "limit-rule"
  source: "0x55540408f327636c7e16994fd10ee5b46c0825d1"
  file: "src/BRS.sol"
  line: 235
  has: "require(_amount <= cfg.maxMintAmount, AmountExceedsMaxMintAmount());"
  says: "the per-mint and daily limits are checked in the attested mint"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Polygon, Optimism and Base the other end is the token itself and mints; Solana mints and holds none; Stellar was not read"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All five routes need three verifiers (four keys); the front also names the delegate Safe's three keys, which can switch the verifiers first; pause blocks the mint."
  claims: "002a2d07631f64d9699672789c857893561215116b61bc23e57139c4ef968835"
related: []
---

## What happens

This contract is the LayerZero bridge of BRS: it mints BRS when a message from Polygon says so. Three forged verifier keys on the route from Polygon are enough, or three keys of the delegate Safe 0xaaaaafee, which can switch the verifiers first. Either way a quantum attacker mints BRS at will.

## Evidence

- [Its code](https://etherscan.io/address/0x55540408f327636c7e16994fd10ee5b46c0825d1#code) mints whatever amount a delivered message states.
- [Three keys of the Safe](https://etherscan.io/address/0xaaaaafeed42dfc6384249758271bef2e8324b125) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 356 BRS, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Peers are set for 5 chains; the run uses Polygon. Who can change it: 0xaaaaafee, a Safe that needs 3 of 5 owners, sets the verifiers; its five owners are plain keys.

A shorter way in: three keys of that Safe can name other verifiers at once (switch). That is fewer than the four keys the verifiers need.

The bridge mint is the library's `_credit` (OFTUpgradeable.sol line 94), which mints through `_update`; `_update` blocks minting while paused (pause-rule). The owner holds PAUSER_ROLE and can pause (pauser) and unpause (unpause-rule); at the block the token is not paused (paused). The daily limits and per-mint bounds apply only to its attested mints (limit-rule), not to the bridge.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 130 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x55540408f327636c7e16994fd10ee5b46c0825d1
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0xaaaaafeed42dfc6384249758271bef2e8324b125
- the verified source of 0x55540408f327636c7e16994fd10ee5b46c0825d1 can upgrade: _authorizeUpgrade in BRS does not always revert
- Sourcify for 0x0000006238e3c7797ae71827da303560bae1b125: verified, name ERC1967Proxy
- Sourcify for 0x55540408f327636c7e16994fd10ee5b46c0825d1: verified, name BRS
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract holds; the run minted the supply again, not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Polygon, Optimism, Solana, Base and Stellar each need three verifiers (four keys).
- Fewest keys: four, through Polygon (verifiers, quorum-3a4636e9, quorum-589dedbd, quorum-a4fe5a5b); the delegate Safe 0xaaaaafee needs three keys, fewer than that (delegate, switch).
- Guards: no cap or rate limit on the bridge mint; the owner can pause it (pause-rule, pauser); it is not paused (paused).
- Where forged BRS can go: nowhere that pays out something else; Polygon, Optimism, Base and Solana mint; Stellar was not read (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the Safe's owners, the pause and limit guards and where forged BRS can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
