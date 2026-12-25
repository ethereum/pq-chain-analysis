---
id: contract-004d4263-7702-own-key-only
format: 2
title: Account logic runs signed batches only for the account's own key
status: confirmed
severity: INFORMATIONAL
justification: An account given this logic accepts a signed batch only from its own key.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x004d426315474a86d34bb4340505f037d2b67782'
  code: bytecode
  code_url: https://etherscan.io/address/0x004d426315474a86d34bb4340505f037d2b67782#code
  copies: 15
  family: '0x075dc1cf1c222dc76b1c1a9b4ed23adf2530555bf50366d405e4cd1332e36dbf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: deleg
  code: '0x004d426315474a86d34bb4340505f037d2b67782'
  is: delegation
  target: '0x3fb5b354724a19e552e23384e347b07504b960a7'
  says: this address holds an EIP-7702 delegation to the logic at the target
  for:
  - evidence-1
  - what
- id: ownone
  call: '0xbb2dc553881fa2142ecebefc81f7a973fcf2470f'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e788475d321d57f704cfff947ccfe05f1a8e6522291d19dd0ec9554b4a4ec1a34cda6ea2619d0612c5eeb86c9db150713172e553aa2a7ae1ba065ef191971e041b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xbb2dc553881fa2142ecebefc81f7a973fcf2470f':
      code: '0xef01003fb5b354724a19e552e23384e347b07504b960a7'
  says: a throwaway account given the delegation accepts a batch signed by its own key
  for:
  - justification
  - what
- id: otherone
  call: '0xbb2dc553881fa2142ecebefc81f7a973fcf2470f'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004150ce7c2e8c54e0989fb34fa5898222fd00f06c756c5a898db5546a3caf04b6005d6a16dd0153aac2234d4320cab891558b9ebb313335acc76856e6f680622d1c1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  override:
    '0xbb2dc553881fa2142ecebefc81f7a973fcf2470f':
      code: '0xef01003fb5b354724a19e552e23384e347b07504b960a7'
  says: the same account and batch signed by a different key is refused
  for:
  - justification
  - what
- id: owntwo
  call: '0xff661fef29af729ecb7db770a05d6394a09c4412'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004150ce7c2e8c54e0989fb34fa5898222fd00f06c756c5a898db5546a3caf04b6005d6a16dd0153aac2234d4320cab891558b9ebb313335acc76856e6f680622d1c1c00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0xff661fef29af729ecb7db770a05d6394a09c4412':
      code: '0xef01003fb5b354724a19e552e23384e347b07504b960a7'
  says: a second throwaway account given the delegation accepts the same batch signed by its own key
  for:
  - justification
  - what
- id: othertwo
  call: '0xff661fef29af729ecb7db770a05d6394a09c4412'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e788475d321d57f704cfff947ccfe05f1a8e6522291d19dd0ec9554b4a4ec1a34cda6ea2619d0612c5eeb86c9db150713172e553aa2a7ae1ba065ef191971e041b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  override:
    '0xff661fef29af729ecb7db770a05d6394a09c4412':
      code: '0xef01003fb5b354724a19e552e23384e347b07504b960a7'
  says: that second account refuses the first account's signature on the same batch
  for:
  - justification
  - what
- id: no1271
  selector: '0x3fb5b354724a19e552e23384e347b07504b960a7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x004d4263, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1: the card never states the consequence (signatures stop counting if the account takes real
    code); readers rely on the Found-by line'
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
  note: "tools/verify_card.py, another model, from --prepare: deleg reads the 23-byte delegation to 0x3fb5b354; ownone/owntwo accept own-key signatures and otherone/othertwo revert 'Invalid signature' with only the signature changed; no1271 reads isValidSignature absent."
  claims: "6388020b1a32baed507a0b3723fddf88ce3dff7c74246924f735922c846e4a45"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed checks with the delegation placed on two accounts: the own-key batch passes and the other-key batch reverts 'Invalid signature'; the logic has no ERC-1271 function."
  claims: "0ee7bc300e06608438657ac9b3a415f99fa584174d2428cdefc62d2e312c3cb5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 15, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "12db2fa9262aca0ac205454510ea74009903f9cc72f8782317371963fab46b68"
related: []
---

## What happens

This address holds an EIP-7702 delegation to logic that runs a signed batch of calls only when the signature is by the account's own key. A signature by any other key is refused with Invalid signature.

## Evidence

- [The address's code](https://etherscan.io/address/0x004d426315474a86d34bb4340505f037d2b67782#code) is a delegation to the logic.
- [The delegate](https://etherscan.io/address/0x3fb5b354724a19e552e23384e347b07504b960a7#code) has no ERC-1271 isValidSignature function.

## Reviewer notes

### Mechanism

ownone, otherone, owntwo and othertwo run one batch against throwaway accounts given the delegation: each accepts only its own key's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 accounts delegate to this code.
- Ruled out: an ERC-1271 path: no1271 shows the isValidSignature selector absent from the delegate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 16 -> 15, every account on the delegate at block 26,438,999 (#3670).
