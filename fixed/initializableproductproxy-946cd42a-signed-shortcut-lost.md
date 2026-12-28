---
id: initializableproductproxy-946cd42a-signed-shortcut-lost
format: 2
title: Put token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  name: InitializableProductProxy
  code: verified
  code_url: https://etherscan.io/address/0x132095729ce5c27d4b8bc9a2a53ecadfabeba073#code
  proxy_of: '0x132095729ce5c27d4b8bc9a2a53ecadfabeba073'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: dispatch
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  line: 433
  has: return IProxyFactory(factory_).productImplementations(_name());
  says: the proxy runs the logic its factory names for its product name
  for:
  - evidence-3
  - proxy_of
- id: factory-slot
  storage: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  slot: '0x7a45a402e4cb6e08ebc196f20f66d5d30e67285a2a8aa80503fa409e727a4af1'
  is: '0x00000000000000000000000060d0769c4940ca58648c0aa34ecdf390a10f272e'
  says: the proxy's factory is 0x60d0769c4940ca58648c0aa34ecdf390a10f272e
  for:
  - evidence-3
  - proxy_of
  - what
- id: name-slot
  storage: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  slot: '0x4cd9b827ca535ceb0880425d70eff88561ecdf04dc32fcf7ff3b15c587f8a870'
  is: '0x5075740000000000000000000000000000000000000000000000000000000000'
  says: the proxy's product name is 'Put'
  for:
  - evidence-3
  - proxy_of
  - what
- id: impl
  call: '0x60d0769c4940ca58648c0aa34ecdf390a10f272e'
  fn: productImplementations(bytes32)(address)
  args:
  - '0x5075740000000000000000000000000000000000000000000000000000000000'
  is: '0x132095729ce5c27d4b8bc9a2a53ecadfabeba073'
  says: the factory names this logic for 'Put', so the proxy runs it
  for:
  - evidence-3
  - proxy_of
  - what
- id: domain
  call: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xe31e95528700efbad7a03257e81e1408251b98b70ba97b70d0fdbfd07e984859'
  says: the token was initialised at this address and permit's domain is in place
  for:
  - evidence-3
  - what
- id: permit-body
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  line: 1262
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external {
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  line: 1263
  has: require(deadline >= block.timestamp, 'permit EXPIRED');
  says: 'guard: the only time check is the signer''s own deadline argument'
  for:
  - what
- id: recover
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  line: 1271
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  line: 1272
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, 'permit INVALID_SIGNATURE');
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-guard
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  lines:
  - 1217
  - 1223
  has: 'require(spender != address(0), "ERC20: approve to the zero address");'
  says: 'guard: _approve checks only that owner and spender are not zero; no pause or flag'
  for:
  - what
- id: approve-body
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  lines:
  - 1079
  - 1080
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-whole
  source: '0x946cd42a99635e5f3ad891a2636ee3ce4b878a26'
  file: InitializableProductProxy.sol
  lines:
  - 1262
  - 1274
  has: _approve(owner, spender, value);
  says: 'permit''s whole body: deadline, digest, ecrecover, equality with the holder, then the allowance; no other
    branch asks the holder''s account'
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
  pattern: PQ-19
reviews:
- who: r-946cd42a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Put option proxy, set up (domain set), running the Put logic its factory names: permit ECDSA-only,
    approve the direct twin, live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == holder, approve direct; factory and name slots, factory's Put logic and domain separator read"
  claims: "d1db2fbb9b5deadb762dd8ed83981c3ba5d8757f050453c5ede5341f85384af6"
related: []
---

## What happens

This Put option token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. The permit path is live: the token is set up and nothing pauses it. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x946cd42a99635e5f3ad891a2636ee3ce4b878a26#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x946cd42a99635e5f3ad891a2636ee3ce4b878a26#code) sets the caller's own allowance without a signature.
- [The proxy](https://etherscan.io/address/0x946cd42a99635e5f3ad891a2636ee3ce4b878a26#code) runs the Put logic its factory names for 'Put', and the token's permit domain is set.

## Reviewer notes

### Mechanism

The proxy stores its factory and the name 'Put' in two fixed slots and delegates every call to the factory's productImplementations('Put') (line 433). permit (lines 1262-1274) checks the deadline, builds an EIP-712 digest with DOMAIN_SEPARATOR and the holder's nonce, recovers the signer with the ecrecover precompile (line 1271), requires a non-zero result equal to the holder (line 1272) and sets the allowance (line 1273). approve (lines 1079-1082) sets the caller's own allowance. No pause, flag, window or cap sits on this path; DOMAIN_SEPARATOR is set at initialisation. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 1262-1274) has no branch that calls the holder's account, and the source has no isValidSignature.
- Ruled out: a stored signer that a function replaces: the recovered address is compared with the holder argument only (line 1272).
- Ruled out: another signed function: permit is the only ecrecover in the source.
- Ruled out: an implementation never used alone: this address is a proxy the factory created, read through its own slots.

### History
- 2026-12-28: filed in fixed/, not triage/: PQ-19 is fixed by vouch, since the permit is the holder's own and nobody else loses (skylenet's reading on #6184; the census).

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
