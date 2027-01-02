---
id: hodloft-ca72d38a-dvn-mint
format: 2
title: "Forged bridge messages mint HODL without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a"
  name: "HODLOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2"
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
  source: "0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a"
  fn: "symbol()(string)"
  is: "HODL"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a"
  fn: "totalSupply()(uint256)"
  is: 35384530145695000000000000
  says: "the supply here is 35,384,530 HODL"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x5196628969cfb121b8a0a2380708ca79f49e73b956b0c9a6d114b5a05e942faf"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ca72d38a497883f29c0fa1e3b2704e0a27d5c38a00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with two required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a"]
  is: "0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2"
  says: "this account may change the verifiers"
  for: [justification, action, what]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ca72d38a497883f29c0fa1e3b2704e0a27d5c38a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ca72d38a497883f29c0fa1e3b2704e0a27d5c38a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2"
  is: "contract"
  says: "that account is a contract"
  for: [notes, what]
- id: "delegate-threshold"
  call: "0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it is a Safe that needs 4 of its 6 owners"
  for: [notes, what]
- id: "owner"
  call: "0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a"
  fn: "owner()(address)"
  is: "0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2"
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
  says: "where forged HODL can go: the originals locked at the other end, paid to whoever sends the token home"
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
  call: "0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2"
  fn: "getOwners()(address[])"
  is: ["0xad38be0a9de586fa5ac24831be61c17a132ae189", "0x1ee6ad43d628bd7d1341bbe47a361057ba9ee65e", "0xce1d3bb0346cfff608869f6a82d7d8b319af32ea", "0x5bd20dc67bf351b3eb8f87eb7a5c91d4f1ac51d0", "0x0cb5432ea1a69afe53c06e361d7fbf3ea2cc38eb", "0xff6ed356485b9dc4a705a6c8cf152b90001ea20d"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "signer-1-key"
  code: "0xff6ed356485b9dc4a705a6c8cf152b90001ea20d"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-1-sent"
  nonce: "0xff6ed356485b9dc4a705a6c8cf152b90001ea20d"
  min: 25
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
- id: "signer-2-key"
  code: "0xce1d3bb0346cfff608869f6a82d7d8b319af32ea"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-2-sent"
  nonce: "0xce1d3bb0346cfff608869f6a82d7d8b319af32ea"
  min: 3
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
  note: "tools/verify_card.py, another model, from --prepare: Solana verifiers 589dedbd+d56e4eab, quorums 2+2 = 4 keys; switch passes from 4/6 Safe, refused elsewhere; routes.txt shows 2 owners sent; home.txt escrow 35,138,200 HODL"
  claims: "7943d29fc3cb3bd78980c4e6174f65c25e55f3850f719bf0ecc5d0d642dc7b31"
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegate-threshold reads 4 and safe-owners lists 6 distinct owners, so the Safe needs four keys; quorums 2+2 on the two Solana verifiers make the route four too; switch passes, refused elsewhere"
  claims: "285a9b05535449bea40647800ed2f475e9647b002c160b857d87eacf423e97ce"
related: []
---

## What happens

This LayerZero bridge mints HODL when a message from Solana says so. Four forged verifier keys are enough; the Safe that can switch the verifiers needs as many, four of its six owners. Sent home to Solana, forged HODL releases the 35.1 million HODL locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/566ae4920f933941f94aeb62b2abf1d598766146/message-minters-below-25/run-1.txt), test keys in the verifiers' place mint 35,384,530 HODL, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): Solana: four keys. Who can change it: 0x8b3ceda1, a Safe that needs 4 of its 6 owners, sets the verifiers (switch; refused from another account). Only two of its owners, 0xff6ed356 and 0xce1d3bb0, have sent a transaction (signer-1, signer-2); whether the others' signatures are public elsewhere was not read. Either way the Safe needs four keys, as many as the route.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,516 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8b3ceda19c38ca4ccbf0b617bbaeb5c3c5e8daa2
- Sourcify for 0xca72d38a497883f29c0fa1e3b2704e0a27d5c38a: verified, name HODLOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes); a second reading gave the same peers and keys.
- Fewest keys: 4, through Solana; the switch: four keys of the Safe's owners, no fewer than the route.
- Runs: Solana (run). Not run: a pause by the team.
- Where forged HODL can go: its OFT store on Solana locks 35,138,200.80 HODL (type 1, not paused) and accepts this token as its Ethereum peer, with no inbound limit (home). Sending the whole supply here to Solana passed (send-home). That message home is genuine, so no further key is needed.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7526): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194), and where forged tokens can go.
