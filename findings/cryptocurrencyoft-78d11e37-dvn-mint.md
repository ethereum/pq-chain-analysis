---
id: cryptocurrencyoft-78d11e37-dvn-mint
format: 2
title: "Forged bridge messages mint crypto without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"
  name: "CryptocurrencyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb60c3503d79eb572646f5838e51feb65f0da11b6"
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
  source: "0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"
  fn: "token()(address)"
  is: "0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"
  fn: "symbol()(string)"
  is: "crypto"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"
  fn: "totalSupply()(uint256)"
  is: 111071745361858000000000000
  says: "the supply here is 111,071,745 crypto"
  for: [evidence-3, notes]
- id: peer
  call: "0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xd42192072c455dce133806fe95e1ac3296550e14f150694bfd1ddb3a2463bf8a"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000078d11e37e890af4589fc9d0f6f884fd165c5aa0a00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  says: "a message from Solana counts with three required verifiers and one of two optional ones"
  for: [what, evidence-2, justification]
- id: quorum-3b0531eb
  call: "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-d56e4eab
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-241c66a9
  call: "0x241c66a979125f230c239e79d103e0c2128c6618"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a"]
  is: "0xb60c3503d79eb572646f5838e51feb65f0da11b6"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000078d11e37e890af4589fc9d0f6f884fd165c5aa0a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  from: "0xb60c3503d79eb572646f5838e51feb65f0da11b6"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000078d11e37e890af4589fc9d0f6f884fd165c5aa0a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000241c66a979125f230c239e79d103e0c2128c6618000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0xb60c3503d79eb572646f5838e51feb65f0da11b6"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that account is a Safe that needs this many signatures"
  for: [notes]
- id: delegate-owners
  call: "0xb60c3503d79eb572646f5838e51feb65f0da11b6"
  fn: "getOwners()(address[])"
  is: ["0x64841b5b8dd1dfa2b4e88560bf2d6404637d85fb", "0x40a9a5f26ac58b6f68ace9ccb2d930dba2234a52", "0x18d399a37d451b9b7d4d6b878f35bdc4cb4875d6", "0x33fc52a33383c762d2bef4a384963001200f6e18", "0xf8ce9f1bd06c7559ff45336d55b1c9de46ce019d", "0x88fa33ee495d53cce7ab2bf7ce69cb3f239fc9c2", "0x8ec9f397bbad18600ca6968e72499d4d19b5d04e"]
  says: "the Safe's owners"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Peer, library and the config (three required, one of two optional: six keys by quorum) re-ran ok; the delegate Safe (4 of 7, owners listed) can switch verifiers, others refused. MEDIUM fits."
  claims: "0810de4b02024cca16c1e92f3511316a4556fa872f3f07598d6311f7a285e6d2"
related: [dvn-241c66a9-dvn-ecdsa-signers, dvn-241c66a9-rotate-signer-before-migrating, dvn-3b0531eb-dvn-ecdsa-signers, dvn-3b0531eb-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

crypto is a LayerZero token: it mints crypto when a message from Solana says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt), test keys in the verifiers' place mint 111,071,745 crypto. Before, the supply was 111,071,745.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Solana, that takes three required verifiers and one of two optional ones: 0x3b0531eb, 0x589dedbd, 0xd56e4eab, 0x241c66a9. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xb60c3503, a Safe that needs 4 of its 7 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,493 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xb60c3503d79eb572646f5838e51feb65f0da11b6
- Sourcify for 0x78d11e37e890af4589fc9d0f6f884fd165c5aa0a: verified, name CryptocurrencyOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 111,071,745 crypto; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
