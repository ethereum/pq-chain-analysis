---
id: kalprelayer-f3772b02-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code cannot use the relayer
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; the relayer sends the call and cannot make
  it vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3772b0245e42e45c316aef1f9aff3182df4fb27'
  name: KalpRelayer
  code: verified
  code_url: https://etherscan.io/address/0xf3772b0245e42e45c316aef1f9aff3182df4fb27#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8806f6b82e3ebc59133365cf2f97a1e0da9c66a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell users to finish relayed actions before moving their accounts to real code, or accept ERC-1271 in executeRelay.
evidence_level: source
checks:
- id: relay-gate
  source: '0xf3772b0245e42e45c316aef1f9aff3182df4fb27'
  file: relyer_contract.sol
  line: 47
  has: require(authorizedRelayers[_msgSender()], "Unauthorized relayer");
  says: only an authorized relayer may call executeRelay
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf3772b0245e42e45c316aef1f9aff3182df4fb27'
  file: relyer_contract.sol
  lines:
  - 61
  - 63
  has: require(signer == user, "Invalid signature");
  says: executeRelay recovers the signer and requires it to equal the user named in the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xf3772b0245e42e45c316aef1f9aff3182df4fb27'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas cap
  for:
  - action
  - evidence-1
  - justification
  - what
- id: target-call
  source: '0xf3772b0245e42e45c316aef1f9aff3182df4fb27'
  file: relyer_contract.sol
  line: 65
  has: (bool success, bytes memory result) = target.call(data);
  says: passing the signature lets the relayer call the target with the user data
  for:
  - what
- id: no-1271
  bytecode: '0xf3772b0245e42e45c316aef1f9aff3182df4fb27'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf3772b0245e42e45c316aef1f9aff3182df4fb27'
  has: 20c13b0b
  says: the runtime code holds no legacy isValidSignature selector
  absent: true
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3772b02, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KalpRelayer executeRelay (verified source): authorized relayer only; recovers the user ECDSA signature
    over a RelayRequest and requires signer == user; calls target with the user data. The relayer sends so the user
    cannot vouch. PQ-21 INFORMATIONAL, liveness, unfixed third-party. Author and refuter agreed; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "b06259f37ef9fcd1a5c5cef90a16e27ea6eef8ba566816ea957719ea0ac0974d"
related: []
---

## What happens

KalpRelayer's executeRelay recovers the user's ECDSA signature over a relay request, then calls the target. An authorized relayer sends the transaction, so a user whose account has real code cannot use the relayer: it cannot vouch there. An EIP-7702 delegation still works.

## Evidence

- [executeRelay](https://etherscan.io/address/0xf3772b0245e42e45c316aef1f9aff3182df4fb27#code) requires an authorized relayer and recovers the user's signature from the request.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

executeRelay (relyer_contract.sol 40-70) requires authorizedRelayers[_msgSender()], hashes the RelayRequest with EIP-712, recovers the signer with OZ ECDSA (ECDSA.sol 148 ecrecover) and requires signer == user, then calls target.call(data). The relayer sends the transaction; the user cannot run its code first to vouch. No ERC-1271 selector is in the runtime code. The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct path: the target in the census sample is relayer-only; not re-read here
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that calls the target
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): ECDSA.recover uses the ecrecover builtin with all gas

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
