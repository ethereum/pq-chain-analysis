---
id: apufftokenmain-2be056e5-dvn-mint
format: 2
title: "Forged bridge messages mint APUFF without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  name: "ApuffTokenMain"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2be056e595110b30ddd5eaf674bdac54615307d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x661fc5f28a783ea5486d0d171abb3bb5f444b53e"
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
  source: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  fn: "token()(address)"
  is: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  fn: "symbol()(string)"
  is: "APUFF"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  fn: "totalSupply()(uint256)"
  is: 1000000000000000000000000000
  says: "the supply here is 1,000,000,000 APUFF"
  for: [evidence-3, notes]
- id: peer
  call: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000002be056e595110b30ddd5eaf674bdac54615307d9"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x2be056e595110b30ddd5eaf674bdac54615307d9", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002be056e595110b30ddd5eaf674bdac54615307d9000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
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
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2be056e595110b30ddd5eaf674bdac54615307d9"]
  is: "0x661fc5f28a783ea5486d0d171abb3bb5f444b53e"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002be056e595110b30ddd5eaf674bdac54615307d9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x661fc5f28a783ea5486d0d171abb3bb5f444b53e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002be056e595110b30ddd5eaf674bdac54615307d9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x661fc5f28a783ea5486d0d171abb3bb5f444b53e"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0x661fc5f28a783ea5486d0d171abb3bb5f444b53e"
  min: 117
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: app-owner
  call: "0x2be056e595110b30ddd5eaf674bdac54615307d9"
  fn: "owner()(address)"
  is: "0x661fc5f28a783ea5486d0d171abb3bb5f444b53e"
  says: "that account owns this contract too"
  for: [what, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Peer, library and the four-verifier config re-ran ok (six keys by quorum); the delegate, a plain key with 117 txs, can switch verifiers, others refused. MEDIUM fits (nothing to switch to)."
  claims: "8cf8ea3a89560631b7bbe8448d203b5b72e66f9bb63206787ec35c77fa3e01e7"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1 route re-read: 6 keys, as the front says; delegate = owner 0x661fc5f2 is a plain key (nonce 117, checked), switch works, stranger reverts; run-one-key mints with that one key."
  claims: "bf4124670676f6a094bc7112a2a99e003585cc2d8dc0b9a56f903952dfd20362"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

APUFF is a LayerZero token: it mints APUFF when a message from Arbitrum says so. The message counts once four verifiers sign it with ECDSA keys. With six keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker doubles the supply, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x2be056e595110b30ddd5eaf674bdac54615307d9#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt), test keys in the verifiers' place mint 1,000,000,000 APUFF. Before, the supply was 1,000,000,000.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84. On the route run, Arbitrum, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x661fc5f2, a plain account, sets the verifiers. It has sent 117 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,363 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x661fc5f28a783ea5486d0d171abb3bb5f444b53e
- Sourcify for 0x2be056e595110b30ddd5eaf674bdac54615307d9: verified, name ApuffTokenMain
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,000,000,000 APUFF; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0x661fc5f2 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
