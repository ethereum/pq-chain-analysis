---
id: contract-f9dba612-signer-upgrade-only
format: 2
title: Vault price signers must stay off real code until an upgrade
status: candidate
severity: INFORMATIONAL
justification: Works until three of its five price signers move to real code; only a code upgrade can replace the
  fixed keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9dba61260527724d567abbab573e751bf26cc7c#code
  proxy_of: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  copies: 1
  upgradeable: 'yes'
  admin: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: key1
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: the implementation embeds the first signer key as a constant
  for:
  - evidence-1
  - what
- id: key2
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 7351ce04be4b3e32572c4ec9135221d0691ba7d202
  says: the implementation embeds the second signer key as a constant
  for:
  - evidence-1
  - what
- id: key3
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 739c5ae89c4af6aa32ce58588dbaf90d18a855b6de
  says: the implementation embeds the third signer key as a constant
  for:
  - evidence-1
  - what
- id: idx1
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: '0'
  says: the first key is an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: idx2
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: '2'
  says: the second key is an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: idx3
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: '4'
  says: the third key is an authorised signer
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: '0xec459bc00000000000000000000000000000000000000000000000000000000000000001'
  says: any other address is refused as a signer
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getUniqueSignersThreshold()(uint8)
  is: '3'
  says: three distinct signers are required
  for:
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  says: the proxy runs the implementation that embeds the keys
  for:
  - justification
  - what
- id: admin
  call: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
  fn: getProxyAdmin(address)(address)
  args:
  - '0xf9dba61260527724d567abbab573e751bf26cc7c'
  is: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
  says: the ProxyAdmin controls this proxy
  for:
  - what
- id: adminowner
  call: '0x019aa9b2465e5d7fe129d95995e0b6d4734d5b62'
  fn: owner()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the ProxyAdmin's owner can upgrade the implementation
  for:
  - justification
  - what
- id: key4
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 73deb22f54738d54976c4c0fe5ce6d408e40d88499
  says: the implementation embeds signer 0xdeb22f54
  for:
  - evidence-1
  - what
- id: key5
  bytecode: '0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749'
  has: 73dd682daec5a90dd295d14da4b0bec9281017b5be
  says: the implementation embeds signer 0xdd682dae
  for:
  - evidence-1
  - what
- id: idx4
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: '1'
  says: 0xdeb22f54 is authorised signer 1
  for:
  - evidence-1
  - justification
  - what
- id: idx5
  call: '0xf9dba61260527724d567abbab573e751bf26cc7c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: '3'
  says: 0xdd682dae is authorised signer 3
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f9dba612, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/evidence-1/justification: five authorised signers (0x8bb8..,0xdeb2..,0x51ce..,0xdd68..,0x9c5a..)
    with threshold 3; prices stop only if three of the five move to code, not one. (the card was edited after this
    answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy of the unverified RedStone-signed vault 0x108a0cc4: signed price data needs 3 of 5 authorised
    signers whose keys are embedded in the implementation (getAuthorisedSignerIndex returns 0-4 for them and reverts
    for others; threshold 3), all plain; an upgrade through ProxyAdmin 0x019aa9b2 (owned by a plain account) can
    replace them. Moved from fixed-signer to signer-upgrade-only, INFORMATIONAL PQ-17. The refuter''s objection
    is corrected: the card names all five signers and says signed prices stop once three of them move to real code.
    Stays a candidate with its questions. Holds about $18 in sDAI. (Settled again after a notes-only resubmission.)'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show the five signer keys are constants in the implementation, the lookup maps only them, the threshold is 3, and only the ProxyAdmin upgrade replaces them"
  claims: "d8769e4ae7579282f786756c9d739962d50d8f31bd4e7a8fb086da515c3c6f56"
related: []
---

## What happens

This vault accepts signed price data only when three of its five authorised signers sign it with ECDSA. The five signer keys are fixed in its code; once three of them move their accounts to real code, signed prices stop being accepted until an upgrade replaces the keys.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x108a0cc4f56f8b9bb3a3db96bb88b7a8185fc749#code) embeds the five signer keys; the proxy authorises those and refuses any other.

## Reviewer notes

### Mechanism

The proxy delegates to the unverified implementation 0x108a0cc4 (EIP-1967 slot). Its RedStone-style signer lookup getAuthorisedSignerIndex(address) maps five constant addresses embedded in the bytecode (0x8bb8f32d, 0xdeb22f54, 0x51ce04be, 0xdd682dae, 0x9c5ae89c) to indexes 0 to 4 and reverts with 0xec459bc0 for any other address; getUniqueSignersThreshold() is 3. Signed price data recovered with ecrecover counts only for those keys. No setter changes them; the ProxyAdmin 0x019aa9b2, owned by the plain account 0x8fa9aa69, can upgrade the implementation and so replace them. The study's recoveries returned three of them (0x8bb8f32d, 0x51ce04be, 0x9c5ae89c); all five are plain accounts at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored, replaceable signer set: the keys are constants in the bytecode and the lookup reverts for any other address.
- Ruled out: fixed-signer with no way out: the ProxyAdmin's owner can upgrade the implementation.

### Questions

- Which function carries the signed price data? The reader's decompile points at the rebalancer-only functions 0xa730c6e1, 0x016baf63 and 0xb3ff7a35 (rebalancer 0xd6ba694d), but this draft could not confirm it from the bytecode.
- Who holds the five signer keys (presumably RedStone's oracle nodes), and whose money the vault holds, are not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
