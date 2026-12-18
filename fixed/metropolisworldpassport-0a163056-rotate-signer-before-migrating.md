---
id: metropolisworldpassport-0a163056-rotate-signer-before-migrating
format: 2
title: 'MetropolisWorldPassport: replace the signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: '_mintLimit is 5,000 and 5,001 passports already exist; the owner holds UPDATER_ROLE and can raise it with setMintLimit.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  name: MetropolisWorldPassport
  code: verified
  code_url: https://etherscan.io/address/0x0a16305612706b4eabce43247d61fe7fbed708e4#code
  copies: 4
  family: a107c29b31be2e2b59c377cb04211f82
  upgradeable: 'no'
  admin: '0xc2638c35b6bda7b8e79a042f71267bdc23931a2a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 81
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  file: contracts/AccessTokenContract.sol
  line: 222
  has: require(recoverSigner(hash, signature)==owner(),"invalid signature");
  says: bulkMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  fn: owner()(address)
  is: '0xc2638c35b6bda7b8e79a042f71267bdc23931a2a'
  says: Its owner is 0xc2638c35b6bda7b8e79a042f71267bdc23931a2a at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xc2638c35b6bda7b8e79a042f71267bdc23931a2a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: limit-condition
  source: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  file: 'contracts/AccessTokenContract.sol'
  line: 227
  has: 'require(_tokenIds.current() + numberOfMints - 1 <= _mintLimit, "Will take you over max supply");'
  says: 'bulkMint needs the next token id within _mintLimit, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: next-id
  call: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  fn: 'getCurrentTokenId()(string)'
  is: '5001'
  says: 'The next token id is 5,001 at the block'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: limit-value
  call: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  fn: '_mintLimit()(uint32)'
  is: 5000
  says: '_mintLimit is 5,000 at the block'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: limit-setter
  source: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  file: 'contracts/AccessTokenContract.sol'
  line: 411
  has: 'function setMintLimit(uint32 limt) public onlyRole(UPDATER_ROLE) {'
  says: 'The owner can raise _mintLimit with setMintLimit'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-role
  call: '0x0a16305612706b4eabce43247d61fe7fbed708e4'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0x73e573f9566d61418a34d5de3ff49360f9c51fec37f7486551670290f6285dab'
  - '0xc2638c35b6bda7b8e79a042f71267bdc23931a2a'
  is: true
  says: 'The owner holds UPDATER_ROLE'
  for:
  - action
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xc2638c35b6bda7b8e79a042f71267bdc23931a2a'
  min: 1
  says: 'The owner''s transaction count at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: next id 5,001 exceeds _mintLimit 5,000 (AccessTokenContract.sol:227); the owner holds UPDATER_ROLE for setMintLimit, and transferOwnership replaces the signer"
  claims: "98f4828482cc6e2cb0d2c54df47168ca04e35cd9cb108f817d0044bc73dcedbb"
related: []
---

## What happens

MetropolisWorldPassport's only signed function, bulkMint, is dormant: _mintLimit is 5,000 and 5,001 passports exist. The owner, holding UPDATER_ROLE, can raise the limit. A signer whose account later takes real code has its signature refused; EIP-7702 delegations still work.

## Evidence

- [bulkMint](https://etherscan.io/address/0x0a16305612706b4eabce43247d61fe7fbed708e4#code) needs the next token id within _mintLimit (5,000); 5,001 passports already exist.
- [setMintLimit](https://etherscan.io/address/0x0a16305612706b4eabce43247d61fe7fbed708e4#code) raises _mintLimit; only an UPDATER_ROLE holder, including the owner, can call it.
- The signer at the block is [0xc263…1a2a](https://etherscan.io/address/0xc2638c35b6bda7b8e79a042f71267bdc23931a2a), an account without code.

## Reviewer notes

### Mechanism

bulkMint (contracts/AccessTokenContract.sol, line 221) recovers a signer on line 222 and tests it on line 222 against its owner (owner() returns 0xc2638c35b6bda7b8e79a042f71267bdc23931a2a). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _mintLimit is 5,000 and getCurrentTokenId() is 5,001, so no bulkMint fits. The owner, who holds UPDATER_ROLE and has sent transactions, can raise it with setMintLimit (line 411); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states _mintLimit of 5,000 against 5,001 minted and the owner's UPDATER_ROLE setMintLimit that reopens it and how it reopens; migration notice and rating stand.
