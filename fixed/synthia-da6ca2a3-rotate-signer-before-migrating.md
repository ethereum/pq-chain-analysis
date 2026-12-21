---
id: synthia-da6ca2a3-rotate-signer-before-migrating
format: 2
title: 'Synthia: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its sale dates are closed. If the owner reopens them, a signer with real code breaks the sale; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  name: Synthia
  code: verified
  code_url: https://etherscan.io/address/0xda6ca2a3c7b7220ffa1e724b36406c473523105c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x930523de187dbac6dc58d0de602276a605f5ba78'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  file: contracts/Synthia.sol
  line: 213
  has: return ecrecover(ethSignedMessageHash, v, r, s) == verifier;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  file: contracts/Synthia.sol
  line: 169
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  fn: verifier()(address)
  is: '0x046c2c915d899d550471d0a7b4d0facf79cde290'
  says: The signer it keeps in storage is 0x046c2c915d899d550471d0a7b4d0facf79cde290 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x046c2c915d899d550471d0a7b4d0facf79cde290'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  file: 'contracts/Synthia.sol'
  line: 101
  has: 'require((block.timestamp >= whitelistSalesStart && block.timestamp < publicSalesStart)'
  says: 'whitelistMint runs only inside the whitelist window or the founders window'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-wl-start
  call: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  fn: 'whitelistSalesStart()(uint256)'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639934'
  says: 'The whitelist start is 2^256-2 at the block, the far future'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-founders-end
  call: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  fn: 'foundersSalesEnd()(uint256)'
  is: '1668294000'
  says: 'The founders window ended at 1668294000 (November 2022)'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-claimed
  call: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  fn: 'totalClaimed()(uint16)'
  is: '87'
  says: '87 public tokens are claimed'
  for:
  - notes
- id: dormant-supply
  source: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  file: 'contracts/Synthia.sol'
  line: 46
  has: 'uint16 public constant PUBLIC_SUPPLY = 333;'
  says: 'The public supply is 333'
  for:
  - notes
- id: dormant-setter
  source: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  file: 'contracts/Synthia.sol'
  line: 136
  has: 'function setWhitelistSalesStart(uint256 startTime) external onlyOwner {'
  says: 'The owner can set a new whitelist start'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-setter-founders
  source: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  file: 'contracts/Synthia.sol'
  line: 145
  has: 'function setFoundersSalesPeriod(uint256 startTime, uint256 endTime) external onlyOwner {'
  says: 'The owner can set a new founders window'
  for:
  - notes
- id: dormant-owner
  call: '0xda6ca2a3c7b7220ffa1e724b36406c473523105c'
  fn: 'owner()(address)'
  is: '0x930523de187dbac6dc58d0de602276a605f5ba78'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x930523de187dbac6dc58d0de602276a605f5ba78'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x930523de187dbac6dc58d0de602276a605f5ba78'
  min: 1
  says: 'The owner has sent transactions by the block'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelist start 2^256-2, founders ended 2022; owner setters reopen; ecrecover vs verifier (no code), setVerifier exists; checks ok"
  claims: "f0e9963e74c0eb2acd4701c2f27deabfe70578af998dce86301280163a9369ad"
related: []
---

## What happens

Synthia's whitelist mint is dormant: its window is set to the far future and the founders window ended in 2022. The owner can set new dates; mints then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xda6ca2a3c7b7220ffa1e724b36406c473523105c#code) runs only inside the whitelist or founders window, then checks an ECDSA signature against the stored signer.
- [setWhitelistSalesStart and setVerifier](https://etherscan.io/address/0xda6ca2a3c7b7220ffa1e724b36406c473523105c#code) set the dates and replace the signer; only the owner can call them.
- The whitelist start is set to the far future; the owner is [0x9305…ba78](https://etherscan.io/address/0x930523de187dbac6dc58d0de602276a605f5ba78), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/Synthia.sol, line 210) recovers a signer on line 213 and tests it on line 213 against the signer it keeps in storage (verifier() returns 0x046c2c915d899d550471d0a7b4d0facf79cde290). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/Synthia.sol, line 169) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistSalesStart is 2^256-2 and foundersSalesEnd (1668294000) has passed, so line 101 fails. The owner, an account without code that has sent transactions, can set new dates with setWhitelistSalesStart (line 136) or setFoundersSalesPeriod (line 145); 87 of 333 public tokens are claimed; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sale dates that close whitelistMint and the owner's date setters that reopen it; migration notice and rating stand.
