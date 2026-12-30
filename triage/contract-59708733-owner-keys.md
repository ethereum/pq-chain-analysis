---
id: contract-59708733-owner-keys
format: 2
title: Three forged keys empty this wallet, whose five signers can never change
status: candidate
severity: CRITICAL
justification: Three forged keys take everything; the signers were fixed at the start and can only pay the money out.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x59708733fbbf64378d9293ec56b977c011a08fd2#code
  proxy_of: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 166525767
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move everything to a wallet that checks post-quantum signatures before the signer keys can be recovered.
evidence_level: executed
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
related: []
checks:
- id: onlysigner
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  data: '0xca34837b000000000000000000000000ed9ab5bc05a0152b9dc2f7902e8369af7bc187710000000000000000000000000000000000000000000000a2a15d09519be0000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000006af405f700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041369c63f51bf1385dfc694f01fe3730dd02c6fba4ce9d5dd8ff8b7a2191e6b07371c8b49082b74f870d3946aa8a98016440c912613f4e3c0b8e4aad447b1ba6b61b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418a6d331ece03d994d2ddc597bf1c8f7e5ea382b7208b414cdd263d1b4e5093c31cb2d65aa176be58a00150adfbf646eac4b208cf1c8426741ac9d51bde7ea3d91c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Non-signer in onlySigner method
  says: 'the real spend sent by a non-signer reverts: the sender must be a signer'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: need2
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 7369676e6174757265206e6565642032
  says: the spend requires two signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: distinct
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 746f207365636f6e645369676e6572
  says: 'the code refuses a first signer equal to the second (''...to secondSigner''): the two signers must differ'
  for:
  - evidence-2
  - justification
  - what
- id: not-sender
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 746f206d73672e73656e646572
  says: a revert text requires the signers to differ from msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: init-closed
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  fn: init(address[])()
  args:
  - - '0x7f6a0886e9c06635802c823b1e01fa5ace23012f'
  reverts_with: Contract already initialized
  says: init, the only function that sets signers, cannot run again
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0d424072d658e6abd92c36f8fc16fd6479ae15a0'
  has: 631626ba7e
  absent: true
  says: no isValidSignature selector in the wallet code
  for:
  - justification
- id: signer-1
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  fn: isSigner(address)(bool)
  args:
  - '0x7f6a0886e9c06635802c823b1e01fa5ace23012f'
  is: true
  says: one of the five signers
  for:
  - what
  - notes
- id: signer-1-plain
  code: '0x7f6a0886e9c06635802c823b1e01fa5ace23012f'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-2
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  fn: isSigner(address)(bool)
  args:
  - '0x6761ee52d24b4519f2ad3c7b80d6d5b57b825b74'
  is: true
  says: one of the five signers
  for:
  - what
  - notes
- id: signer-2-plain
  code: '0x6761ee52d24b4519f2ad3c7b80d6d5b57b825b74'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-3
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  fn: isSigner(address)(bool)
  args:
  - '0x1458e52d23b531df0e5a2b0d8db43d85018069f9'
  is: true
  says: one of the five signers
  for:
  - what
  - notes
- id: signer-3-plain
  code: '0x1458e52d23b531df0e5a2b0d8db43d85018069f9'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-4
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  fn: isSigner(address)(bool)
  args:
  - '0xd59a643bbb558cdbfdc1f9747aa171218bdc3357'
  is: true
  says: one of the five signers
  for:
  - what
  - notes
- id: signer-4-plain
  code: '0xd59a643bbb558cdbfdc1f9747aa171218bdc3357'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-5
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  fn: isSigner(address)(bool)
  args:
  - '0xe4af0df01622386bf1d3589ba325c66293850632'
  is: true
  says: one of the five signers
  for:
  - what
  - notes
