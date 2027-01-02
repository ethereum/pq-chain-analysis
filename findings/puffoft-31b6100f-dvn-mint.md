---
id: puffoft-31b6100f-dvn-mint
format: 2
title: "Forged bridge messages mint Puff without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938"
  name: "PuffOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcefae126a00541320af5db63fd33ec5c7579d7cf"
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
  source: "0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938"
  fn: "symbol()(string)"
  is: "Puff"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938"
  fn: "totalSupply()(uint256)"
  is: 8415754726277000000000000
  says: "the supply here is 8,415,754 Puff"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xd047827648ef0f6b6182ab6ff2b5a43adf2a783d63227432f11c6d154dae61ed"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000031b6100f5f4466e6daeb1edb2f2ce6e548cf893800000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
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
  args: ["0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938"]
  is: "0xcefae126a00541320af5db63fd33ec5c7579d7cf"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000031b6100f5f4466e6daeb1edb2f2ce6e548cf8938000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcefae126a00541320af5db63fd33ec5c7579d7cf"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000031b6100f5f4466e6daeb1edb2f2ce6e548cf8938000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xcefae126a00541320af5db63fd33ec5c7579d7cf"
  is: "contract"
  says: "that account is a contract"
  for: [notes, what, evidence-2]
- id: "delegate-threshold"
  call: "0xcefae126a00541320af5db63fd33ec5c7579d7cf"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938"
  fn: "owner()(address)"
  is: "0xcefae126a00541320af5db63fd33ec5c7579d7cf"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/MintersBelow25.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/README.md"
  says: "where forged Puff can go: the originals locked at the other end, paid to whoever sends the token home"
  for: [what, notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/release.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "send-home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/aeb805a4b2e1c131786c44c5005cca8ba528edea/minter-homes-7526/sendout.txt"
  says: "the whole supply here can be sent to that chain"
  for: [notes]
- id: "safe-owners"
  call: "0xcefae126a00541320af5db63fd33ec5c7579d7cf"
  fn: "getOwners()(address[])"
  is: ["0xfb0d970304891733635f874619165831ea8d810f", "0xf98a7b0a5ccd452e746264838574c5dd9eabdf6e", "0x1018960f77f909b130b1d875501a54ac480e3ca0"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "signer-1-key"
  code: "0x1018960f77f909b130b1d875501a54ac480e3ca0"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-1-sent"
  nonce: "0x1018960f77f909b130b1d875501a54ac480e3ca0"
  min: 37
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
- id: "signer-2-key"
  code: "0xf98a7b0a5ccd452e746264838574c5dd9eabdf6e"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-2-sent"
  nonce: "0xf98a7b0a5ccd452e746264838574c5dd9eabdf6e"
  min: 12
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solana, Mantle and Base each need 0x589dedbd (2) + 0xa59ba433 (1) = 3 keys per routes.txt; Safe 2-of-3 switch passes, other reverts; two owners are plain keys with nonces 37/12"
  claims: "58c76850ff254b778e53a488810345e3320137b797997398b242b397ff171803"
related: []
---

## What happens

This LayerZero bridge mints Puff when a message from Solana, Mantle or Base says so. Three forged verifier keys on each route are enough, or two forged keys of the owner's Safe, which can switch the verifiers first. Sent home to Mantle, forged Puff releases the 32.8 million Puff locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938#code) mints whatever amount a delivered message states.
- [The owner's Safe](https://etherscan.io/address/0xcefae126a00541320af5db63fd33ec5c7579d7cf), two of whose owners suffice, may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 8,415,754 Puff, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): Solana, Mantle and Base: three keys. Who can change it: 0xcefae126, a Safe that needs 2 of its 3 owners, sets the verifiers (switch; refused from another account). Two of its owners, 0x1018960f and 0xf98a7b0a, are plain keys that have sent transactions (signer-1, signer-2).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,491 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xcefae126a00541320af5db63fd33ec5c7579d7cf
- Sourcify for 0x31b6100f5f4466e6daeb1edb2f2ce6e548cf8938: verified, name PuffOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes); a second reading gave the same peers and keys.
- Fewest keys: 3, through Solana, Mantle and Base; the switch: two keys, fewer than any route needs.
- Runs: Solana (run). Not run: a pause by the team.
- Where forged Puff can go: its lockbox on Mantle, 0xe6fa1be9, locks 32,782,462.81 Puff and pays them to whoever sends Puff home (home); a message for one unit more, from another sender or another caller is refused. Sending the whole supply here to Mantle passed (send-home). That message home is genuine, so no further key is needed.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7526): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194), and where forged tokens can go.
