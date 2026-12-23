---
id: mugs-3bf254b6-rotate-signer-before-migrating
format: 2
title: 'MUGS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Pre-mint is shut: all 10,000 tokens exist. A holder burn of the last ID reopens it; then a coded signer breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  name: MUGS
  code: verified
  code_url: https://etherscan.io/address/0x3bf254b6e2c616a72e1540cdfd17533ac9f57891#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3d27d4be6441ced29a0cbdb2c9f3be4be931dfa7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 227
impact: liveness
action: Replace the signer with setWhiteListSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  file: MUGS.sol
  line: 1506
  has: require(recover(hash,signature) == WHITELIST_SIGNER, "Invalid Signature");
  says: preMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  file: MUGS.sol
  line: 1469
  has: function setWhiteListSigner(address signer) public onlyOwner {
  says: only the owner can change the signer with setWhiteListSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  fn: WHITELIST_SIGNER()(address)
  is: '0x102999b48ea769360ead78fc4d81bbc9d148519f'
  says: The signer it keeps in storage is 0x102999b48ea769360ead78fc4d81bbc9d148519f at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0x102999b48ea769360ead78fc4d81bbc9d148519f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: supply-condition
  source: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  file: MUGS.sol
  lines:
  - 1492
  - 1493
  has: uint256 mintable = MAX_TOKENS.sub(totalSupply()); require(mintable != 0, "Sold out");
  says: preMint reverts when no place is left
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-constant
  source: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  file: MUGS.sol
  line: 1454
  has: uint256 public constant MAX_TOKENS = 10000;
  says: the cap is the constant 10,000
  for:
  - what
  - notes
- id: supply-now
  call: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  fn: totalSupply()(uint256)
  is: 10000
  says: 10,000 tokens exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: holder-burn
  source: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  file: MUGS.sol
  lines:
  - 996
  - 999
  has: 'function burn(uint256 tokenId) public virtual { //solhint-disable-next-line max-line-length require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721Burnable: caller is not owner nor approved"); _burn(tokenId);'
  says: a holder can burn its token
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: mint-id
  source: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  file: MUGS.sol
  lines:
  - 1512
  - 1514
  has: uint supply = totalSupply(); for(uint i = 0; i < numberOfTokens; i++) { _safeMint(_msgSender(), supply+i);
  says: preMint mints the ID equal to the supply
  for:
  - evidence-2
  - notes
- id: last-id-holder
  call: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  fn: ownerOf(uint256)(address)
  args:
  - 9999
  is: '0x223772fbad6fcd3bbb503ff36b1e262c6a373bce'
  says: ID 9999 exists and has a holder
  for:
  - evidence-3
  - notes
- id: holder-code
  code: '0x223772fbad6fcd3bbb503ff36b1e262c6a373bce'
  is: empty
  says: the holder of ID 9999 is an account without code
  for:
  - evidence-3
  - notes
- id: holder-live
  nonce: '0x223772fbad6fcd3bbb503ff36b1e262c6a373bce'
  min: 1
  says: the holder has sent transactions, so it can burn
  for:
  - what
  - notes
- id: owner
  call: '0x3bf254b6e2c616a72e1540cdfd17533ac9f57891'
  fn: owner()(address)
  is: '0x3d27d4be6441ced29a0cbdb2c9f3be4be931dfa7'
  says: the owner, who can replace the signer, at the block
  for:
  - action
  - notes
- id: owner-code
  code: '0x3d27d4be6441ced29a0cbdb2c9f3be4be931dfa7'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x3d27d4be6441ced29a0cbdb2c9f3be4be931dfa7'
  min: 1
  says: the owner has sent transactions, so it can replace the signer
  for:
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: preMint recovers against stored WHITELIST_SIGNER (MUGS.sol:1506), rotatable by owner via setWhiteListSigner; sold out at block yet holder burn reopens it \u2014 PQ-17 migration notice holds"
  claims: "6c91b05888caaf3edd156ebc21618bed4b6299013200eef84293e7c9580289de"
related: []
---

## What happens

MUGS checks the stored signer's ECDSA signature for pre-mints, but preMint is shut at the block: all 10,000 tokens exist. Holders can burn, and a burn of the last token ID would free a place; then a signer with real code breaks pre-mints. EIP-7702 delegations still work.

## Evidence

- [preMint](https://etherscan.io/address/0x3bf254b6e2c616a72e1540cdfd17533ac9f57891#code) reverts once the supply reaches 10,000, then recovers the signature with ECDSA against the stored signer.
- [burn](https://etherscan.io/address/0x3bf254b6e2c616a72e1540cdfd17533ac9f57891#code) lets a holder destroy a token; preMint mints the ID equal to the supply, so burning the last ID frees it.
- Supply is 10,000 at the block; ID 9999 is held by [0x2237…3bce](https://etherscan.io/address/0x223772fbad6fcd3bbb503ff36b1e262c6a373bce), an account without code.

## Reviewer notes

### Mechanism

preMint (MUGS.sol, line 1491) recovers a signer on line 1506 and tests it on line 1506 against the signer it keeps in storage (WHITELIST_SIGNER() returns 0x102999b48ea769360ead78fc4d81bbc9d148519f). Neither isValidSignature selector is in the code, so that account is never asked. setWhiteListSigner (MUGS.sol, line 1469) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preMint reverts "Sold out" when MAX_TOKENS - totalSupply() is 0 (lines 1492-1493); MAX_TOKENS is the constant 10,000 (line 1454) and totalSupply() is 10,000 at the block. The collection has a public holder burn (lines 996-999), and preMint mints ID totalSupply() (lines 1512-1514), so a burn of ID 9999 by its holder, an account without code that has sent transactions, frees one place; no owner setter can. The owner, an account without code that has sent transactions, can replace the signer with setWhiteListSigner. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the full supply and that only a holder burn reopens a place; migration notice and rating stand.
