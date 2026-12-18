---
id: contract-f92e2403-7702-own-key-only
format: 2
title: Signature query accepts the account's own key
status: candidate
severity: INFORMATIONAL
justification: A signature that recovers to another key is refused for an account given this logic as a delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf92e2403d66201b54d1375fa7264974b18b579a2'
  code: bytecode
  code_url: https://etherscan.io/address/0xf92e2403d66201b54d1375fa7264974b18b579a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: code
  code: '0xf92e2403d66201b54d1375fa7264974b18b579a2'
  is: contract
  bytes: 2695
  says: the address holds 2,695 bytes of contract code
  for:
  - notes
- id: sel
  selector: '0xf92e2403d66201b54d1375fa7264974b18b579a2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  says: the code has the selector of isValidSignature(bytes32,bytes)
  for:
  - what
- id: own
  call: '0x760a9d8399b812d35091128cba19a6924d59cf28'
  data: '0x1626ba7e11111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004168b953e3dd34ebcfee43712e279b9fd539aa9199726219a6897f0725f6be11340b36e0562a66dedd0852a1ac84eb490ab505f2a06ca84364d04e16c345c6d9c21b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x760a9d8399b812d35091128cba19a6924d59cf28':
      code: '0xef0100f92e2403d66201b54d1375fa7264974b18b579a2'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: a throwaway account given this code as a delegation, asked with its own key's signature, answers 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x760a9d8399b812d35091128cba19a6924d59cf28'
  data: '0x1626ba7e11111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004131b7b9c57d1cc4a836757093c6b915a6a181501988aca32bae97c24096481bac39804439158a19f4d3bd4f3c65642cedfaa1e72f3bcb23c3cfbcac65b1b98eac1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x760a9d8399b812d35091128cba19a6924d59cf28':
      code: '0xef0100f92e2403d66201b54d1375fa7264974b18b579a2'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same call with the same hash signed by another key answers 0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf92e2403d66201b54d1375fa7264974b18b579a2'
  is: 0
  says: the ETH balance of this address reads 0
  for:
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
- who: r-0xf92e2403, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: empty; a notice should say what to do first, but empty is allowed'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: A signature that recovers to another key is refused for an account given
    this logic as a delegation. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: action: empty; a notice should say what to do first, but empty is allowed.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: code/selector checks read the contract and the 0x1626ba7e selector; own/other are a one-variable differential (same hash, same delegation override, only the signature differs) giving 0x1626ba7e vs 0xffffffff; bal reads 0. Candidate states what it reads and leaves delegations and the other functions as open questions."
  claims: "579a6677a2c741f596e074e46a825e09e72fe413200aedff41dde1ec2a8843f1"
related: []
---

## What happens

For an account given this code as an EIP-7702 delegation, isValidSignature(bytes32,bytes) returns the success value for a signature by the account's own key and not for another key's. The ETH balance of this address reads 0.

## Evidence

- [Contract code](https://etherscan.io/address/0xf92e2403d66201b54d1375fa7264974b18b579a2#code): a test account given this code as a delegation gets the success value for its own key's signature, not another key's.

## Reviewer notes

### Mechanism

code shows a contract with isValidSignature selector present; own and other are two identical calls on a throwaway account given this code as an EIP-7702 delegation, differing only in the signing key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no source is published for this code, so nothing about its other functions is claimed.

### Questions

- Which accounts, if any, hold this logic as a delegation or as real code is not read here.
- The other functions of the unverified code (one is callable only by the address FACTORY() returns) are not judged.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
