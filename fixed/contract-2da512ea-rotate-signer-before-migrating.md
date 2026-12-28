---
id: contract-2da512ea-rotate-signer-before-migrating
format: 2
title: Safe signature handler stops approving if its authorised key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the authorised key moves to real code; the 2-of-3 Safe can authorise another first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da512ea8cff88c046d1b402251ff37398752458'
  code: bytecode
  code_url: https://etherscan.io/address/0x2da512ea8cff88c046d1b402251ff37398752458#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have Safe 0x11f0d081 authorise a new key with setSigner before 0x95649074 moves to real code.
evidence_level: bytecode
checks:
- id: admin-owners
  call: '0x11f0d0818aa278cce4b1c42240772ee48f4260cd'
  fn: getOwners()(address[])
  is:
  - '0x5d1bb9fc307ed198c7bce78da22b998bd53e5d14'
  - '0x6f8d3549eaa993755a99536566a4849b78517969'
  - '0x6e64095a0170b8c1721694b49fb58c974a4c45f0'
  says: the setSigner caller is a Safe with 3 owners
  for:
  - action
  - what
- id: admin-thr
  call: '0x11f0d0818aa278cce4b1c42240772ee48f4260cd'
  fn: getThreshold()(uint256)
  is: 2
  says: that Safe's threshold is 2 of 3
  for:
  - action
  - justification
  - what
- id: authsig
  call: '0x2da512ea8cff88c046d1b402251ff37398752458'
  data: '0x5d2b6a4e00000000000000000000000095649074e8e7820d106ed359904996fde898410b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: authorizedSigners(0x95649074…) is true
  for:
  - action
  - what
- id: hmap
  bytecode: '0x2da512ea8cff88c046d1b402251ff37398752458'
  has: 5b5f5f610121838561025c90919063ffffffff16565b90505f5f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff161561018157631626ba7e60e01b
  says: the recovered address is looked up in mapping slot 0, returning the ERC-1271 magic value only when the flag
    is set
  for:
  - evidence-1
  - what
- id: hrec
  bytecode: '0x2da512ea8cff88c046d1b402251ff37398752458'
  has: 604051602081039080840390855afa
  says: the handler calls the ecrecover precompile with the standard Solidity inline-assembly pattern
  for:
  - evidence-1
  - what
- id: hsetter
  bytecode: '0x2da512ea8cff88c046d1b402251ff37398752458'
  has: 7f00000000000000000000000011f0d0818aa278cce4b1c42240772ee48f4260cd73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461031457
  says: setSigner checks the caller against the fixed constant 0x11f0d0818aa278cce4b1c42240772ee48f4260cd
  for:
  - action
  - justification
  - what
- id: p2-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: Permit2 may spend all the Safe's WETH
  for:
  - what
- id: safe-handler
  storage: '0xb7131fc8cdc43060a6210257f537dba5fcae6aed'
  slot: '0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5'
  is: '0x0000000000000000000000002da512ea8cff88c046d1b402251ff37398752458'
  says: the maker Safe's fallback handler slot holds this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Safe signature handler stops approving if its authorised key takes real code. This handler answers
    a market-maker Safe''s signature checks only when an ECDSA signature recovers to an authorised address, such
    as 0x95649074…. If that key''s account takes real code, the Safe''s signed Permit2 transfers fail until Safe
    0x11f0d081 authorises another key. Have Safe 0x11f0d081 authorise a new key with setSigner before 0x95649074
    moves to real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This handler answers a market-maker Safe's signature checks only when an ECDSA signature recovers to an authorised address, such as 0x95649074…. If that key's account takes real code, the Safe's signed Permit2 transfers fail until Safe 0x11f0d081 authorises another key.

## Evidence

- [The handler](https://etherscan.io/address/0x2da512ea8cff88c046d1b402251ff37398752458#code) recovers the signer with ecrecover and accepts it only if flagged in its authorised mapping.

## Reviewer notes

### Mechanism

Unverified handler set as fallback handler of maker Safe 0xb7131fc8. Its isValidSignature recovers the signer with ecrecover and returns the magic value only if the address is flagged in mapping slot 0. setSigner checks the caller against constant 0x11f0d081, a 2-of-3 Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: none in the handler.
- Ruled out: a dead setter: 0x11f0d081 is a live 2-of-3 Safe.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132 (the rotate-signer pass's "both callers refused" bucket): the mechanical pass's probed caller was the authorized signer (0x95649074), not the fixed admin Safe (0x11f0d081) the setter checks against (check hsetter); properly gated. Holds.
