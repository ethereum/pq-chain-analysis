---
id: buffer-50ffa6a8-rotate-signer-before-migrating
format: 2
title: 'Buffer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed artist claims pay from an empty sales balance; once ETH arrives, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50ffa6a89f7624aded16155030883ba70d61836e'
  name: Buffer
  code: verified
  code_url: https://etherscan.io/address/0x5902462df7adaa4df871cf897589178b7e0b2210#code
  proxy_of: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  copies: 3
  family: 0827d4fe0e2c8329e6d74feb9a1e86ab
  admin: '0x2d9dbe61c44f5d0e49e8065cf671998882ff4afc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 346
  has: address recovered = hashed.toEthSignedMessageHash().recover(signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 347
  has: require(recovered == signer, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 131
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x50ffa6a89f7624aded16155030883ba70d61836e'
  fn: signer()(address)
  is: '0xb15dfb31a96b94ec150a237bfc3d464affe774f7'
  says: The signer it keeps in storage is 0xb15dfb31a96b94ec150a237bfc3d464affe774f7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb15dfb31a96b94ec150a237bfc3d464affe774f7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: clone
  bytecode: '0x50ffa6a89f7624aded16155030883ba70d61836e'
  has: '5902462df7adaa4df871cf897589178b7e0b2210'
  says: This address is a minimal proxy that runs the Buffer code at 0x5902462df7adaa4df871cf897589178b7e0b2210
  for:
  - evidence-3
  - notes
- id: claim-pause
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 270
  has: ') external whenNotPaused {'
  says: artistSaleClaim runs only while the splitter is not paused
  for:
  - notes
- id: claim-debit
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 276
  has: sales.ethBalance -= uint96(payout);
  says: A claim admitted by signature debits its payout from the sales balance
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: checked-math
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 2
  has: pragma solidity 0.8.16;
  says: Solidity 0.8 arithmetic reverts when the debit exceeds the sales balance
  for:
  - what
  - notes
- id: not-paused
  call: '0x50ffa6a89f7624aded16155030883ba70d61836e'
  fn: paused()(bool)
  is: false
  says: The splitter is not paused at the block
  for:
  - evidence-3
  - notes
- id: sales-empty
  call: '0x50ffa6a89f7624aded16155030883ba70d61836e'
  fn: sales()(uint16,uint16,uint16,uint16,uint16,uint96,uint96)
  is:
  - 4500
  - 300
  - 3000
  - 2000
  - 200
  - 0
  - 0
  says: The sales balance is 0 at the block, so any positive payout reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50ffa6a89f7624aded16155030883ba70d61836e'
  is: 0
  says: The splitter holds no ETH at the block
  for:
  - evidence-3
  - notes
- id: refill-receive
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 88
  has: receive() external payable {
  says: Anyone can send ETH to the splitter
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: refill-credit
  source: '0x5902462df7adaa4df871cf897589178b7e0b2210'
  file: src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol
  line: 105
  has: sales.ethBalance += uint96(msg.value);
  says: ETH from any sender other than the NFT contract is credited to the sales balance, which reopens the claim
  for:
  - what
  - evidence-2
  - justification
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (Buffer.sol:346-347) accepts only the stored signer, with no ERC-1271 path; setSigner (line 131) is owner-only and the owner is a live 7702-delegated account."
  claims: "e28f33549be4982274ef2a1b0f80e90fc52330df240900e4c8dab4e2dae7c98e"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sales balance 0 and no ETH held; receive credits sales (Buffer.sol:105) so anyone reopens it; setSigner (Buffer.sol:131) replaces the EOA signer"
  claims: "637cc53530b20852c672887f9104f251c38afe99186de2c3fc5c1934f06ddadc"
related: []
---

## What happens

Buffer's signed artistSaleClaim is shut: its sales balance is 0, so any payout reverts after the signature passes. Anyone can send ETH to refill it, then a signer with real code breaks the claim. EIP-7702 delegations still work; setSigner can replace the signer first.

## Evidence

- [artistSaleClaim](https://etherscan.io/address/0x5902462df7adaa4df871cf897589178b7e0b2210#code) checks the signature with ECDSA against the stored signer, then debits the payout from the sales balance and sends it.
- [receive](https://etherscan.io/address/0x5902462df7adaa4df871cf897589178b7e0b2210#code) credits ETH from anyone but the NFT contract to the sales balance; setSigner replaces the signer, and only the owner can call it.
- [This splitter](https://etherscan.io/address/0x50ffa6a89f7624aded16155030883ba70d61836e) is not paused, and at the block it holds no ETH and its sales balance is 0.

## Reviewer notes

### Mechanism

validateSignature (src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol, line 340) recovers a signer on line 346 and tests it on line 347 against the signer it keeps in storage (signer() returns 0xb15dfb31a96b94ec150a237bfc3d464affe774f7). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol, line 131) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: artistSaleClaim (src/backend/contracts/manyArtists/evolving/fixedPrices/splitter/Buffer.sol, line 266) runs whenNotPaused (paused() is false), recovers the signature, then debits the payout from the sales balance (line 276), which is 0 at the block, so the transfer reverts. The path is not closed for good: receive() (line 88) credits any direct ETH deposit (or purchase through the NFT contract) to the sales balance, reopening the claim.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the empty sales balance and how a direct ETH deposit refills it; migration notice and rating stand.
