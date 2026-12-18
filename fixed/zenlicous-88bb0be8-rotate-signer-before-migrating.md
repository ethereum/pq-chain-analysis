---
id: zenlicous-88bb0be8-rotate-signer-before-migrating
format: 2
title: 'Zenlicous: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is marked finished. If the owner reopens it, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  name: Zenlicous
  code: verified
  code_url: https://etherscan.io/address/0x88bb0be8202f9c66650e525ebea37febb03564c1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  file: Zenlicous.sol
  line: 2280
  has: return (_recover(hash, signature) == signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  file: Zenlicous.sol
  line: 2379
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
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
  source: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  file: 'Zenlicous.sol'
  line: 2315
  has: 'require(status == Status.WhitelistSale, "WhitelistSale is not active.");'
  says: 'whitelistMint needs the WhitelistSale status, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: status-enum
  source: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  file: 'Zenlicous.sol'
  lines:
  - 2237
  - 2240
  has: 'Paused, WhitelistSale, PublicSale, Finished'
  says: 'WhitelistSale is status 1 and Finished is status 3'
  for:
  - what
  - notes
- id: status-now
  call: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  fn: 'status()(uint8)'
  is: 3
  says: 'The status is Finished at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: status-setter
  source: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
  file: 'Zenlicous.sol'
  lines:
  - 2370
  - 2371
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'The owner can set the status back to WhitelistSale'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x88bb0be8202f9c66650e525ebea37febb03564c1'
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
  note: "tools/verify_card.py, another model, from --prepare: status Finished (3); owner EOA can setStatus(WhitelistSale) and setSigner; _verify ECDSA vs stored signer, no 1271"
  claims: "e6a9e89df2639233b70893c58cfcc05db626fc1725204381b54b09d355f690d3"
related: []
---

## What happens

Zenlicous's whitelist mint is dormant: its status is Finished. The owner can set it back to WhitelistSale; then whitelist mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x88bb0be8202f9c66650e525ebea37febb03564c1#code) needs the WhitelistSale status, then checks an ECDSA signature against the stored signer.
- [setStatus](https://etherscan.io/address/0x88bb0be8202f9c66650e525ebea37febb03564c1#code) sets the sale status; only the owner can call it, and setSigner replaces the signer.
- The status is Finished; the owner is [0xfd08…0a53](https://etherscan.io/address/0xfd082ab802849980e4a07297ad7ef0e2a94a0a53), an account without code.

## Reviewer notes

### Mechanism

_verify (Zenlicous.sol, line 2275) recovers a signer on line 2280 and tests it on line 2280 against the signer it keeps in storage (signer() returns 0xa6d9e1682dca1080463caea9470d775ec208b6dc). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Zenlicous.sol, line 2379) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 3 (Finished) and whitelistMint (line 2315) needs WhitelistSale. The owner, an account without code that has sent transactions, can set it with setStatus (line 2370); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Finished status and the owner's setStatus that reopens the whitelist sale; migration notice and rating stand.
