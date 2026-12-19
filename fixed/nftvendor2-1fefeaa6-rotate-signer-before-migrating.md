---
id: nftvendor2-1fefeaa6-rotate-signer-before-migrating
format: 2
title: 'NFTVendor2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: With the whitelist enabled, moving the signer to real code breaks purchases; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  name: NFTVendor2
  code: verified
  code_url: https://etherscan.io/address/0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3#code
  copies: 1
  upgradeable: 'no'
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
  source: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  file: NFTVendor2.sol
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: _buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  file: NFTVendor2.sol
  line: 80
  has: require(signer == auth, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  file: NFTVendor2.sol
  line: 132
  has: function setAuthWallet
  says: setAuthWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  fn: auth()(address)
  is: '0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a'
  says: The signer it keeps in storage is 0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: whitelist-condition
  source: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  file: NFTVendor2.sol
  line: 76
  has: if (whitelistEnabled) {
  says: _buy checks the signature only when the whitelist is enabled
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: whitelist-disabled
  call: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  fn: whitelistEnabled()(bool)
  is: false
  says: The whitelist signature check is disabled at the block
  for:
  - what
  - evidence-3
  - notes
- id: whitelist-setter
  source: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  file: NFTVendor2.sol
  lines: [154, 156]
  has: function setWhitelistStatus(bool status) public onlyOwner
  says: The owner can enable or disable the whitelist signature check
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3'
  fn: owner()(address)
  is: '0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a'
  says: The owner is the same empty-code account as the signer and can reopen the check
  for:
  - what
  - action
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: NFTVendor2.sol:79-80 recovers with ecrecover and requires signer == auth; auth() is 0xd3ce\u2026064a with no code; there is no 1271 selector; setAuthWallet (line 132, owner only) rotates the signer."
  claims: "f859330e69a5b9eacaeaa8a889e16220e7eb354955d802a09283572446e24b4d"
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFTVendor2.sol:76\u201381 makes recovery conditional; pinned whitelistEnabled=false and owner=empty-code auth; :132 and :154 let that owner replace auth or re-enable the dormant gate."
  claims: "1f79054853fcab57389c47a95059f86eb8dab8c45e3d35424cc6c093557228c5"
related: []
---

## What happens

NFTVendor2's whitelist is off. The owner can enable it; then purchases require its stored signer's ECDSA signature. If that signer takes real code, whitelist purchases fail; EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [_buy](https://etherscan.io/address/0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3#code) checks the signature only when the whitelist is enabled, using ECDSA recovery against the stored signer.
- The owner can [replace the signer or toggle the whitelist](https://etherscan.io/address/0x1fefeaa68fd38748d6f919f7b72b8bfd85b03df3#code).
- The whitelist is off. The stored signer is [0xd3ce…064a](https://etherscan.io/address/0xd3ce2117a90a93832d2d3d5d1a7719ee6e12064a), an account without code.

## Reviewer notes

### Mechanism

_buy (NFTVendor2.sol:73) enters the signature branch only if whitelistEnabled (line 76). It recovers on line 79 and compares against auth on line 80. Neither isValidSignature selector is present and the source has no account-validation branch. Under EIP-8151, real code at auth makes recovery fail; delegation still recovers. The owner can replace auth with setAuthWallet (line 132) or disable the check with setWhitelistStatus (line 154).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistEnabled() is false. The owner is the same empty-code account as auth and can enable it again with setWhitelistStatus; the path is not permanently closed. The owner can also restart sales and adjust inventory with beginSale and the inventory setters.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the disabled whitelist condition and the owner's way to re-enable it; migration notice and rating stand.
