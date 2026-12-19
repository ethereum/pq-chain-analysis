---
id: chaintunesnft-c1446b69-rotate-signer-before-migrating
format: 2
title: 'ChainTunesNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The permit mint is at its cap. If the owner raises it, a signer with real code breaks permits; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  name: ChainTunesNFT
  code: verified
  code_url: https://etherscan.io/address/0xc1446b6992ead02ed51bed816c7c3384201dc7fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  file: contracts/ChainTunesNFT.sol
  line: 255
  has: address recovered = MessageHashUtils.toEthSignedMessageHash(hash).recover(sig);
  says: mintWithPermit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  file: contracts/ChainTunesNFT.sol
  line: 256
  has: require(recovered == signer, "Invalid permit signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  file: contracts/ChainTunesNFT.sol
  line: 125
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  fn: signer()(address)
  is: '0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7'
  says: The signer it keeps in storage is 0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  file: contracts/ChainTunesNFT.sol
  line: 244
  has: require(_nextTokenId - 1 < maxSupply, "Max supply reached");
  says: mintWithPermit runs only while the supply is below maxSupply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap
  call: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  fn: maxSupply()(uint256)
  is: 1000
  says: maxSupply is 1,000 at the block
  for:
  - what
  - evidence-3
  - notes
- id: supply
  call: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 tokens are minted, so the cap is reached
  for:
  - what
  - evidence-3
  - notes
- id: cap-setter
  source: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  file: contracts/ChainTunesNFT.sol
  lines:
  - 117
  - 120
  has: function setMaxSupply(uint256 newMaxSupply) external onlyOwner {
  says: The owner can raise maxSupply and reopen the signed mint
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xc1446b6992ead02ed51bed816c7c3384201dc7fc'
  fn: owner()(address)
  is: '0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7'
  says: The owner, also the signer, can raise the cap and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7'
  min: 24
  says: The owner has sent transactions
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: mintWithPermit needs supply < maxSupply (line 244), 1000/1000; owner (also signer, EOA) can setMaxSupply and setSigner (lines 117,125)"
  claims: "de355003cfe8621e548f05777d78354bd1be2cb07e0d623480aee6df9a8cc169"
related: []
---

## What happens

ChainTunesNFT's permit mint, its only signed function, is shut: the supply has reached its cap. The owner can raise the cap; then permit mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintWithPermit](https://etherscan.io/address/0xc1446b6992ead02ed51bed816c7c3384201dc7fc#code) runs only below maxSupply and checks the signature with ECDSA against the stored signer.
- [setSigner and setMaxSupply](https://etherscan.io/address/0xc1446b6992ead02ed51bed816c7c3384201dc7fc#code) replace the signer and raise the cap; only the owner can call them.
- 1,000 of 1,000 tokens are minted; the owner and signer is [0x3e9f…89f7](https://etherscan.io/address/0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7), an account without code.

## Reviewer notes

### Mechanism

mintWithPermit (contracts/ChainTunesNFT.sol, line 237) recovers a signer on line 255 and tests it on line 256 against the signer it keeps in storage (signer() returns 0x3e9fd896c466c1eb885dd4d3025d7830c25c89f7). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ChainTunesNFT.sol, line 125) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals maxSupply() at 1,000 and mintWithPermit (line 244) needs room below it. The owner, the same account as the signer, without code and with 24 transactions, can raise the cap with setMaxSupply (line 117); the path is not closed for good. The owner's own mint(to, uri) does not replace the buyer's permit path.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the cap reached and the owner's way to raise it; migration notice and rating stand.
