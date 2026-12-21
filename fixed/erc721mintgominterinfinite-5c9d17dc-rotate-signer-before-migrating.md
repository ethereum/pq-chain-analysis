---
id: erc721mintgominterinfinite-5c9d17dc-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed mint is closed: past the OG deadline it mints on an unset contract. The owner reopens it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  name: ERC721MintGoMinterInfinite
  code: verified
  code_url: https://etherscan.io/address/0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf368a9f36752b9b2c4d34a08ebcc19dba42dc85'
value:
  usd: 16
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol
  line: 111
  has: address signer = ecrecover(hash, v, r, s);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol
  line: 112
  has: require(signer == authorizedSigningAddress, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  file: mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol
  line: 59
  has: function setAuthorizedSigningAddress
  says: setAuthorizedSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  fn: authorizedSigningAddress()(address)
  is: '0x900b3fd2275126f0cc0721e7df6be61768533d0a'
  says: The signer it keeps in storage is 0x900b3fd2275126f0cc0721e7df6be61768533d0a at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x900b3fd2275126f0cc0721e7df6be61768533d0a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  file: 'mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol'
  line: 118
  has: '|| block.timestamp > ogCollectionDeadline) {'
  says: 'After the OG deadline mint takes the infinite branch'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-2
  source: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  file: 'mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol'
  line: 119
  has: 'IERC721MintGo(infiniteMGContract).mint(msg.sender, tokenHash);'
  says: 'That branch calls mint on infiniteMGContract'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-3
  call: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  fn: 'ogCollectionDeadline()(uint256)'
  is: 1695857847
  says: 'OG deadline 1695857847 (2023-09-27 UTC), before the block'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-4
  call: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  fn: 'infiniteMGContract()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'The infinite contract is unset at the block'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-5
  code: '0x0000000000000000000000000000000000000000'
  is: 'empty'
  says: 'The zero address has no code, so the call to it reverts'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-6
  source: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  file: 'mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol'
  line: 47
  has: 'function setInfiniteMGContract(address _infiniteMGContract) external onlyOwner {'
  says: 'The owner sets the infinite contract'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-7
  source: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  file: 'mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol'
  line: 51
  has: 'function setOgCollectionDeadline(uint256 _ogCollectionDeadline) external onlyOwner {'
  says: 'The owner moves the OG deadline'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-8
  call: '0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0'
  fn: 'owner()(address)'
  is: '0xaf368a9f36752b9b2c4d34a08ebcc19dba42dc85'
  says: 'The owner at the block'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-9
  code: '0xaf368a9f36752b9b2c4d34a08ebcc19dba42dc85'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - notes
  - what
  - justification
  - evidence-1
- id: guard-10
  nonce: '0xaf368a9f36752b9b2c4d34a08ebcc19dba42dc85'
  is: 13
  says: 'The owner has sent 13 transactions'
  for:
  - notes
  - what
  - justification
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut past the OG deadline (infiniteMGContract zero); the live owner (EOA, nonce 13) can reopen it via setInfiniteMGContract/setOgCollectionDeadline and rotate via setAuthorizedSigningAddress"
  claims: "00d5219a92fad389bbbb691a03694acf902c01641fc15fff2ef246b71ae84807"
related: []
---

## What happens

mint checks an ECDSA signature, then mints on the infinite contract once the OG deadline has passed. That contract is unset, so mint reverts; the owner reopens it with setInfiniteMGContract or setOgCollectionDeadline. A signer with real code then fails; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0#code) mints on the infinite contract once the OG deadline has passed; that contract is unset, so mint reverts until the owner sets it or moves the deadline.
- [setAuthorizedSigningAddress](https://etherscan.io/address/0x5c9d17dc0a38c1b67554193f43ca6a6c30342ed0#code) changes the signer; only the owner can call it.
- The signer at the block is [0x900b…3d0a](https://etherscan.io/address/0x900b3fd2275126f0cc0721e7df6be61768533d0a), an account without code.

## Reviewer notes

### Mechanism

mint (mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol, line 91) recovers a signer on line 111 and tests it on line 112 against the signer it keeps in storage (authorizedSigningAddress() returns 0x900b3fd2275126f0cc0721e7df6be61768533d0a). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigningAddress (mainnet/0x521dd9162786CDB4DfE66E137958f194dC6770db/contracts/v3/ERC721MintGoMinterInfinite.sol, line 59) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: mint reverts at the block: ogCollectionDeadline (1695857847, 2023-09-27) has passed, so line 119 calls infiniteMGContract, which is the zero address with no code. The owner 0xaf36…dc85 (no code, nonce 13) reopens with setInfiniteMGContract (line 47) or setOgCollectionDeadline (line 51). The call path after reopening was not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the signed mint reverting on the unset infinite contract after the OG deadline and how it reopens; migration notice and rating stand.
