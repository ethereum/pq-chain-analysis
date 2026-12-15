---
id: base721upgradeable-cf626aae-signed-shortcut-lost
format: 2
title: Permit stops for holders with real code; total supply reads 0
status: candidate
severity: INFORMATIONAL
justification: Total supply reads 0; permit would stop for an owner with real code; direct approve is another path.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf626aaeadde3f99e4bd4464e8697bfb13a1ecf1'
  name: Base721Upgradeable
  code: verified
  code_url: https://etherscan.io/address/0xc6dd7d0ced6435357a29faa32ac101333b675577#code
  proxy_of: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call is another path.
evidence_level: source
checks:
- id: cname
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: contracts/Base721Upgradeable.sol
  line: 24
  has: contract Base721Upgradeable is
  says: the implementation's contract declaration
  for:
  - name
- id: permit-fn
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: contracts/internal-upgradeable/ERC721WithPermitUpgradable.sol
  line: 54
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-body
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: contracts/internal-upgradeable/ERC721WithPermitUpgradable.sol
  lines:
  - 54
  - 63
  has: ECDSAUpgradeable.tryRecover(digest, signature_)
  says: the whole permit function recovers with tryRecover
  for:
  - action
  - justification
- id: recover
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: contracts/internal-upgradeable/ERC721WithPermitUpgradable.sol
  line: 59
  has: ECDSAUpgradeable.tryRecover(digest, signature_)
  says: permit recovers the signer with tryRecover
  for:
  - evidence-1
  - what
- id: owner-cmp
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: contracts/internal-upgradeable/ERC721WithPermitUpgradable.sol
  line: 60
  has: _isApprovedOrOwner(recoveredAddress, tokenId_)
  says: the recovered address is compared with the token's owner or approved account
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: contracts/internal-upgradeable/ERC721WithPermitUpgradable.sol
  line: 62
  has: _approve(spender_, tokenId_)
  says: permit calls _approve for the spender and token
  for:
  - what
- id: approve-fn
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  line: 125
  has: function approve(address to, uint256 tokenId)
  says: a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-guard
  source: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol'
  lines:
  - 129
  - 132
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: the direct approve needs the token owner or approved for all as caller
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc6dd7d0ced6435357a29faa32ac101333b675577'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation code
  for:
  - what
- id: supply
  call: '0xcf626aaeadde3f99e4bd4464e8697bfb13a1ecf1'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xcf626aae, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The row''s fault is the ERC-721 permit that a direct approve call also does (signed-shortcut-lost,
    PQ-19); two readers'' checks agreed; filed under that issue.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC721WithPermitUpgradable.sol:59-62) tryRecovers, checks _isApprovedOrOwner and calls _approve; no 1626ba7e in the code; approve (ERC721Upgradeable.sol:125-132) is the direct path; supply 0 read."
  claims: "37f2269d8dcae862fc2d95a84f59b608fcd0358dd6963b905c1cd09e3b3bce15"
related: []
---

## What happens

permit recovers the signer with tryRecover and approves when that address is the token's owner or approved. totalSupply() reads 0. The implementation code holds no ERC-1271 selector. A holder's direct approve call is another path.

## Evidence

- [permit](https://etherscan.io/address/0xc6dd7d0ced6435357a29faa32ac101333b675577#code) recovers the signer with tryRecover and compares it with the token's owner or approved account.
- [approve](https://etherscan.io/address/0xc6dd7d0ced6435357a29faa32ac101333b675577#code) requires the caller to be the token owner or approved for all.

## Reviewer notes

### Mechanism

permit-body shows the whole permit function; recover and owner-cmp show the ECDSA recovery and the compare with the owner or approved account; no-1271 reads the implementation code; approve-fn and approve-guard show the direct call; supply reads total supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 finds no ERC-1271 selector in the implementation code, and permit-body is the whole function.

### Questions

- Whether minting can start (sale types, price, whether a sale is open) was not read; the card makes no claim about it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
