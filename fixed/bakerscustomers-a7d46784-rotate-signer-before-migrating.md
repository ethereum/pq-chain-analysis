---
id: bakerscustomers-a7d46784-rotate-signer-before-migrating
format: 2
title: Bakers Customers mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Free claims stop if the signer account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7d46784ac914ef253ddc2b62664902125b4acb7'
  name: BakersCustomers
  code: verified
  code_url: https://etherscan.io/address/0xa7d46784ac914ef253ddc2b62664902125b4acb7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfeb338f9b1474a1a05689341c5b9a666fe2787b1'
value:
  usd: 108
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Set a new signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa7d46784ac914ef253ddc2b62664902125b4acb7'
  file: src/Customers.sol
  line: 193
  has: return _hash.recover(signature) == _account;
  says: checkHash compares the ECDSA-recovered address with the account it is given
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xa7d46784ac914ef253ddc2b62664902125b4acb7'
  file: src/Customers.sol
  line: 90
  has: checkHash(_hash, _signature, _SIGNER, _quantity)
  says: bakersClaim needs a signature by the stored signer
  for:
  - justification
  - what
- id: presale
  source: '0xa7d46784ac914ef253ddc2b62664902125b4acb7'
  file: src/Customers.sol
  line: 105
  has: checkHash(_hash, _signature, _SIGNER, _qty)
  says: presalePurchase needs a signature by the stored signer
  for:
  - what
- id: setter
  source: '0xa7d46784ac914ef253ddc2b62664902125b4acb7'
  file: src/Customers.sol
  lines:
  - 196
  - 197
  has: _SIGNER = _address;
  says: setSigner, owner only, replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xa7d46784ac914ef253ddc2b62664902125b4acb7'
  slot: 25
  is: '0x000000000000000000000000feb338f9b1474a1a05689341c5b9a666fe2787b1'
  says: the stored signer is the owner's account
  for:
  - action
  - what
- id: owner
  call: '0xa7d46784ac914ef253ddc2b62664902125b4acb7'
  fn: owner()(address)
  is: '0xfeb338f9b1474a1a05689341c5b9a666fe2787b1'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0xfeb338f9b1474a1a05689341c5b9a666fe2787b1'
  min: 551
  says: the owner account is in use
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7d46784-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: bakersClaim (line 90) and presalePurchase (line 105) call checkHash with the stored _SIGNER;
    checkHash (line 193) recovers the address with ECDSA and compares it. setSigner (lines 196-197) is onlyOwner.
    Storage slot 25 (_SIGNER) holds the owner''s address, an account with no code and nonce 551 at the block. The
    contract is not paused and presaleOnly is false, so purchase is open without a signature; the free claim has
    no direct path, but the owner can mint to anyone with airdropMany. INFORMATIONAL PQ-17 (was LOW), as the author
    found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node and the source backs each claim: signed claim and presale paths compare an ECDSA-recovered address with the owner-replaceable stored signer (the owner's live EOA), so PQ-17 migration-notice, INFORMATIONAL, liveness with a setSigner action follows the rules."
  claims: "c5c4b7a5a12f83f2dd7d4d088d171788d74d2ddece4fac69439f03a4cce823c4"
related: []
---

## What happens

This NFT contract lets a wallet claim free tokens, or buy in the presale, with a message signed by one stored signer key, which is the owner's account. If that account moves to real code, signed claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [checkHash](https://etherscan.io/address/0xa7d46784ac914ef253ddc2b62664902125b4acb7#code) compares the recovered address with the stored signer, and setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

bakersClaim (line 90) and presalePurchase (line 105) call checkHash with the stored _SIGNER; checkHash (line 193) recovers the address with ECDSA and compares it. setSigner (lines 196-197) is onlyOwner. Storage slot 25 (_SIGNER) holds the owner's address, an account with no code and nonce 551 at the block. The contract is not paused and presaleOnly is false, so purchase is open without a signature; the free claim has no direct path, but the owner can mint to anyone with airdropMany.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: checkHash has none (line 193).
- Ruled out: A fixed gas amount: the recovery goes through the ECDSA library with all gas.
- Ruled out: An unset key: _SIGNER (slot 25) holds the owner's live account.
- Ruled out: Not upgradeable; not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
