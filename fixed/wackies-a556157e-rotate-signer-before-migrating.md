---
id: wackies-a556157e-rotate-signer-before-migrating
format: 2
title: 'Wackies: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist mints are off. If the owner turns them on, a signer with real code stops them; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa556157eb576d59482e6146846e08f67ade26c21'
  name: Wackies
  code: verified
  code_url: https://etherscan.io/address/0xa556157eb576d59482e6146846e08f67ade26c21#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b6881831314b33fad2d470509a60692fd5b47c0'
value:
  usd: 144
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa556157eb576d59482e6146846e08f67ade26c21'
  file: Wackies.sol
  line: 1393
  has: return _signer == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa556157eb576d59482e6146846e08f67ade26c21'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa556157eb576d59482e6146846e08f67ade26c21'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa556157eb576d59482e6146846e08f67ade26c21'
  file: Wackies.sol
  line: 1460
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x40a9e33f85a1f310f0b435760edfa436f11fc21b'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xa556157eb576d59482e6146846e08f67ade26c21'
  file: 'Wackies.sol'
  line: 1423
  has: 'require(whitelistedLive, "MINT_CLOSED");'
  says: 'whitelisted1Mint needs whitelistedLive before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xa556157eb576d59482e6146846e08f67ade26c21'
  fn: 'whitelistedLive()(bool)'
  is: 'false'
  says: 'The whitelist mints are off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xa556157eb576d59482e6146846e08f67ade26c21'
  file: 'Wackies.sol'
  line: 1452
  has: 'function togglePrivateStatus() external onlyOwner {'
  says: 'The owner can turn the whitelist mints on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xa556157eb576d59482e6146846e08f67ade26c21'
  fn: 'owner()(address)'
  is: '0x6b6881831314b33fad2d470509a60692fd5b47c0'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x6b6881831314b33fad2d470509a60692fd5b47c0'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x6b6881831314b33fad2d470509a60692fd5b47c0'
  min: 67
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: guard-2
  source: '0xa556157eb576d59482e6146846e08f67ade26c21'
  file: 'Wackies.sol'
  line: 1437
  has: 'require(whitelistedLive, "MINT_CLOSED");'
  says: 'whitelisted2Mint needs the same flag'
  for:
  - what
  - evidence-1
  - notes
- id: wl1-price
  call: '0xa556157eb576d59482e6146846e08f67ade26c21'
  fn: 'WL1_PRICE()(uint256)'
  is: '20000000000000000'
  says: 'The first whitelist price is 0.02 ETH'
  for:
  - notes
- id: public-price
  call: '0xa556157eb576d59482e6146846e08f67ade26c21'
  fn: 'PUBLIC_PRICE()(uint256)'
  is: '80000000000000000'
  says: 'The public price is 0.08 ETH'
  for:
  - notes
- id: public-live
  call: '0xa556157eb576d59482e6146846e08f67ade26c21'
  fn: 'publicLive()(bool)'
  is: 'true'
  says: 'The public mint is on at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: whitelisted1/2Mint need whitelistedLive (Wackies.sol:1423,1437), off; owner without code can togglePrivateStatus and setSigner"
  claims: "385f9287dfbe055a0e59772af44178a117e4840cb707c885ebcecfcb8042200f"
related: []
---

## What happens

Wackies' whitelist mints are dormant: the owner has turned them off. The owner can turn them on; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [whitelisted1Mint and whitelisted2Mint](https://etherscan.io/address/0xa556157eb576d59482e6146846e08f67ade26c21#code) need the whitelist flag on, then check an ECDSA signature against the stored signer.
- [togglePrivateStatus and setSigner](https://etherscan.io/address/0xa556157eb576d59482e6146846e08f67ade26c21#code) reopen the whitelist mints and replace the signer; only the owner can call them.
- The whitelist mints are off; the owner is [0x6b68…47c0](https://etherscan.io/address/0x6b6881831314b33fad2d470509a60692fd5b47c0), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (Wackies.sol, line 1391) recovers a signer on line 1393 and tests it on line 1393 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Wackies.sol, line 1460) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistedLive is false and both whitelist mints (lines 1423, 1437) need it. The public mint is on at 0.08 ETH, not the 0.02 ETH of whitelisted1Mint, so it is not the same terms. The owner, an account without code that has sent transactions, can call togglePrivateStatus (line 1452).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the whitelist flag that is off and the owner's togglePrivateStatus that reopens it; migration notice and rating stand.
