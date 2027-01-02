---
id: noftx-bb1e1399-dvn-mint
format: 2
title: "Forged bridge messages mint JOCX without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  name: "NOFTX"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbb1e1399eee1f577f1b4359224155f5db39ca084#code
  proxy_of: "0x789be83b30983b319ad602547c4bbe25d6f43004"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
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
  source: "0x789be83b30983b319ad602547c4bbe25d6f43004"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  fn: "symbol()(string)"
  is: "JOCX"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  fn: "totalSupply()(uint256)"
  is: 4095898465580887000000000
  says: "the supply here is 4,095,898 JOCX"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000bb1e1399eee1f577f1b4359224155f5db39ca084"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbb1e1399eee1f577f1b4359224155f5db39ca084", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bb1e1399eee1f577f1b4359224155f5db39ca084000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000042a479f4973c173ef640e729453c630c6388949b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-42a479f4"
  call: "0x42a479f4973c173ef640e729453c630c6388949b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xbb1e1399eee1f577f1b4359224155f5db39ca084"]
  is: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bb1e1399eee1f577f1b4359224155f5db39ca084000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000042a479f4973c173ef640e729453c630c6388949b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bb1e1399eee1f577f1b4359224155f5db39ca084000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000042a479f4973c173ef640e729453c630c6388949b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  fn: "owner()(address)"
  is: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/MintersBelow22.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
  fn: "getOwners()(address[])"
  is: ["0x0c6148cfa586476dd3bad2cb6e119239e3d07eba", "0x390bbdb3e6d86bda3e332982a5a45068d716c59d", "0xccf7b55829d1027c8f076336b96b48ed052f8fdb"]
  says: "the three owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0x0c6148cfa586476dd3bad2cb6e119239e3d07eba"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0x390bbdb3e6d86bda3e332982a5a45068d716c59d"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-3"
  code: "0xccf7b55829d1027c8f076336b96b48ed052f8fdb"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork: a call from that Safe names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/Min7496.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "home-peer"
  call: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  fn: "peers(uint32)(bytes32)"
  args: [30285]
  is: "0x000000000000000000000000bb1e1399eee1f577f1b4359224155f5db39ca084"
  says: "its counterpart on Japan Open Chain"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/README.md"
  says: "the contract on Japan Open Chain pays out all it locks on a genuine message from here"
  for: [what, notes]
- id: "upgrade"
  call: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  data: "0x4f1ef286000000000000000000000000789be83b30983b319ad602547c4bbe25d6f4300400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3e31c0d6e20dd99e6e3806008ea359947cac8f11"
  is: "0x"
  says: "the same Safe can replace the code"
  for: [notes]
- id: "upgrade-other"
  call: "0xbb1e1399eee1f577f1b4359224155f5db39ca084"
  data: "0x4f1ef286000000000000000000000000789be83b30983b319ad602547c4bbe25d6f4300400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four routes read, each one verifier and two keys; the Safe (2 of 3) switches it and can upgrade. Japan Open Chain pays all 4.09M JOC it locks to a genuine message and refuses one unit more."
  claims: "54fce7c83b91c0e887a44abcda80a99c6be2d739ecebf1748c56b8fdc84bb842"
related: []
---

## What happens

This LayerZero bridge mints JOCX when a message from another chain says so. Two forged verifier keys are enough, or two of the Safe that can switch the verifiers first. Sent home, forged JOCX releases the 4.1 million JOC locked on Japan Open Chain.

## Evidence

- [Its code](https://etherscan.io/address/0x789be83b30983b319ad602547c4bbe25d6f43004#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0x3e31c0d6e20dd99e6e3806008ea359947cac8f11) that needs two owners may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once one has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), a call from that Safe names another verifier, which mints 10 JOCX. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Routes and the fewest keys each needs: Avalanche, Arbitrum, Base and Japan Open Chain: one verifier, two keys. Who can change it: 0x3e31c0d6, a Safe that needs 2 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 855 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x789be83b30983b319ad602547c4bbe25d6f43004
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0x3e31c0d6e20dd99e6e3806008ea359947cac8f11
- the verified source of 0x789be83b30983b319ad602547c4bbe25d6f43004 can upgrade: _authorizeUpgrade in NOFTX does not always revert
- Sourcify for 0xbb1e1399eee1f577f1b4359224155f5db39ca084: verified, name ERC1967Proxy
- Etherscan for 0x789be83b30983b319ad602547c4bbe25d6f43004: verified, name NOFTX
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Avalanche (run) and the switch (run-switch: the call is sent as the Safe, its signatures are not forged there). Not run: the other routes, and a pause by the team.
- Where forged JOCX can go: its home contract on Japan Open Chain locks 4,086,089 JOC and pays them to whoever sends JOCX home. That message is genuine, so no further key is needed (home). Sending the whole supply passed.
- A third way in: the same Safe can replace the code (upgrade).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
