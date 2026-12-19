---
id: atoken-b29130cb-signed-shortcut-lost
format: 2
title: Aave V2 a1INCH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb29130cbcc3f791f077eade0266168e808e5151e'
  name: AToken
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x130fbed7dba2b370f0f93b0caea2cfd9b811d66d#code
  proxy_of: '0x130fbed7dba2b370f0f93b0caea2cfd9b811d66d'
  copies: 1
value:
  usd: 3443
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell a1INCH holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0xb29130cbcc3f791f077eade0266168e808e5151e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000130fbed7dba2b370f0f93b0caea2cfd9b811d66d'
  says: the proxy runs the AToken code at 0x130fbed7
  for:
  - what
- id: name
  call: '0xb29130cbcc3f791f077eade0266168e808e5151e'
  fn: name()(string)
  is: Aave interest bearing 1INCH
  says: the token is Aave's a1INCH
  for:
  - project
  - what
- id: underlying
  call: '0xb29130cbcc3f791f077eade0266168e808e5151e'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0x111111111117dc0aa78b770fa6a738034120c302'
  says: its underlying asset is 1INCH
  for:
  - what
- id: permit
  source: '0x130fbed7dba2b370f0f93b0caea2cfd9b811d66d'
  file: src/AToken.sol
  lines:
  - 1881
  - 1905
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit accepts only a signature whose ECDSA-recovered signer is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x130fbed7dba2b370f0f93b0caea2cfd9b811d66d'
  file: src/AToken.sol
  lines:
  - 1461
  - 1464
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b29130cb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aave V2 a1INCH aToken proxy of implementation 0x130fbed7 (verified; the lending pool names it
    as the 1INCH reserve''s aToken): permit checks only ecrecover against the owner (AToken.sol line 1902), no ERC-1271;
    approve works directly (lines 1461-1464). A holder with real code loses only the shortcut. INFORMATIONAL PQ-19
    (row added at LOW), as the author found and the refuter agrees.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks show that permit accepts only an ecrecover signer equal to the owner, with no ERC-1271 path, and that approve sets the caller's own allowance directly. This is a standard PQ-19 migration notice at INFORMATIONAL with liveness impact, and every claim is backed by a passing check."
  claims: "e6884b35801fcfed2f0524ad821108247449b6315d2e3816c0c182ff6e461322"
related: []
---

## What happens

Aave V2's a1INCH token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x130fbed7dba2b370f0f93b0caea2cfd9b811d66d#code) requires the owner to equal the ECDSA-recovered signer, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x130fbed7dba2b370f0f93b0caea2cfd9b811d66d#code) sets the caller's own allowance directly.

## Reviewer notes

### Mechanism

The proxy at 0xb29130cb runs AToken at 0x130fbed7 (EIP-1967 slot). permit (lines 1881-1905) builds the EIP-712 digest with the owner's nonce and requires owner == ecrecover(digest, v, r, s), then sets the allowance. approve (lines 1461-1464) sets the allowance of _msgSender() directly, so a holder whose account takes real code keeps the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 1881-1905)
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
