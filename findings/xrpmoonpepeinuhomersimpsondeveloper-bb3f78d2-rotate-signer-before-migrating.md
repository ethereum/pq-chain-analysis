---
id: xrpmoonpepeinuhomersimpsondeveloper-bb3f78d2-rotate-signer-before-migrating
format: 2
title: Mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The mint check compares an ecrecover result with a stored address that the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  name: XrpMoonPepeinuHomerSimpsonDeveloper
  code: verified
  code_url: https://etherscan.io/address/0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4#code
  copies: 2
  family: be07890759df2fc1f57708ffea80783b
  upgradeable: 'no'
  admin: '0xc0706d1e16c466cb11720ac4876e2a0120bf2963'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signing address with setAuthorizedSigningAddress before its account takes real code.
evidence_level: source
checks:
- id: cname
  source: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/XrpMoonPepeinuHomerSimpsonDeveloper.sol
  line: 9
  has: contract XrpMoonPepeinuHomerSimpsonDeveloper is ERC721, Ownable
  says: the contract declaration
  for:
  - name
- id: mintfn
  source: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/XrpMoonPepeinuHomerSimpsonDeveloper.sol
  line: 80
  has: function mint(uint256 timestamp, bytes memory signature) external
  says: the mint function
  for:
  - what
- id: recover
  source: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/XrpMoonPepeinuHomerSimpsonDeveloper.sol
  line: 99
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/XrpMoonPepeinuHomerSimpsonDeveloper.sol
  line: 100
  has: require(signer == authorizedSigningAddress
  says: the recovered address must equal authorizedSigningAddress
  for:
  - evidence-1
  - what
- id: expiry-line
  source: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/XrpMoonPepeinuHomerSimpsonDeveloper.sol
  line: 102
  has: timestamp + signatureExpireSeconds > block.timestamp
  says: the expiry requirement
  for:
  - notes
- id: expiry
  call: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  fn: signatureExpireSeconds()(uint256)
  is: '900'
  says: signatureExpireSeconds reads 900
  for:
  - notes
- id: setter
  source: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/XrpMoonPepeinuHomerSimpsonDeveloper.sol
  has: authorizedSigningAddress = signer;
  says: the owner-only setter assigns authorizedSigningAddress
  lines:
  - 40
  - 42
  for:
  - action
  - justification
  - what
- id: guard
  call: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  fn: setAuthorizedSigningAddress(address)
  args:
  - '0x1484d86c0ecc715059b6f462997c20d653bd0c46'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call is refused
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  fn: authorizedSigningAddress()(address)
  is: '0x1484d86c0ecc715059b6f462997c20d653bd0c46'
  says: the stored signing address
  for:
  - what
- id: code
  code: '0x1484d86c0ecc715059b6f462997c20d653bd0c46'
  is: empty
  says: the stored address holds no code
  for:
  - what
- id: nonce
  nonce: '0x1484d86c0ecc715059b6f462997c20d653bd0c46'
  is: 0
  says: its nonce is 0
  for:
  - what
- id: owner
  call: '0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4'
  fn: owner()(address)
  is: '0xc0706d1e16c466cb11720ac4876e2a0120bf2963'
  says: the owner
  for:
  - what
- id: owner-code
  code: '0xc0706d1e16c466cb11720ac4876e2a0120bf2963'
  is: empty
  says: the owner holds no code
  for:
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
- who: r-0xbb3f78d2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The mint check compares an ecrecover result with a stored address that the
    owner can replace.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (lines 99-100) recovers with ecrecover and requires signer == authorizedSigningAddress; setAuthorizedSigningAddress is onlyOwner (lines 40-42), non-owner revert read."
  claims: "7147bdf40405ff6d011990bafe29aac19553bb82965e644072d1e1b1abe0b819"
related: []
---

## What happens

The mint function recovers a signature with ecrecover and requires the result to equal the stored signing address. That address holds no code and its nonce is 0. The owner can replace it with setAuthorizedSigningAddress; a non-owner call is refused.

## Evidence

- [mint](https://etherscan.io/address/0xbb3f78d2a61ba0f11160ad853a6d69863404e5d4#code) compares the ecrecover result with authorizedSigningAddress.

## Reviewer notes

### Mechanism

mint (mint-fn) recovers with ecrecover (recover) and requires equality with authorizedSigningAddress (compare); the expiry requirement is on the next lines (expiry-line) with signatureExpireSeconds reading 900 (expiry). setAuthorizedSigningAddress (setter) is refused for a non-owner (guard); owner reads an account with no code (owner, owner-code).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: not claimed; only the compare in compare is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
