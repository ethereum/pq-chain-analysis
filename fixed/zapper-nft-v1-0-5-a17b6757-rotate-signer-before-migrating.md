---
id: zapper-nft-v1-0-5-a17b6757-rotate-signer-before-migrating
format: 2
title: 'Zapper_NFT_V1_0_5: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block: no NFT type exists. The owner can create one; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  name: Zapper_NFT_V1_0_5
  code: verified
  code_url: https://etherscan.io/address/0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf#code
  copies: 7
  family: 41ab5f89b308046619c667f224bb4870
  upgradeable: 'no'
  admin: '0xa0863436913b1b439ccaa6fbf89408116c1dde29'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  file: contracts/NFT/SignatureVerifier/SignatureVerifier.sol
  line: 42
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  file: contracts/NFT/Zapper_NFT_V1.sol
  line: 180
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  fn: _signer()(address)
  is: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
  says: The signer it keeps in storage is 0x31d65d5d908b0c3ec294bc4a0df6260129eb609c at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: exists-condition
  source: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  file: contracts/NFT/Zapper_NFT_V1.sol
  line: 105
  has: 'require(_exists(_id), "Err: Invalid ID");'
  says: mint reverts unless the NFT type exists, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: exists-def
  source: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  file: contracts/NFT/Zapper_NFT_V1.sol
  line: 149
  has: return (bytes(idToUri[_id]).length > 0);
  says: a type exists only once it has a URI
  for:
  - what
  - evidence-1
  - notes
- id: uri-set
  source: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  file: contracts/NFT/Zapper_NFT_V1.sol
  line: 86
  has: idToUri[_id] = _uri;
  says: create sets the URI of the new type
  for:
  - evidence-2
  - notes
- id: id-counter
  storage: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  slot: 5
  is: 0
  says: the id counter is 0 at the block, so no type has been created
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: uri-1
  call: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  fn: uri(uint256)(string)
  args:
  - 1
  is: ''
  says: the first id has no URI at the block
  for:
  - what
  - evidence-3
  - notes
- id: create-setter
  source: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  file: contracts/NFT/Zapper_NFT_V1.sol
  lines:
  - 74
  - 76
  has: function create(string calldata _cid, bytes calldata _data) external onlyOwner
  says: only the owner can create an NFT type
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf'
  fn: owner()(address)
  is: '0xa0863436913b1b439ccaa6fbf89408116c1dde29'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xa0863436913b1b439ccaa6fbf89408116c1dde29'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xa0863436913b1b439ccaa6fbf89408116c1dde29'
  min: 1
  says: the owner's account has sent transactions, so it can create a type
  for:
  - what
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
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (Zapper_NFT_V1.sol:105-107) needs _exists then ecrecover==_signer with no 1271; ID slot 5 is 0 and uri(1) empty; owner-only create (74) and updateSigner (180), owner EOA live"
  claims: "8bd70c3620a0be70cc56098905c9dd30447f74a6454b835e2f70179494788a9c"
related: []
---

## What happens

Zapper_NFT_V1_0_5 checks the stored signer's ECDSA signature in mint, which is shut at the block: mint needs an NFT type that exists, and none has been created. The owner can create one; then a signer with real code breaks mints. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf#code) requires an NFT type that exists, then checks the signature against the stored signer.
- [create and updateSigner](https://etherscan.io/address/0xa17b6757fb153c1a05a226e3ca8c65e4af83f5cf#code) create an NFT type and replace the signer; only the owner can call them.
- No NFT type has been created at the block; the owner is [0xa086…de29](https://etherscan.io/address/0xa0863436913b1b439ccaa6fbf89408116c1dde29), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/NFT/SignatureVerifier/SignatureVerifier.sol, line 34) recovers a signer on line 42 and tests it on line 42 against the signer it keeps in storage (_signer() returns 0x31d65d5d908b0c3ec294bc4a0df6260129eb609c). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/NFT/Zapper_NFT_V1.sol, line 180) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires _exists(_id) (line 105), which is true only for an id whose URI create has set (lines 86 and 149). At the block the id counter (storage slot 5) is 0 and uri(1) is empty: no type exists. The owner, an account without code that has sent transactions, can create one with create (line 74); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#520) states that no NFT type exists and the owner's way to create one; migration notice and rating stand.
