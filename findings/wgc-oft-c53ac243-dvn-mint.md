---
id: wgc-oft-c53ac243-dvn-mint
format: 2
title: "Forged bridge messages mint WGC without backing"
status: confirmed
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; with no owner or delegate, nobody can switch its verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  name: "WGC_OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc53ac24320e3a54c7211e4993c8095078a0cb3cf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a new token, or ask LayerZero to add a post-quantum verifier to its default optional set once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "symbol()(string)"
  is: "WGC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "totalSupply()(uint256)"
  is: 8962292432127
  says: "the supply here is 8,962,292 WGC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-30108"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "peers(uint32)(bytes32)"
  args: [30108]
  is: "0x6240465b51906a19860287e48cfeab0e710ba7df2b68247c501b34475e6499e1"
  says: "a sender is set for Aptos, so its messages are accepted"
  for: [what, notes]
- id: "library-30108"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf", 30108]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Aptos counts"
  for: [evidence-2, notes]
- id: "verifiers-30108"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf000000000000000000000000000000000000000000000000000000000000759c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Aptos counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-30168"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x4f842b9ce04ae3b46519f249e2d466275f25cdb8a9422004fcb9b23178a35c54"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library-30168"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers-30168"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with 0 required verifiers, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "peer-30311"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "peers(uint32)(bytes32)"
  args: [30311]
  is: "0x0000000000000000000000003d63825b0d8669307366e6c8202f656b9e91d368"
  says: "a sender is set for Lyra, so its messages are accepted"
  for: [what, notes]
- id: "library-30311"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf", 30311]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Lyra counts"
  for: [evidence-2, notes]
- id: "verifiers-30311"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf0000000000000000000000000000000000000000000000000000000000007667"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Lyra counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-30321"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "peers(uint32)(bytes32)"
  args: [30321]
  is: "0x0000000000000000000000003d63825b0d8669307366e6c8202f656b9e91d368"
  says: "a sender is set for Lisk, so its messages are accepted"
  for: [what, notes]
- id: "library-30321"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf", 30321]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Lisk counts"
  for: [evidence-2, notes]
- id: "verifiers-30321"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf0000000000000000000000000000000000000000000000000000000000007671"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Lisk counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "peer-30335"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "peers(uint32)(bytes32)"
  args: [30335]
  is: "0x0000000000000000000000003d63825b0d8669307366e6c8202f656b9e91d368"
  says: "a sender is set for Swell, so its messages are accepted"
  for: [what, notes]
- id: "library-30335"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf", 30335]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Swell counts"
  for: [evidence-2, notes]
- id: "verifiers-30335"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf000000000000000000000000000000000000000000000000000000000000767f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Swell counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set at the endpoint, so nobody may change the library or the verifiers"
  for: [justification, action, notes]
- id: "owner"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the owner is 0x0, so nobody can name a delegate"
  for: [justification, action, notes]
- id: "app-config"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x39e3f938000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the app's own setting names its required verifiers; a count of 0 leaves its optional verifiers to LayerZero's default"
  for: [justification, action, notes]
- id: "uln-default"
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: "contracts/uln/UlnBase.sol"
  line: 100
  has: "if (customConfig.optionalDVNCount == DEFAULT) {"
  says: "the library uses its default for a part the app left at 0"
  for: [action, notes]
- id: "lib-owner"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "the library's owner, who sets its defaults: shared infrastructure, not the app's administration"
  for: [action, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f10760fce20ca8e769f9753f1e58feb1a1d3d7ae/message-minters-below-32/wgc-peers.md"
  says: "30 of its 35 peers burn and mint (token() is the peer itself, balance 0)"
  for: [notes]
- id: "peers-other"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/peers.md"
  says: "Aptos, Solana, Lyra, Lisk and Swell peers burn and mint or hold nothing; none locks originals"
  for: [what, justification, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/routes.txt"
  says: "every route at block 26,740,000: its peer, verifier set, quorum keys and minimum keys"
  for: [what, justification, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d635-567e-72b0-bff3-9537c2a832c6, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 35 routes take one required verifier with quorum 2; owner and delegate are 0x0; the default optional set is empty; Aptos, Solana, Lyra, Lisk and Swell peers burn and mint."
  claims: "201217ea3cb7d9ec7e9536aaccf458964f7ed58fd25e5a782aafdb35226c1268"
related: []
---

## What happens

WGC is a LayerZero bridge token: it mints WGC on a message from any of its 35 routes. On every route one required verifier with a two-signer quorum must approve, so two forged keys mint WGC at will; the app has no owner or delegate to change the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0xc53ac24320e3a54c7211e4993c8095078a0cb3cf#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from any route through once its one required verifier, with two signers, approves.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 8,962,292 WGC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The endpoint delivers a message once the receive library has the approvals asked for; the token checks its sender and mints at OFT.sol:85.

Peers are set for 35 chains. Every route takes the one required verifier 0x589dedbd (quorum 2) and no optional verifier, so two keys suffice on every route; the run uses BNB Chain. Who can change it: nobody on the app side. Owner is 0x0 and no delegate is set, so nobody can call setConfig, setReceiveLibrary or setDelegate. Its optional verifiers follow LayerZero's default; the library's owner 0xbe010a7e could extend it once a post-quantum verifier exists.

Every peer burns and mints or holds nothing: the 30 EVM peers read before, and Aptos, Solana, Lyra, Lisk and Swell now, are OFT tokens or Native OFT stores ([record](https://github.com/skylenet/pq-chain-analysis/blob/8ce38cdf131e684bac9e86db77b73a14d1c9008b/minter-routes-7542/peers.md)). None locks originals, so a forged mint dilutes holders.

Rating: a forged mint creates new units, so the loss falls on holders by dilution and on whoever buys the minted tokens. Nothing in the token's administration can change the verifiers. LayerZero's default is shared infrastructure, not the token's administration, so it is no fix (census, 2027-01-02): HIGH.

### Checks

- eth_getCode at block 26,740,000: 12,467 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xc53ac24320e3a54c7211e4993c8095078a0cb3cf: verified, name WGC_OFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0; the run minted the supply again; what the tokens would sell for was not measured.
- All 35 routes at block 26,740,000: 1 required verifier 0x589dedbd (quorum 2), 0 optional; two keys on every route.
- The app's own config leaves optionalDVNCount at 0, so LayerZero's default optional set applies; it is empty today. The library's owner 0xbe010a7e could extend it (shared infrastructure).
- Peers on other chains: 30 EVM peers read before burn and mint (token() is the peer itself, balance 0); Aptos, Solana, Lyra, Lisk and Swell burn and mint or hold nothing.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: HIGH, step 3: a shared-infrastructure setting is not a fix (census, 2027-01-02).
- 2027-01-02: front corrected for the census's front rule (#7194): every one of the 35 routes takes the one required verifier with quorum 2; two keys on every route.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): every peer burns and mints or holds nothing; none locks originals, so HIGH stands.
