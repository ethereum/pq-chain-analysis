---
id: thorgi-7b285c72-rotate-signer-before-migrating
format: 2
title: 'Thorgi: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The airdrop is off. If the owner turns it on, a signer with real code breaks airdrop claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  name: Thorgi
  code: verified
  code_url: https://etherscan.io/address/0x7b285c72236550287909d5b0e4d22248c82b2c90#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9fe50d4d4143f7c1628438e18bdfa2d0c0dbf7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  file: contracts/thorgi.sol
  line: 483
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  file: contracts/thorgi.sol
  line: 474
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  file: contracts/thorgi.sol
  line: 67
  has: require(airdropLive, "CLAIMING_IS_NOT_YET_ACTIVE");
  says: airDrop, the signed entry, runs isSecured(4), which reverts unless airdropLive is true
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  fn: airdropLive()(bool)
  is: false
  says: At the block airdropLive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  file: contracts/thorgi.sol
  line: 112
  has: function toggleAirdrop() external onlyOwner {
  says: The owner can turn the signed airdrop on with toggleAirdrop
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7b285c72236550287909d5b0e4d22248c82b2c90'
  fn: owner()(address)
  is: '0xa9fe50d4d4143f7c1628438e18bdfa2d0c0dbf7b'
  says: The owner, who can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-no-code
  code: '0xa9fe50d4d4143f7c1628438e18bdfa2d0c0dbf7b'
  is: empty
  says: The owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xa9fe50d4d4143f7c1628438e18bdfa2d0c0dbf7b'
  min: 1
  says: The owner has sent transactions
  for:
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isAuthorized (thorgi.sol:483) compares ECDSA.recover with stored signer, no 1271 selector in code; setSigner (474) is onlyOwner and the owner is a live EOA (nonce 610)."
  claims: "56edaefdde1b4a6da5c0d9878ba8d2840753c061c2b6b1fb6a1c9dabcc6281a1"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: airDrop (thorgi.sol:463) runs isSecured(4), which requires airdropLive (line 67), false at the block; onlyOwner toggleAirdrop (112) and setSigner (474) are callable by the live EOA owner"
  claims: "f00b08cfbd7ab4e920bc71a89e5a15ec574a02b26cf29fe90c39182e3b08976b"
related: []
---

## What happens

Thorgi checks the signer's ECDSA signature for airdrop claims, but the airdrop is off. The owner can turn it on; then a signer that takes real code breaks airdrop claims. EIP-7702 delegations still work. setSigner changes the signer.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x7b285c72236550287909d5b0e4d22248c82b2c90#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and toggleAirdrop](https://etherscan.io/address/0x7b285c72236550287909d5b0e4d22248c82b2c90#code) change the signer and turn the signed airdrop on, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

isAuthorized (contracts/thorgi.sol, line 482) recovers a signer on line 483 and tests it on line 483 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/thorgi.sol, line 474) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: airdropLive() is false, so airDrop, the signed entry, reverts in its isSecured(4) modifier at line 67, before the signature is checked. The owner, an account without code that has sent transactions, can turn the airdrop on with toggleAirdrop (line 112); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
