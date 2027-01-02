---
id: lzoft-4afc4522-dvn-mint
format: 2
title: "Forged bridge messages mint COQ without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"
  name: "LzOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4afc4522e896aeacc83ea5322708ab64a9de5d1d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x91988c6818239550fc7360f4eef0bebc15326a78"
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
  source: "0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"
  fn: "symbol()(string)"
  is: "COQ"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"
  fn: "totalSupply()(uint256)"
  is: 380798015652500000000000000
  says: "the supply here is 380,798,015 COQ"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000981dcf04d6ff923570b23190c896be28c7c50511"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4afc4522e896aeacc83ea5322708ab64a9de5d1d", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004afc4522e896aeacc83ea5322708ab64a9de5d1d000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Avalanche counts with two required verifiers, and one of 3 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-7a23612f"
  call: "0x7a23612f07d81f16b26cf0b5a4c3eca0e8668df2"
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
  args: ["0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"]
  is: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004afc4522e896aeacc83ea5322708ab64a9de5d1d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004afc4522e896aeacc83ea5322708ab64a9de5d1d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it is a Safe that needs 4 of its 7 owners"
  for: [what, notes]
- id: "owner"
  call: "0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"
  fn: "owner()(address)"
  is: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/MintersBelow24.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: delegate-owners
  call: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  fn: "getOwners()(address[])"
  is: ["0x4c2081138216e00aca55f29c398faad18f276859", "0x83b69acf2dcf69fd079ba179c6f93c54b6864cc4", "0x208f43cfa9bdd7f0f35d1f21fa23605eaea9c316", "0xf1a24eba326c03e74782cf0ed47c6b7e8ad27f2c", "0x4416337160bfeae9d0ae9a0b4020d753996bc235", "0xff86336f4ec72c5de6106f5bc7efb28ec9825705", "0x8fd50a4b90c0302cf158527f8d9d0c8f5e1e5533"]
  says: "the Safe's owners"
  for: [what, notes]
- id: delegate-owner-1
  code: "0x4c2081138216e00aca55f29c398faad18f276859"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x83b69acf2dcf69fd079ba179c6f93c54b6864cc4"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0x208f43cfa9bdd7f0f35d1f21fa23605eaea9c316"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-4
  code: "0xf1a24eba326c03e74782cf0ed47c6b7e8ad27f2c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: peer-cheap
  call: "0x4afc4522e896aeacc83ea5322708ab64a9de5d1d"
  fn: "peers(uint32)(bytes32)"
  args: [30181]
  is: "0x000000000000000000000000a0d5ed78cd27ca1dd1f081bd980b786f55106249"
  says: "a sender is set for Mantle, so its messages are accepted"
  for: [what, notes]
- id: library-cheap
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4afc4522e896aeacc83ea5322708ab64a9de5d1d", 30181]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Mantle counts"
  for: [evidence-2, notes]
- id: verifiers-cheap
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004afc4522e896aeacc83ea5322708ab64a9de5d1d00000000000000000000000000000000000000000000000000000000000075e5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000007a23612f07d81f16b26cf0b5a4c3eca0e8668df20000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Mantle counts with two required verifiers and one of three optional ones"
  for: [what, evidence-2, justification]
- id: run-cheap
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt"
  says: "the run on a fork for Mantle: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-switch
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt"
  says: "the run on a fork: that account names itself the only verifier, and a message it invented mints"
  for: [what, justification, notes]
- id: run-switch-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/M7507.t.sol"
  says: "the test that made it"
  for: [notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/README.md"
  says: "every route's verifiers, and what the other chains' ends mint or lock"
  for: [notes]
- id: delegate-modules
  call: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "that Safe has no module"
  for: [notes]
- id: delegate-guard
  storage: "0x91988c6818239550fc7360f4eef0bebc15326a78"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "and no guard, so its owners' signatures are enough"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: COQ: four routes read, Mantle's asks for four keys and a second run mints on it; a 4-of-7 Safe may switch them; Avalanche would pay out the COQ it locks"
  claims: "1e60fd3d830f27f9db4eb2f74e6dfc36fee74a38148f2625cb6a756c835970af"
related: []
---

## What happens

This contract is the LayerZero bridge of COQ: it mints COQ when a message says so. One from Mantle counts once three verifiers have signed it with ECDSA keys. With four keys, of the verifiers or of its owner Safe, which can switch them, a quantum attacker mints COQ at will.

## Evidence

- [Its code](https://etherscan.io/address/0x4afc4522e896aeacc83ea5322708ab64a9de5d1d#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Mantle through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt), test keys in the verifiers' place mint 380,798,015 COQ, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

Peers are set for 4 chains; Mantle asks for the fewest keys, four (verifiers-cheap, run-cheap). A second run uses Avalanche, which needs five. Who can change it: 0x91988c68, a Safe that needs 4 of 7 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,472 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x91988c6818239550fc7360f4eef0bebc15326a78
- Sourcify for 0x4afc4522e896aeacc83ea5322708ab64a9de5d1d: verified, name LzOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every route was read: none asks for fewer than four keys (home). Not run: the other routes.
- Where forged COQ can go: On Avalanche the other end locks the original: 635,849,705 COQ, all of which a message from here can take, as a simulated call there shows (home). No price was read for it. Mantle, Arbitrum and Base mint too and lock none.
- Another way in: four of that Safe's keys can name other verifiers and have any message mint (switch, run-switch), and are ECDSA too. That Safe has no module or guard. That is as many as the verifiers need.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, every route and where the forged tokens can go (#7507).
