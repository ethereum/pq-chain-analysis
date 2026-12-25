---
id: contract-0af67d09-7702-own-key-only
format: 2
title: HideMeBurnerExecutor account runs signed batches only for its own key
status: confirmed
severity: INFORMATIONAL
justification: Refuses a batch signed by another key, even one whose address holds code answering ERC-1271.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0af67d09005041517562a7cd5a71b5f4a2196e98'
  code: bytecode
  code_url: https://etherscan.io/address/0x0af67d09005041517562a7cd5a71b5f4a2196e98#code
  copies: 2
  family: '0xcce89223eb547e2b43684e0d575fc2c150e393a92bb867e4fe65fd497c5c9cde'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep signed batches off any path you depend on before moving this account's key to real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0af67d09005041517562a7cd5a71b5f4a2196e98'
  is: delegation
  target: '0x99810b4ef659e3234d42986271c7b1d17c19532e'
  says: this account's code is an EIP-7702 delegation to the delegate
  for:
  - evidence-1
  - what
- id: name
  call: '0x0af67d09005041517562a7cd5a71b5f4a2196e98'
  fn: NAME()(string)
  is: HideMeBurnerExecutor
  says: the account's delegated code returns this name
  for:
  - what
- id: digest-call
  call: '0x54424600cca96578eed2e94d66ebd8a35548ee80'
  data: '0x4185ba7400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x54424600cca96578eed2e94d66ebd8a35548ee80':
      code: '0xef010099810b4ef659e3234d42986271c7b1d17c19532e'
  is: '0xa7242f714762d29fda38cf79b1a48fd70c77ae5ed43d677bf748d1c134401e9c'
  says: a throwaway account given the delegation returns the digest of a one-call batch at nonce 0
  for:
  - notes
- id: own-ok
  call: '0x54424600cca96578eed2e94d66ebd8a35548ee80'
  data: '0x143ca9b00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc16b854b8f48b129d273d1ea3a89c17eed90d1d75d1c730edf93037d716b39745f382989bba816c2e9e76999c94ffb21ea6c05657bbcbeaeddd3603dec53fea1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x54424600cca96578eed2e94d66ebd8a35548ee80':
      code: '0xef010099810b4ef659e3234d42986271c7b1d17c19532e'
  is: 0x
  says: execute accepts the batch signed by the throwaway account's own key over that digest
  for:
  - action
  - justification
  - what
- id: other-refused
  call: '0x54424600cca96578eed2e94d66ebd8a35548ee80'
  data: '0x143ca9b00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bb635286ce8817c70d20c7f30de8a866273344f0bcd0c2837fbcfb0ec023d6fd31e02847f580dcee2c51d93f7568e7ffc96dd2368111a84d0af9efdedb8984b41c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x54424600cca96578eed2e94d66ebd8a35548ee80':
      code: '0xef010099810b4ef659e3234d42986271c7b1d17c19532e'
  reverts_with: '0x82b42900'
  says: the same call with a signature by another key over the same digest reverts
  for:
  - justification
  - what
- id: other-1271-refused
  call: '0x54424600cca96578eed2e94d66ebd8a35548ee80'
  data: '0x143ca9b00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bb635286ce8817c70d20c7f30de8a866273344f0bcd0c2837fbcfb0ec023d6fd31e02847f580dcee2c51d93f7568e7ffc96dd2368111a84d0af9efdedb8984b41c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x54424600cca96578eed2e94d66ebd8a35548ee80':
      code: '0xef010099810b4ef659e3234d42986271c7b1d17c19532e'
    '0x0cd9262aad1906506a7bf3c7b1fcf30b2ff6db81':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x82b42900'
  says: the same call still reverts when the other key's address holds code that answers the ERC-1271 magic value
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x0af67d09, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, name, own-ok, other-refused and other-1271-refused all returned as stated: own-key signature accepted, another key's reverts (0x82b42900) with and without ERC-1271 code."
  claims: "cd17278c9645535caa2e6bc497dabe0b8bed8cc877fcbeddc074a02fd521dd9e"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed on a throwaway account given the delegation: execute takes only the account own-key signature, refuses another key even with ERC-1271 code there; no duplicate."
  claims: "41a8a306f4310e0897152ce1a70a298f9f358cdd87bf6140a49ce583384b9328"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b0e24c9e8823aa94c3643eb38f34050400f9d4526ad743d5cc6f9fc08164f31d"
related: []
---

## What happens

This account runs delegated code that names itself HideMeBurnerExecutor. An account given this delegation runs a signed batch when the account's own key signed it. It refuses a batch signed by another key, also when that key's address holds code answering ERC-1271.

## Evidence

- [The delegate's code](https://etherscan.io/address/0x99810b4ef659e3234d42986271c7b1d17c19532e#code) is run by this account.

## Reviewer notes

### Mechanism

deleg shows the account's code is a delegation to the delegate. own-ok runs execute on a throwaway account given that delegation with a signature by its own key over the digest the delegate returns (digest-call). other-refused changes only the signing key and reverts; other-1271-refused adds ERC-1271-answering code at the other key's address and still reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: a direct-call path: not read, so the card makes no claim about it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
