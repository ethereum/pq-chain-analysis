---
id: trustedmulticallforwarder-e2c5658c-signed-shortcut-lost
format: 2
title: Forwarder stops relaying signed requests for accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: Only a user who moves its account to real code loses the signed relay; calling directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  name: TrustedMulticallForwarder
  code: verified
  code_url: https://etherscan.io/address/0xe2c5658cc5c448b48141168f3e475df8f65a1e3e#code
  copies: 2
  family: 7318fc5e66be86bdbe02968ff86eed9f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell users to call targets directly or through aggregate3 before moving their accounts to real code.
evidence_level: source
checks:
- id: trusted
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  line: 205
  has: _isTrustedByTarget(request.to),
  says: a request is valid only for a target that says it trusts this forwarder
  for:
  - what
- id: recover
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  line: 234
  has: ).tryRecover(request.signature);
  says: the request's signer is recovered from the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  line: 207
  has: isValid && recovered == request.from,
  says: the request counts only if the recovered address is the request's from
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile with all gas
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: direct
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: src/TrustedMulticallForwarder.sol
  lines:
  - 150
  - 152
  has: abi.encodePacked(calli.callData, msg.sender)
  says: aggregate3 calls each target with the caller's own address appended, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fallback
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Context.sol
  lines:
  - 51
  - 59
  has: return super._msgSender();
  says: a target that trusts the forwarder takes msg.sender when called directly
  for:
  - action
  - justification
  - what
- id: used
  tx: '0xc2fd634ee6b1cf3f708a7e2952c64ed1dac184738945a175683224d8df84f122'
  to: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  ok: true
  says: an account called aggregate3Value directly and the call succeeded
  for:
  - evidence-3
  - what
- id: noproxy
  storage: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2c5658c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TrustedMulticallForwarder: it relays a signed request only when ECDSA recovers the request''s
    from address, with no ERC-1271 path; aggregate3 and direct calls carry the caller without a signature. A migration
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed. Candidate: which contracts
    trust this forwarder is open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "df5bb50056f1836c10cf32719f4e22284637e690dd9a7b467c7e3af00c90d620"
related: []
---

## What happens

This forwarder relays a request to a target that trusts it when the request's sender signed it with ECDSA. A sender whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. It still acts by calling the target directly or through the forwarder's multicall.

## Evidence

- [_validate](https://etherscan.io/address/0xe2c5658cc5c448b48141168f3e475df8f65a1e3e#code) accepts a request only if the ECDSA-recovered address equals its from field.
- [aggregate3](https://etherscan.io/address/0xe2c5658cc5c448b48141168f3e475df8f65a1e3e#code) passes the caller's own address to each target, with no signature.
- A [direct multicall](https://etherscan.io/tx/0xc2fd634ee6b1cf3f708a7e2952c64ed1dac184738945a175683224d8df84f122) through this forwarder succeeded.

## Reviewer notes

### Mechanism

execute and executeBatch (ERC2771Forwarder.sol and the contract's own executeBatch, lines 211-275) call _validate (lines 199-210): the target must answer isTrustedForwarder(this), the deadline must not have passed, and _recoverForwardRequestSigner (lines 218-237) recovers the EIP-712 request hash with ECDSA.tryRecover, which calls ecrecover (ECDSA.sol line 142) with all available gas. The request runs only if the recovered address equals request.from; the target then sees request.from appended to the calldata. There is no ERC-1271 branch, so under EIP-8151 a from-account with real code recovers nothing and its requests are refused or skipped. aggregate, tryAggregate and aggregate3/aggregate3Value (lines 53-204) append msg.sender instead, so the same account can act through the forwarder by calling it itself; a target built on ERC2771Context also falls back to msg.sender for direct calls (lines 51-59). The contract is not a proxy and has no owner or setter.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for senders with code: _validate and _recoverForwardRequestSigner have none, and the runtime code does not contain the isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: ECDSA.tryRecover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 142); the dossier lists no replays, so no transaction failing under EIP-8151 alone is known.
- Ruled out: rechecked later: a request is checked once, when it is executed; a signer that has not been relayed yet can still act directly, so nothing another party relies on is voided.
- Ruled out: proxy or upgrade: the EIP-1967 implementation slot is empty.
- Ruled out: the latest call (block 25,940,143) was a direct aggregate3Value to 0x8e5c7efc9636a6a0408a46bb7f617094b81e5dba, which does not implement isTrustedForwarder, so it did not use the signed path; one more address runs the same code and is not covered here.

### Questions

- Which mainnet contracts answer isTrustedForwarder(0xe2c5658c…) with true, and has the signed path (ExecutedForwardRequest events) been used here? That needs a log read the author cannot run; the card does not claim that the signed path is in use today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
