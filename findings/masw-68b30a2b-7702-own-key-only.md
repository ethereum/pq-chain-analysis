---
id: masw-68b30a2b-7702-own-key-only
format: 2
title: Account logic that checks a signature against the account itself
status: candidate
severity: INFORMATIONAL
justification: The account's own key signature passed and a different signature reverted; a notice for its key holder.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68b30a2bf6ff806c735069b2909b183f2c13e1da'
  name: MASW
  code: verified
  code_url: https://etherscan.io/address/0x68b30a2bf6ff806c735069b2909b183f2c13e1da#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56c2317ded0501519ea725452ba4b0d2448084d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x68b30a2bf6ff806c735069b2909b183f2c13e1da'
  file: project/contracts/MASW.sol
  line: 88
  has: contract MASW is IERC721Receiver, IERC1155Receiver {
  says: the contract is named MASW
  for:
  - name
- id: entry
  source: '0x68b30a2bf6ff806c735069b2909b183f2c13e1da'
  file: project/contracts/MASW.sol
  line: 283
  has: require(_isValidSig(digest, signature), InvalidSignature());
  says: the batch entry requires its signature to pass _isValidSig
  for:
  - evidence-1
  - what
- id: self
  source: '0x68b30a2bf6ff806c735069b2909b183f2c13e1da'
  file: project/contracts/MASW.sol
  line: 372
  has: return digest.recover(sig) == address(this);
  says: with no recovery module the signature must recover to the account itself
  for:
  - evidence-1
  - justification
  - what
- id: module
  source: '0x68b30a2bf6ff806c735069b2909b183f2c13e1da'
  file: project/contracts/MASW.sol
  line: 377
  has: IRecoveryModule(module).isValidSignature(digest, sig) == 0x1626ba7e;
  says: with a recovery module set, the module is asked instead
  for:
  - notes
- id: nomod
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  fn: recoveryModule()(address)
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef010068b30a2bf6ff806c735069b2909b183f2c13e1da'
  is: '0x0000000000000000000000000000000000000000'
  says: an account given only this delegation has no recovery module set
  for:
  - what
- id: own
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  data: '0xec7005c500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b6c5be6d7ba7ab4ab315d3f23c21b98fb10767245e696872ea2cb4d9678900e414729393f8a309bb1e6cb9db86df3bd22984a522ce4c2d52c6ff9eb7511175cc1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef010068b30a2bf6ff806c735069b2909b183f2c13e1da'
  is: 0x
  says: an account given this delegation accepts a request with the signature of its own key
  for:
  - justification
  - what
- id: other
  call: '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4'
  data: '0xec7005c500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004106ae9c0e1e90649a265340e63176c585b50096346a967a7a4566f64682e5103116a83d412a749d1ab6fcaf5b5d6ff5d1a1e720bdeaec816a786381050f763ee61b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x61f815d58bbef32e1652c50edbbb5cc78f6d94a4':
      code: '0xef010068b30a2bf6ff806c735069b2909b183f2c13e1da'
  reverts_with: '0x8baa579f'
  says: the same request with a different signature reverts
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
- who: r-0x68b30a2b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter was agree, with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBatch requires _isValidSig (MASW.sol:283); with no recoveryModule it needs digest.recover(sig)==address(this) (line 372); own/other differential and nomod calls back the card."
  claims: "4f83870fd7a1cc2f9a42ba579945c9b40f81facf99c98c469880eab372a929d0"
related: []
---

## What happens

The batch entry checks the signature against the account itself when no recovery module is set. On an account given this delegation, the signature of its own key passes and a different signature reverts.

## Evidence

- [Signature check](https://etherscan.io/address/0x68b30a2bf6ff806c735069b2909b183f2c13e1da#code) recovers the signer and compares it with the account itself.

## Reviewer notes

### Mechanism

Check entry shows the batch entry requires _isValidSig. Check self shows that with no recovery module the signature must recover to the account itself; check nomod shows an account given this delegation has none set. Checks own and other differ only in the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Check module: with a recovery module set, that module is asked instead of the recovery against the account; the card covers only accounts with none set.

### Questions

- Who holds the delegating accounts and what they hold is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
