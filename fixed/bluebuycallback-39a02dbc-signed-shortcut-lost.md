---
id: bluebuycallback-39a02dbc-signed-shortcut-lost
format: 2
title: Morpho buy callback's signed authorizations stop if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: A loss of the signed way only, and only if the owner moves its account to real code; the direct call stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  name: "BlueBuyCallback"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Once the owner's account takes real code, authorize with setAuthorization instead of a signature.
evidence_level: source
checks:
- id: recover
  source: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  file: "lib/midnight/src/periphery/blue-buy-callback/BlueBuyCallback.sol"
  line: 59
  has: "require(signer != address(0) && signer == authorization.authorizer && signer == OWNER, InvalidSignature());"
  says: setAuthorizationWithSig recovers the signer with ecrecover and requires the owner
  for: [what, evidence-1, notes]
- id: direct
  source: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  file: "lib/midnight/src/periphery/blue-buy-callback/BlueBuyCallback.sol"
  lines: [43, 44]
  has: "require(msg.sender == OWNER, NotOwner());"
  says: setAuthorization does the same for the owner by a direct call
  for: [what, evidence-2, action, notes]
- id: direct-owner
  call: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  data: "0xeecea000000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9950f6baca452b5cffc16ffaccfb529bb00afc80"
  is: "0x"
  says: the owner's direct call is accepted
  for: [evidence-2, justification]
- id: direct-other
  call: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  data: "0xeecea000000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: anyone else is refused (NotOwner)
  for: [evidence-2]
- id: owner
  call: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  fn: "OWNER()(address)"
  is: "0x9950f6baca452b5cffc16ffaccfb529bb00afc80"
  says: the owner is 0x9950...fc80
  for: [evidence-2, notes]
- id: owner-code
  code: "0x9950f6baca452b5cffc16ffaccfb529bb00afc80"
  is: "empty"
  says: the owner is a plain key
  for: [justification]
- id: no-1271
  bytecode: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: owner-immutable
  source: "0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0"
  file: lib/midnight/src/periphery/blue-buy-callback/BlueBuyCallback.sol
  line: 30
  has: "address public immutable OWNER;"
  says: the owner is an immutable
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setAuthorizationWithSig requires ecrecover == immutable OWNER (line 59); setAuthorization takes OWNER's direct call (43-44), accepted on chain, refused to others."
  claims: "751781d30ef48719b85003bf99cc3cca2410493ff9a8c6ed781962ed7cd5cac2"
related: []
---

## What happens

This Morpho buy callback lets its owner authorize other accounts on Morpho Blue by an ECDSA signature, or by a direct
setAuthorization call. If the owner's account takes real code, only the signed way stops.

## Evidence

- [setAuthorizationWithSig](https://etherscan.io/address/0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0#code) recovers the signer with ecrecover and requires
  the owner.
- [setAuthorization](https://etherscan.io/address/0x39a02dbc3a90c3e0347bfd5f32e38e5846f2e4e0#code) does the same on a direct call from the owner, a plain key.

## Reviewer notes

### Mechanism

setAuthorizationWithSig (lines 50-65) recovers an EIP-712 authorization with ecrecover and requires the recovered
address to be both the authorizer and the immutable OWNER (line 59); setAuthorization (lines 43-48) does the same for a
direct call from OWNER. Under EIP-8151 an owner whose account has real code is not recovered, so only the signed way
stops.

### Checks

- Header facts at block 26,590,000; row 234 of the post-snapshot rows (#465, task #534), family `0xe7bd3aec`.
- The owner is a plain key with nonce 33; the callback's signature nonce is 0 (no signed authorization used yet).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).
