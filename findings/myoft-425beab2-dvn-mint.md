---
id: myoft-425beab2-dvn-mint
format: 2
title: "Forged bridge messages mint KM without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x425beab215ad7620d053e47e59802dd6bc6d65cf"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x425beab215ad7620d053e47e59802dd6bc6d65cf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbf7f139dc721e0edd2ec83455a069947ed1c5598"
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
  source: "0x425beab215ad7620d053e47e59802dd6bc6d65cf"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x425beab215ad7620d053e47e59802dd6bc6d65cf"
  fn: "symbol()(string)"
  is: "KM"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x425beab215ad7620d053e47e59802dd6bc6d65cf"
  fn: "totalSupply()(uint256)"
  is: 555809100817000000000000
  says: "the supply here is 555,809 KM"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x425beab215ad7620d053e47e59802dd6bc6d65cf"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x00ec18391bda85b205fcf309102531b5f0276799227275ed95e8dc4740c02ff8"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x425beab215ad7620d053e47e59802dd6bc6d65cf", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000425beab215ad7620d053e47e59802dd6bc6d65cf00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
  args: ["0x425beab215ad7620d053e47e59802dd6bc6d65cf"]
  is: "0xbf7f139dc721e0edd2ec83455a069947ed1c5598"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000425beab215ad7620d053e47e59802dd6bc6d65cf000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbf7f139dc721e0edd2ec83455a069947ed1c5598"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000425beab215ad7620d053e47e59802dd6bc6d65cf000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xbf7f139dc721e0edd2ec83455a069947ed1c5598"
  is: "contract"
  says: "that account is a contract"
  for: [notes, what, evidence-2]
- id: "delegate-threshold"
  call: "0xbf7f139dc721e0edd2ec83455a069947ed1c5598"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 5 owners"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x425beab215ad7620d053e47e59802dd6bc6d65cf"
  fn: "owner()(address)"
  is: "0xbf7f139dc721e0edd2ec83455a069947ed1c5598"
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
  says: "where forged KM can go: the originals locked at the other end, paid to whoever sends the token home"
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
  call: "0xbf7f139dc721e0edd2ec83455a069947ed1c5598"
  fn: "getOwners()(address[])"
  is: ["0xc232c667d5b42043e9368f5cbca3c0f4987aa3c7", "0x7ccee5c70453dfa5cae364a3f3513c6795df6355", "0xab19a0f0dd777aa169938516ff4c9d7e54a58d50", "0xec439d1aec14925a00c88895327feb9aaba20461", "0x4f909508dfe1894c08420828c000e7588053f27a"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "signer-1-key"
  code: "0x4f909508dfe1894c08420828c000e7588053f27a"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-1-sent"
  nonce: "0x4f909508dfe1894c08420828c000e7588053f27a"
  min: 76
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
- id: "signer-2-key"
  code: "0xc232c667d5b42043e9368f5cbca3c0f4987aa3c7"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-2-sent"
  nonce: "0xc232c667d5b42043e9368f5cbca3c0f4987aa3c7"
  min: 25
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
  note: "tools/verify_card.py, another model, from --prepare: Solana verifiers 589dedbd (2)+a59ba433 (1) = 3 keys; 2/5 Safe switch passes, refused elsewhere; plain-key owners with nonces 76 and 25; home.txt escrow 735,934 KM"
  claims: "664882d988758feda5e681c0fe087daf5b980e9480310a5f70976adf40a852fd"
related: []
---

## What happens

This LayerZero bridge mints KM when a message from Solana says so. Three forged verifier keys are enough, or two forged keys of the owner's Safe, which can switch the verifiers first. Sent home to Solana, forged KM releases the 735,934 KM locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x425beab215ad7620d053e47e59802dd6bc6d65cf#code) mints whatever amount a delivered message states.
- [The owner's Safe](https://etherscan.io/address/0xbf7f139dc721e0edd2ec83455a069947ed1c5598), two of whose owners suffice, may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 555,809 KM, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): Solana: three keys. Who can change it: 0xbf7f139d, a Safe that needs 2 of its 5 owners, sets the verifiers (switch; refused from another account). Two of its owners, 0x4f909508 and 0xc232c667, are plain keys that have sent transactions (signer-1, signer-2).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xbf7f139dc721e0edd2ec83455a069947ed1c5598
- Sourcify for 0x425beab215ad7620d053e47e59802dd6bc6d65cf: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes); a second reading gave the same peers and keys.
- Fewest keys: 3, through Solana; the switch: two keys, fewer than any route needs.
- Runs: Solana (run). Not run: a pause by the team.
- Where forged KM can go: its OFT store on Solana locks 735,933.79 KM (type 1, not paused) and accepts this token as its Ethereum peer, with no inbound limit (home). Sending the whole supply here to Solana passed (send-home). That message home is genuine, so no further key is needed.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7526): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194), and where forged tokens can go.
