---
id: implementation-3378932e-rotate-signer-before-migrating
format: 2
title: Guardian key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the one guardian takes real code, messages stop and users can''t make it vouch; it signs its own successor.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3378932e90dbf0724edfd470f5b2ead2333d89eb'
  code: bytecode
  code_url: https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code
  proxy_of: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  copies: 4
  family: 3706c4176f5129fc60daf883320d038a
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Replace the guardian key through a new guardian set before moving that key's account to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 959
  has: address signatory = ecrecover(hash, sig.v, sig.r, sig.s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 977
  has: if(signatory != guardianSet.keys[sig.guardianIndex]){
  says: the recovered address is compared with the stored guardian key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 1708
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set can be submitted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: currentset
  source: '0xf7c74241c02e649e206838cce6d16b9ba4509021'
  file: Implementation.sol
  line: 1827
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: governance messages must be signed by the current guardian set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: index
  call: '0x3378932e90dbf0724edfd470f5b2ead2333d89eb'
  fn: getCurrentGuardianSetIndex()(uint32)
  args: []
  is: '0'
  says: the current guardian set index is 0
  for:
  - what
- id: set0
  call: '0x3378932e90dbf0724edfd470f5b2ead2333d89eb'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - '0'
  is:
  - - '0xe38331ee9c9717ec7c5861b20d95a7dd5a8187cd'
  - 0
  says: set 0 holds one key
  for:
  - what
- id: keycode
  code: '0xe38331ee9c9717ec7c5861b20d95a7dd5a8187cd'
  is: empty
  says: that key's account has no code at the block
  for:
  - justification
  - what
- id: "who-sends"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "Implementation.sol"
  line: 859
  has: "function parseAndVerifyVM(bytes calldata encodedVM) public view"
  says: "anyone can have a signed message checked"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3378932e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Messages.sol:116,134 ecrecover vs guardianSet.keys; Governance.sol:79,198 new set needs current index; set 0 holds one key (index 0, expiry 0), key account empty."
  claims: "4f276868398e354f7de415fe004b7f7d3d744dce43af16a501dfcdbb40a2be9f"
related: []
---

## What happens

Messages are accepted when signatures recovered with ecrecover match the keys of the current guardian set, which holds one key. If that key's account takes real code, no message passes, nor a new guardian set, and whoever waits for one can't make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code) recovers each signature with ecrecover and compares it with the guardian key at the given index.
- [submitNewGuardianSet](https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code) installs a new set only for a message signed by the current set.

## Reviewer notes

### Mechanism

ecrecover and compare show the recovery and the match against the stored key, with no ERC-1271 branch in those lines. setter and currentset show the replacement path. set0 and index show the stored set; keycode shows the key's account has no code at the block. Any contract or user brings the guardian's signature. No contract holding money was found that relies on this core: only relayer code 0xcc65caf8 names it. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a key with real code: ecrecover and compare show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
