---
id: batchcallandsponsor-28812338-7702-own-key-only
format: 2
title: BatchCallAndSponsor accepts a signed request from the account's own key
status: confirmed
severity: INFORMATIONAL
justification: 'Notice only: given the delegation, the code accepts a request signed by the account itself and refuses
  another key.'
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x288123384f74bc2ac32b351237875c6fc0d49cf7'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0x288123384f74bc2ac32b351237875c6fc0d49cf7#code
  copies: 2
  family: 34aed935f26bd0c99a4231e847a71772
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x288123384f74bc2ac32b351237875c6fc0d49cf7'
  file: src/BatchCallAndSponsor.sol
  line: 22
  has: contract BatchCallAndSponsor {
  says: the verified source names the contract BatchCallAndSponsor
  for:
  - name
- id: rec
  source: '0x288123384f74bc2ac32b351237875c6fc0d49cf7'
  file: src/BatchCallAndSponsor.sol
  line: 59
  has: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
  says: the signed execute request recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x288123384f74bc2ac32b351237875c6fc0d49cf7'
  file: src/BatchCallAndSponsor.sol
  line: 60
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must equal the account running the code
  for:
  - evidence-1
  - justification
  - what
- id: own
  call: '0x90d8d06ed060407ff9c3f5af3e02228489173d97'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c4e23b983907a5b62e1bc7b53465797e436f32e5c06d636dc97d26f72d1bfd5b58c83aff266c0fbb8595d4b8f666fd7913d4979475ae758da001996e86cef2b61b00000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  override:
    '0x90d8d06ed060407ff9c3f5af3e02228489173d97':
      code: '0xef0100288123384f74bc2ac32b351237875c6fc0d49cf7'
  says: with the delegation code, a signature by the account's own key is accepted
  for:
  - justification
  - what
- id: other
  call: '0x90d8d06ed060407ff9c3f5af3e02228489173d97'
  data: '0x6171d1c900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416c64856b31f27bfb5ec239b45e0d3ae52e30fee3e38cbf600da0be8a87739d5d54c238db14a3867f4eac09fbabfdac366a914c838cd5fd684833437305a2bc5b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  override:
    '0x90d8d06ed060407ff9c3f5af3e02228489173d97':
      code: '0xef0100288123384f74bc2ac32b351237875c6fc0d49cf7'
  says: the same call with a signature by another key reverts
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
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x28812338, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential); refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (src/BatchCallAndSponsor.sol:59-60) recovers the signer and requires it equal address(this); own call returns, other-key call reverts 'Invalid signature' under the delegation override."
  claims: "1519a469a4315c02a72a974e7353e28b51d21a10716871678567ceaddadbceec"
related: []
---

## What happens

An account given this code by an EIP-7702 delegation runs a signed execute request when the signature recovers to the account itself. The same request signed by another key reverts.

## Evidence

- [execute](https://etherscan.io/address/0x288123384f74bc2ac32b351237875c6fc0d49cf7#code) requires the recovered signer to equal the account running the code; another key reverts.

## Reviewer notes

### Mechanism

Check rec recovers the signer of the signed execute request; check cmp requires it to equal address(this). Checks own and other differ only in the signature: the account is given the delegation code, and the call returns for its own key and reverts for another key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Nothing is said of a real account's use; the checks run on a throwaway account given the delegation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
