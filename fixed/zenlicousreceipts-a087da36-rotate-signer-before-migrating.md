---
id: zenlicousreceipts-a087da36-rotate-signer-before-migrating
format: 2
title: 'ZenlicousReceipts: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is finished and supply is full. If the owner reopens it and tokens are burned, a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa087da361f3798046625455e13842b0870214fc2'
  name: ZenlicousReceipts
  code: verified
  code_url: https://etherscan.io/address/0xa087da361f3798046625455e13842b0870214fc2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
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
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: zenlicious.sol
  line: 2282
  has: return (_recover(hash, signature) == signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa087da361f3798046625455e13842b0870214fc2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa087da361f3798046625455e13842b0870214fc2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: zenlicious.sol
  line: 2358
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa087da361f3798046625455e13842b0870214fc2'
  fn: signer()(address)
  is: '0xa6d9e1682dca1080463caea9470d775ec208b6dc'
  says: The signer it keeps in storage is 0xa6d9e1682dca1080463caea9470d775ec208b6dc at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xa6d9e1682dca1080463caea9470d775ec208b6dc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: status-guard
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: 'zenlicious.sol'
  line: 2316
  has: 'require(status == Status.WhitelistSale, "WhitelistSale is not active.");'
  says: 'whitelistMint needs the WhitelistSale status, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: status-enum
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: 'zenlicious.sol'
  lines:
  - 2241
  - 2244
  has: 'Paused, WhitelistSale, PublicSale, Finished'
  says: 'WhitelistSale is status 1 and Finished is status 3'
  for:
  - what
  - notes
- id: status-now
  call: '0xa087da361f3798046625455e13842b0870214fc2'
  fn: 'status()(uint8)'
  is: 3
  says: 'The status is Finished at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-check
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: 'zenlicious.sol'
  lines:
  - 2326
  - 2327
  has: 'totalSupply() + amount + RESERVED_AMOUNT - tokensReserved <= MAX_SUPPLY,'
  says: 'whitelistMint must fit within MAX_SUPPLY after the unused reserve'
  for:
  - what
  - evidence-1
  - notes
- id: supply-now
  call: '0xa087da361f3798046625455e13842b0870214fc2'
  fn: 'totalSupply()(uint256)'
  is: 250
  says: '250 tokens exist at the block'
  for:
  - what
  - evidence-3
  - notes
- id: supply-max
  call: '0xa087da361f3798046625455e13842b0870214fc2'
  fn: 'MAX_SUPPLY()(uint256)'
  is: 250
  says: 'MAX_SUPPLY is 250 at the block'
  for:
  - what
  - evidence-3
  - notes
- id: reserve-amount
  call: '0xa087da361f3798046625455e13842b0870214fc2'
  fn: 'RESERVED_AMOUNT()(uint256)'
  is: 50
  says: 'The reserve is 50'
  for:
  - notes
- id: reserve-used
  call: '0xa087da361f3798046625455e13842b0870214fc2'
  fn: 'tokensReserved()(uint256)'
  is: 50
  says: 'All 50 reserved tokens are minted'
  for:
  - notes
- id: status-setter
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: 'zenlicious.sol'
  lines:
  - 2349
  - 2350
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'The owner can set the status back to WhitelistSale'
  for:
  - what
  - evidence-2
  - notes
- id: burn-setter
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: 'zenlicious.sol'
  lines:
  - 2354
  - 2355
  has: 'function setBurnLocked(bool locked) external onlyOwner { burnLocked = locked;'
  says: 'The owner can enable burning'
  for:
  - what
  - evidence-2
  - notes
- id: burn
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: 'zenlicious.sol'
  line: 2376
  has: 'require(burnLocked == false, "Burning is not enabled.");'
  says: 'burn works for a holder once burning is enabled'
  for:
  - what
  - notes
- id: burn-supply
  source: '0xa087da361f3798046625455e13842b0870214fc2'
  file: 'zenlicious.sol'
  line: 1735
  has: 'return _currentIndex - _burnCounter - _startTokenId();'
  says: 'totalSupply drops by each burned token'
  for:
  - what
  - notes
- id: owner
  call: '0xa087da361f3798046625455e13842b0870214fc2'
  fn: 'owner()(address)'
  is: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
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
  note: "tools/verify_card.py, another model, from --prepare: status Finished and 250/250 supply; owner can setStatus and setBurnLocked so holder burns lower totalSupply; setSigner replaces signer; no 1271"
  claims: "50fd2c6140878bda4849b5f4bd7e9519c6f933c1d62772e0738b3457e12f044f"
related: []
---

## What happens

ZenlicousReceipts' whitelist mint is dormant: its status is Finished and all 250 tokens exist. The owner can reopen the sale and enable burning; once holders burn, whitelist mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations work.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xa087da361f3798046625455e13842b0870214fc2#code) needs the WhitelistSale status and room under MAX_SUPPLY, then checks an ECDSA signature against the stored signer.
- [setStatus and setBurnLocked](https://etherscan.io/address/0xa087da361f3798046625455e13842b0870214fc2#code) reopen the sale and let holders burn; only the owner can call them, and setSigner replaces the signer.
- The status is Finished and 250 of 250 tokens exist; the owner is [0xfd08…0a53](https://etherscan.io/address/0xfd082ab802849980e4a07297ad7ef0e2a94a0a53), an account without code.

## Reviewer notes

### Mechanism

_verify (zenlicious.sol, line 2277) recovers a signer on line 2282 and tests it on line 2282 against the signer it keeps in storage (signer() returns 0xa6d9e1682dca1080463caea9470d775ec208b6dc). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (zenlicious.sol, line 2358) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 3 (Finished; whitelistMint, line 2316, needs WhitelistSale) and totalSupply equals MAX_SUPPLY, 250, with the reserve used (line 2326). The owner, an account without code that has sent transactions, can call setStatus (line 2349) and setBurnLocked (line 2354), after which holders can burn; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Finished status with all 250 tokens minted, and the owner's setStatus and setBurnLocked that let it reopen; migration notice and rating stand.