- id: signer-5-plain
  code: '0xe4af0df01622386bf1d3589ba325c66293850632'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: three-keys
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  data: '0xca34837b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000128dac114da3edfdfd0400000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ebd068911d6f5f16b8416a8a3f60fa24bc94ce92f30e24b822c0c0a39360c3e1520a54afe800d6681f7913ba65c6e374484b9b7f6b715a494ae4df894850a60c1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415035a79788d18a3462a83599bd3a19a3cffebdd5d091f52358f5eca498dffad73019274d0dfec85adcb45bd58f9ce7053d8b22248b0e03e6fb165d54c3946a5e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x64aeaa285ea21514520ec04800ce7664cd014df8'
  override:
    '0x59708733fbbf64378d9293ec56b977c011a08fd2':
      stateDiff:
        '0x07fdd97a19630a6dd7534cd25d374c881964c7f0ebf837235ba8586856541457': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xde87f8cac70a953d8fa2e1a85a5499e82202bdbc0e12867fa516761900142b1e': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3e564c15feda55c7931ba5041d2847a6fdbb0c9be8500df92709472d200927ee': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'one test signer key sends and two others sign: the wallet pays all its 87,616 ETH to an attacker'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: one-key-short
  call: '0x59708733fbbf64378d9293ec56b977c011a08fd2'
  data: '0xca34837b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000128dac114da3edfdfd0400000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ebd068911d6f5f16b8416a8a3f60fa24bc94ce92f30e24b822c0c0a39360c3e1520a54afe800d6681f7913ba65c6e374484b9b7f6b715a494ae4df894850a60c1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004158f465ca38cdab0208f7625f5a1e2fe30e81bfd1fee9c90a7b08395e83a4247e3edf4d8cd1d61658ee512f88eeba17f70961779eb630c5505d5d87b0ef87f9f21c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x64aeaa285ea21514520ec04800ce7664cd014df8'
  override:
    '0x59708733fbbf64378d9293ec56b977c011a08fd2':
      stateDiff:
        '0x07fdd97a19630a6dd7534cd25d374c881964c7f0ebf837235ba8586856541457': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xde87f8cac70a953d8fa2e1a85a5499e82202bdbc0e12867fa516761900142b1e': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3e564c15feda55c7931ba5041d2847a6fdbb0c9be8500df92709472d200927ee': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e496e76616c6964207369676e6572000000000000000000000000000000000000'
  says: with one signer key fewer the same payment is refused
  for:
  - evidence-1
  - notes
---

## What happens

This wallet has five signers. One sends a payment and two others approve it with ECDSA signatures. A quantum attacker who recovers three of the five keys can pay everything out to itself, 87,616 ETH among it. The signers were set once, so no key can be replaced.

## Evidence

- In a simulation, three test signer keys make [the wallet](https://etherscan.io/address/0x59708733fbbf64378d9293ec56b977c011a08fd2) pay all its 87,616 ETH to an attacker; with one key fewer the payment is refused.
- The [wallet's code](https://etherscan.io/address/0x0d424072d658e6abd92c36f8fc16fd6479ae15a0#code) wants a signer as sender and two different signatures; its one function that sets signers can't run again.

## Reviewer notes

### Mechanism

The wallet is a minimal proxy of unverified code at 0x0d424072. Its payment function 0xca34837b hashes the word ETHER, the destination, value, data and expiry, recovers two signers from 65-byte signatures, and wants both to be signers, different from each other and from the sender. That hash was found by matching it to a real payment, 0x14a78281, whose signatures recover two of the five signers. The code has no other function that pays, and none that adds a signer after the setup.

### Checks

- eth_getCode at block 26,740,000: 45 bytes
- EIP-1167 clone of 0x0d424072d658e6abd92c36f8fc16fd6479ae15a0 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan for 0x59708733fbbf64378d9293ec56b977c011a08fd2: not verified
- Sourcify and Etherscan for 0x0d424072d658e6abd92c36f8fc16fd6479ae15a0: not verified
- value at block 26,740,000: 87,615.99 ETH + 3 priced tokens = $166,525,767
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the signers, and the signers paying the money out is no fix. It would be MEDIUM if the money is shown to be the signers' own.
- Whose money: 76% by value came from the plain account 0x1ab4973a and 21% from 0xed9ab5bc, which are no signers and sent no signer its first ETH. 2.4% came from 0x70213959, a wallet with the same five signers, whose own money isn't traced. So no test of #6497 covers the money held (Etherscan, every transfer).
- The simulation makes test keys signers with an override; the wallet runs its real code.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-30: MEDIUM to CRITICAL (step 4 and #6482, the census on #6612): `whose: users` rested on where a payout goes, not on whose money it is. Checks, runs and value written again at block 26,740,000; back to a candidate.

### Questions

- Whose money does this wallet hold?
