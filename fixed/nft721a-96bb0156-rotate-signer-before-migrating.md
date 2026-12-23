---
id: nft721a-96bb0156-rotate-signer-before-migrating
format: 2
title: 'NFT721A: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed mints are sold out. If the owner raises the cap, a signer with real code breaks them; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  name: NFT721A
  code: verified
  code_url: https://etherscan.io/address/0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  file: contracts/NFT721AMUL.sol
  line: 204
  has: return signer == recoverSigner(hash, signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  file: contracts/NFT721AMUL.sol
  line: 47
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  fn: signer()(address)
  is: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: The signer it keeps in storage is 0x956e09208c07caacab72f2cca39b3ed0769fecc8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: wl-condition
  source: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  file: 'contracts/NFT721AMUL.sol'
  line: 89
  has: 'require(whiteListMintAvailable, "White list mint not available!");'
  says: 'whiteListMint needs the whitelist mint switched on'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition
  source: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  file: 'contracts/NFT721AMUL.sol'
  lines:
  - 124
  - 125
  has: 'require( _nextTokenId() + quantity <= maxCount,'
  says: 'safeMint, like whiteListMint, needs room below maxCount'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: wl-off
  storage: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  slot: '0xe'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'The whitelist mint switch is off'
  for:
  - what
  - notes
- id: cap
  call: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  fn: 'maxCount()(uint256)'
  is: '154'
  says: 'The cap is 154'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: next-id
  storage: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000009a'
  says: 'The next token id is 154, so no mint fits under the cap'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  file: 'contracts/NFT721AMUL.sol'
  lines:
  - 26
  - 28
  has: 'function setMaxCount(uint256 _maxCount) public onlyOwner { require(_maxCount > 0, "the max id must more than 0!"); maxCount = _maxCount;'
  says: 'The owner can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8'
  fn: 'owner()(address)'
  is: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: matchAddressSigner (NFT721AMUL.sol:204) checks stored EOA signer, no 1271; next id 154 = cap, whitelist switch off; owner EOA can setMaxCount and setSigner"
  claims: "73f71d9f85c4ed2fc5873346fe3125a48e5534e8f3aed213474a4d0f8b4744d3"
related: []
---

## What happens

NFT721A's signed mints are shut: all 154 tokens are minted and the whitelist mint is off. The owner can raise the cap; then signed mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [whiteListMint and safeMint](https://etherscan.io/address/0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8#code) need room under maxCount and check an ECDSA signature against the stored signer.
- [setSigner, setMaxCount and setWhiteListMintAvailable](https://etherscan.io/address/0x96bb01561a8c8c77fa64e3a06aeb8ecf39038eb8#code) replace the signer and reopen the mints; only the owner may.
- The next token id equals the cap of 154; the owner is [0xe3fe…c776](https://etherscan.io/address/0xe3fe68eed187ccdebfafc5f0a15244f8ab3ac776), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/NFT721AMUL.sol, line 199) recovers a signer on line 204 and tests it on line 204 against the signer it keeps in storage (signer() returns 0x956e09208c07caacab72f2cca39b3ed0769fecc8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/NFT721AMUL.sol, line 47) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the next token id (slot 0) is 154, equal to maxCount(), so no positive quantity fits (lines 91 and 124); the whitelist switch (slot 14) is also off (line 89). safeMint's switch is on but it hits the same cap. The owner, an account without code that has sent transactions, can raise the cap with setMaxCount (line 26); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sold-out signed mints (next id equals cap) and the owner's setMaxCount that reopens them; migration notice and rating stand.
