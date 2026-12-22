---
id: nftvendor2-eae99fe4-rotate-signer-before-migrating
format: 2
title: 'NFTVendor2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist is off at the block. If the owner turns it on, a signer with real code breaks purchases.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  name: NFTVendor2
  code: verified
  code_url: https://etherscan.io/address/0xeae99fe420dd3db85687c79375bf87b194ffb50a#code
  copies: 1
  admin: '0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  file: NFTVendor2.sol
  line: 78
  has: address signer = ecrecover(hash, v, r, s);
  says: _buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  file: NFTVendor2.sol
  line: 79
  has: require(signer == auth, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  file: NFTVendor2.sol
  line: 130
  has: function setAuthWallet
  says: setAuthWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  fn: auth()(address)
  is: '0xd8fc0ddf2fa655936a6058ff8bbf71d6828e8057'
  says: The signer it keeps in storage is 0xd8fc0ddf2fa655936a6058ff8bbf71d6828e8057 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd8fc0ddf2fa655936a6058ff8bbf71d6828e8057'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  file: 'NFTVendor2.sol'
  line: 75
  has: 'if (whitelistEnabled) {'
  says: '_buy checks the signature only while the whitelist is on'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  fn: 'whitelistEnabled()(bool)'
  is: false
  says: 'the whitelist is off at the block, so no purchase needs a signature'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  file: 'NFTVendor2.sol'
  lines: [152, 153]
  has: 'function setWhitelistStatus(bool status) public onlyOwner { whitelistEnabled = status;'
  says: 'the owner can turn it on'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xeae99fe420dd3db85687c79375bf87b194ffb50a'
  fn: 'owner()(address)'
  is: '0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a'
  says: 'the owner can call the setter'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _buy (NFTVendor2.sol:78-79) checks ecrecover against stored auth with no 1271 path; owner-only setAuthWallet (line 130) replaces it; auth 0xd8fc\u20268057 has no code."
  claims: "0686da1c2b8a02e7d2744a7ab4fa357cc46f40687e8d77d2ea7a5f3d7e2d1cb5"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _buy checks the signature only if whitelistEnabled (line 75), which is false; setWhitelistStatus (line 152) is onlyOwner, owner codeless with nonce"
  claims: "b9d7780cd633e7692df137eae082719d2617aa96de9fab56c83106b4e507efcf"
related: []
---

## What happens

NFTVendor2 checks the stored signer's ECDSA signature in _buy only while its whitelist is on, and it is off at the block: purchases need no signature. If the owner turns it on, a signer with real code breaks purchases; EIP-7702 delegations still work.

## Evidence

- [_buy](https://etherscan.io/address/0xeae99fe420dd3db85687c79375bf87b194ffb50a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthWallet and setWhitelistStatus](https://etherscan.io/address/0xeae99fe420dd3db85687c79375bf87b194ffb50a#code) change the signer and turn on the signature check, which is off at the block.
- The signer at the block is [0xd8fc…8057](https://etherscan.io/address/0xd8fc0ddf2fa655936a6058ff8bbf71d6828e8057), an account without code.

## Reviewer notes

### Mechanism

_buy (NFTVendor2.sol, line 72) recovers a signer on line 78 and tests it on line 79 against the signer it keeps in storage (auth() returns 0xd8fc0ddf2fa655936a6058ff8bbf71d6828e8057). Neither isValidSignature selector is in the code, so that account is never asked. setAuthWallet (NFTVendor2.sol, line 130) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistEnabled() is false, so _buy skips the signature (line 75). The owner, an account without code that has sent transactions, can turn it on with setWhitelistStatus (line 152); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
