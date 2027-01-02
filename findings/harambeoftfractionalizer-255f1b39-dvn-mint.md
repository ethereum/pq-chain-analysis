---
id: harambeoftfractionalizer-255f1b39-dvn-mint
format: 2
title: "Forged bridge messages mint HARAMBE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  name: "HarambeOFTFractionalizer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x255f1b39172f65dc6406b8bee8b08155c45fe1b6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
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
  source: "0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 82
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  fn: "symbol()(string)"
  is: "HARAMBE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  fn: "totalSupply()(uint256)"
  is: 770955308169909404000000000000
  says: "the supply here is 770,955,308,169 HARAMBE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x255f1b39172f65dc6406b8bee8b08155c45fe1b6", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000255f1b39172f65dc6406b8bee8b08155c45fe1b60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
  args: ["0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"]
  is: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000255f1b39172f65dc6406b8bee8b08155c45fe1b6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000255f1b39172f65dc6406b8bee8b08155c45fe1b6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "it is a Safe that needs 1 of its 6 owners"
  for: [what, notes]
- id: "owner"
  call: "0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  fn: "owner()(address)"
  is: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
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
  call: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
  fn: "getOwners()(address[])"
  is: ["0x44d8d7bc810ccf504f5d8e5060084780d4c33977", "0x1b1cee5c9236e90c164f1dfd99b8bd421faa6e33", "0xff22279e2c92e97b4120b877315281c1b0f75876", "0xf12869db36dbe2dc7c491778bb91bbc4acc2f218", "0xd04737529ad3dba354c9849b3a3afbc7cbfd20c2", "0x9dedc68ceb2779bcbff9d010abd63dafab320d31"]
  says: "the Safe's owners"
  for: [what, notes]
- id: delegate-owner-1
  code: "0x44d8d7bc810ccf504f5d8e5060084780d4c33977"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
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
- id: redeem-all
  source: "0x255f1b39172f65dc6406b8bee8b08155c45fe1b6"
  file: "contracts/HarambeOFTFractionalizer.sol"
  line: 45
  has: "_burn(msg.sender, totalSupply());"
  says: "redeem burns the whole supply from its caller"
  for: [notes]
- id: nft
  call: "0x3b3ee1931dc30c1957379fac9aba94d1c48a5405"
  fn: "ownerOf(uint256)(address)"
  args: [40582]
  is: "0xccfdc6a4f45b830d228ce78baa767b11e94f2b21"
  says: "the NFT behind the token belongs to another account"
  for: [notes]
- id: delegate-modules
  call: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "that Safe has no module"
  for: [notes]
- id: delegate-guard
  storage: "0xacbb59441eb5b94d4b259f28a47284517a4e4b03"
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
  note: "tools/verify_card.py, another model, from --prepare: HARAMBE: three routes, four verifiers, six keys; one key of a 1-of-6 Safe with no module or guard may switch them, run with it; redeem needs the whole supply"
  claims: "3991e5bc44a87fb6dc7c0e90ee477eb70b4bee2fde17dabf8ac1ef64a96919d2"
related: []
---

## What happens

This LayerZero bridge mints HARAMBE when a message from BNB Chain says so. The message counts once four verifiers have signed it with ECDSA keys. With six keys, or just one key of its owner Safe, which can first switch the verifiers, a quantum attacker mints HARAMBE at will.

## Evidence

- [Its code](https://etherscan.io/address/0x255f1b39172f65dc6406b8bee8b08155c45fe1b6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt), test keys in the verifiers' place mint 770,955,308,169 HARAMBE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 82.

Peers are set for 3 chains; the run uses BNB Chain. Who can change it: 0xacbb5944, a Safe that needs 1 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,530 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xacbb59441eb5b94d4b259f28a47284517a4e4b03
- Sourcify for 0x255f1b39172f65dc6406b8bee8b08155c45fe1b6: verified, name HarambeOFTFractionalizer
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every route was read: none asks for fewer than six keys (home). Not run: the other routes.
- Where forged HARAMBE can go: On BNB Chain, Arbitrum and Base the other ends mint too and lock none (home). Its own redeem() needs the whole supply in one hand (redeem-all), and the NFT it would give belongs to 0xccfdc6a4, not to this contract (nft).
- Another way in: one of that Safe's keys can name other verifiers and have any message mint (switch, run-switch), and are ECDSA too. That Safe has no module or guard. That is fewer than the six keys the verifiers need.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, every route and where the forged tokens can go (#7507).
