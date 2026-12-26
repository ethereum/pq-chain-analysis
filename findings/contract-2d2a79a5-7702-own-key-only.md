---
id: contract-2d2a79a5-7702-own-key-only
format: 2
title: Account logic accepts only its own key, so real code would lock the account
status: confirmed
severity: INFORMATIONAL
justification: Only the account's own key is accepted; it would break if the account takes this logic as real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d2a79a5cedadd9c7151c05e6f502fc251fd12d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d2a79a5cedadd9c7151c05e6f502fc251fd12d0#code
  copies: 3
  family: '0xb25542a2cc7212c0d6c90fc2401db4e59bd3a88006fa79be7a94f9dbffa1f6f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x2d2a79a5cedadd9c7151c05e6f502fc251fd12d0'
  is: delegation
  target: '0x57c819979bcc134c1622fb89ba2b6cad1c972bba'
  says: the account's code is an EIP-7702 delegation to 0x57c81997
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delcode
  code: '0x57c819979bcc134c1622fb89ba2b6cad1c972bba'
  is: contract
  bytes: 1953
  says: the delegate is a 1,953-byte contract
  for:
  - evidence-1
  - what
- id: ownsig
  call: '0x8788027a75f59d7f0502e04d44dea96487e7e90f'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0xd1d83eb42913f2a2eb167ebba80167f306924788aa643c15c5ee984de9496274318d5e83369402379fdc970106ac81ecfdc11ba64218c91ce83342bca7f46ae81b'
  is: ''
  override:
    '0x8788027a75f59d7f0502e04d44dea96487e7e90f':
      code: '0xef010057c819979bcc134c1622fb89ba2b6cad1c972bba'
  says: an account with a fresh key and this delegation runs a batch signed by its own key
  for:
  - justification
  - what
- id: othersig
  call: '0x8788027a75f59d7f0502e04d44dea96487e7e90f'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0xcac57b18601028a3cea4ea6e1cbeb2cd6d19dce3f9ba99f91ba2ba542160668641d6fbe94dc0c7d292b4c3c64d72f0a95dee809dcf636c18f79cb89e765d56921c'
  reverts_with: bad signer
  override:
    '0x8788027a75f59d7f0502e04d44dea96487e7e90f':
      code: '0xef010057c819979bcc134c1622fb89ba2b6cad1c972bba'
  says: the same batch signed by another key reverts with bad signer
  for:
  - evidence-2
  - what
- id: stub1271
  call: '0x8788027a75f59d7f0502e04d44dea96487e7e90f'
  fn: execute((address,uint256,bytes)[],bytes)()
  args:
  - []
  - '0xcac57b18601028a3cea4ea6e1cbeb2cd6d19dce3f9ba99f91ba2ba542160668641d6fbe94dc0c7d292b4c3c64d72f0a95dee809dcf636c18f79cb89e765d56921c'
  reverts_with: bad signer
  override:
    '0x8788027a75f59d7f0502e04d44dea96487e7e90f':
      code: '0xef010057c819979bcc134c1622fb89ba2b6cad1c972bba'
    '0xc77927a8a3e32ebb2d2048862044764df3fbda90':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  says: another key's signature still reverts when that key's address has code answering the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x8788027a75f59d7f0502e04d44dea96487e7e90f'
  fn: execute((address,uint256,bytes)[])()
  args:
  - []
  reverts_with: not self
  override:
    '0x8788027a75f59d7f0502e04d44dea96487e7e90f':
      code: '0xef010057c819979bcc134c1622fb89ba2b6cad1c972bba'
  says: the direct batch call from another caller reverts with not self
  for:
  - evidence-2
  - what
- id: selfdirect
  call: '0x8788027a75f59d7f0502e04d44dea96487e7e90f'
  fn: execute((address,uint256,bytes)[])()
  args:
  - []
  is: ''
  from: '0x8788027a75f59d7f0502e04d44dea96487e7e90f'
  override:
    '0x8788027a75f59d7f0502e04d44dea96487e7e90f':
      code: '0xef010057c819979bcc134c1622fb89ba2b6cad1c972bba'
  says: the direct batch call from the account itself runs
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-2d2a79a5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Works while the account keeps its delegation'' is false; the account''s own
    transaction runs out of gas under EIP-8151 alone (replay), so say the sender''s gas limit breaks it and point
    to that row (the card was edited after this answer)'
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL, a candidate at bytecode level: an EIP-7702 delegation to unverified code;
    an account given that delegation accepts a signed batch call only for its own key''s signature (differentials;
    no ERC-1271 effect), and a direct batch call only from itself. Reader corrections: after the refuter''s objection
    the justification no longer says the account keeps working under its delegation (its own transaction fails under
    EIP-8151 on its gas limit: the account''s sender-gas-limits row, a question because the replay is unpublished);
    after two reviewer rejections the replay sentence, the stored-signer ruling, the live claim (a counter and a
    tx not tied to a signed batch) and every statement about this account read from a substituted address were dropped,
    whose emptied; refuter answer kept as refute-before-edit.json.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg/delcode read the real delegation; ownsig/othersig/stub1271/direct/selfdirect are PQ-20's own replay-with-delegate-code test, matching the own-key-only wording."
  claims: "3ec45125a324c30687266cb8125f28af1fab1f55689183d697f8ef4c5589b1d8"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed: own-key batch runs, another key reverts bad signer even with 1271 stub, direct call not self; delegation check ok; no duplicate."
  claims: "80f2f2361e24bc8384d012b40408b0c19c403a363b520cde0c44c8977a50a6f1"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "bbc37efb76772f67277806da3c859b3cb7aaee8f34a53d5808a2077a55b6e3e7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "91d9acc43c6673c26c840f1faba5c77c1f43b46aff04ea8a17873f4882ff8f18"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation. An account given that delegation accepts a signed batch call only for its own key's signature, and a direct batch call only from itself. As real code, its key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x2d2a79a5cedadd9c7151c05e6f502fc251fd12d0) delegates to [this code](https://etherscan.io/address/0x57c819979bcc134c1622fb89ba2b6cad1c972bba#code).
- The [same code](https://etherscan.io/address/0x57c819979bcc134c1622fb89ba2b6cad1c972bba#code) refuses a signed batch call for another key's signature and a direct batch call from anyone but the account.

## Reviewer notes

### Mechanism

deleg shows the account's code is a delegation to the code named in delcode. ownsig and othersig show that a signed batch call on an account given that delegation runs for its own key's signature and reverts for another key's. stub1271 shows a signer with code answering the ERC-1271 magic value does not change that. direct and selfdirect show the direct batch call reverts for anyone but the account itself. eip and eip3607 give the effect of real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 branch for signers with code: stub1271 shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
