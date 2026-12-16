---
id: rescue-25b2e6fb-7702-own-key-only
format: 2
title: Account logic that accepts only the account's own signature
status: confirmed
severity: INFORMATIONAL
justification: Accepts only the account's own signature, with no other branch to ask.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  name: Rescue
  code: verified
  code_url: https://etherscan.io/address/0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  file: project/contracts/Rescue.sol
  line: 19
  has: contract Rescue {
  says: the contract is declared Rescue
  for:
  - name
- id: exec
  source: '0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  file: project/contracts/Rescue.sol
  line: 91
  has: function executeBatch(Batch calldata batch, bytes calldata signature) external {
  says: executeBatch takes a batch and a signature
  for:
  - what
- id: recover
  source: '0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  file: project/contracts/Rescue.sol
  line: 105
  has: digest.tryRecover(signature);
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: self
  source: '0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  file: project/contracts/Rescue.sol
  line: 106
  has: signer != address(this)
  says: the batch is refused unless the recovered signer is the executing account
  for:
  - evidence-1
  - justification
  - what
- id: ok-own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xf0ac51c000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419ad7c1fcabf8916d17087ba311d0f644bed47834729a6dc860008aec1e6ce4cc25ce9b2edc3e55f9d9adb504cbdaf331b60493e7e822524dd096ed080d26872d1b00000000000000000000000000000000000000000000000000000000000000'
  says: with the account given the delegation, its own key's signature over an empty batch is accepted
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010025b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  is: 0x
  for:
  - what
- id: bad-target
  call: '0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  data: '0xf0ac51c000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419ad7c1fcabf8916d17087ba311d0f644bed47834729a6dc860008aec1e6ce4cc25ce9b2edc3e55f9d9adb504cbdaf331b60493e7e822524dd096ed080d26872d1b00000000000000000000000000000000000000000000000000000000000000'
  says: the same signature run at the logic's own address is refused as BadSignature naming the key's address
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010025b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  reverts_with: '0x9a7d38d90000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  for:
  - notes
- id: bad-signer
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xf0ac51c000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410248d242deee4663b428694abfbfb78dd74b194d8fd6c2c7c69d436652f3cf7411473e5923b6ec489521e3d03e7e99805391e6104d6767a860fb4d4fb8e200401c00000000000000000000000000000000000000000000000000000000000000'
  says: with the account given the delegation, another key's signature on the same batch is refused as BadSignature
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef010025b2e6fb74fe4a186f1b3f25b289439fcc80aaca'
  reverts_with: '0x9a7d38d90000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf'
  for:
  - evidence-1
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
- who: r-0x25b2e6fb, the row's refuter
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
    only from the account''s own key (bytecode-level differential); refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rescue.sol:106 reverts BadSignature(signer) unless signer == address(this); ok-own, bad-target and bad-signer differ in one variable each and match."
  claims: "ae2ef18df7ae7d3031afccb2593fe7a4e9dce176d6affb4fa3fc4f3ede3f164d"
related: []
---

## What happens

executeBatch runs a signed batch of calls as the account that delegates to this logic. It accepts the signature only if it recovers to that account itself; another key's signature is refused.

## Evidence

- [executeBatch](https://etherscan.io/address/0x25b2e6fb74fe4a186f1b3f25b289439fcc80aaca#code) reverts with BadSignature unless the signature recovers to the account running it.

## Reviewer notes

### Mechanism

recover and self show executeBatch recovers the signer and refuses unless it equals the executing account. ok-own, bad-target and bad-signer differ in one variable each: the account's own signature at a delegated account passes; the same signature run at another address, or another key's signature at the delegated account, reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for signers with real code: recover and self show the refusal follows the recovery directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
