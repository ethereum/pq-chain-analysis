---
id: cosmicverse-9301d43f-rotate-signer-before-migrating
format: 2
title: Cosmicverse voucher signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers stop working if the signer key's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  name: Cosmicverse
  code: verified
  code_url: https://etherscan.io/address/0x9301d43f0a751cecf7240b76716c25d9f744a2ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a9acc92aa2bebc31915b5b20556a9b7ae050284'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Call setVoucherSigner with a new key before the current signer account moves to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  file: contracts/CosmicverseVoucher.sol
  line: 24
  has: return ecrecover(h2, v.sig.v, v.sig.r, v.sig.s) == signer;
  says: the voucher is valid when the recovered address equals the signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  file: contracts/CosmicverseVoucherSigner.sol
  lines:
  - 12
  - 14
  has: function setVoucherSigner(address newVoucherSigner) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  file: contracts/Cosmicverse.sol
  line: 95
  has: require(CosmicverseVoucher.validateVoucher(v, getVoucherSigner()), "Invalid Voucher.");
  says: claimPlanets requires a valid voucher
  for:
  - what
- id: signer
  call: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  fn: getVoucherSigner()(address)
  is: '0x1a9aCC92AA2BeBc31915B5B20556a9b7aE050284'
  says: the stored signer is 0x1a9a...0284
  for:
  - justification
  - what
- id: owner
  call: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  fn: owner()(address)
  is: '0x1a9aCC92AA2BeBc31915B5B20556a9b7aE050284'
  says: the owner is the same account
  for:
  - action
  - justification
  - what
- id: nocode
  code: '0x1a9acc92aa2bebc31915b5b20556a9b7ae050284'
  is: empty
  says: that account has no code at the block
  for:
  - what
- id: claimon
  call: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  fn: claimActive()(bool)
  is: 'true'
  says: free claims are open
  for:
  - what
- id: presaleoff
  call: '0x9301d43f0a751cecf7240b76716c25d9f744a2ab'
  fn: presaleActive()(bool)
  is: 'false'
  says: presale is off
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9301d43f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cosmicverse voucher signer must rotate its key before moving to real code. A stored signer checked
    with ECDSA only that an owner or role admin can replace: PQ-17 INFORMATIONAL (a migration notice), was LOW.
    Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateVoucher ecrecover==signer (CosmicverseVoucher.sol:24); claimPlanets:95 needs it; signer==owner has no code; setVoucherSigner onlyOwner; claimActive true"
  claims: "1746c87e42105d4801df2073606533657c6f280e2cf67297296186cec8167d27"
related: []
---

## What happens

Cosmicverse mints planets to holders of vouchers signed by one stored key, checked with ecrecover. That key is also the owner, an account with no code. If it takes real code, vouchers fail until a new key is set. Free claims are open; presale is off.

## Evidence

- [validateVoucher](https://etherscan.io/address/0x9301d43f0a751cecf7240b76716c25d9f744a2ab#code) compares the ecrecover result with the stored signer.
- [setVoucherSigner](https://etherscan.io/address/0x9301d43f0a751cecf7240b76716c25d9f744a2ab#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

validateVoucher (CosmicverseVoucher.sol line 24) returns ecrecover(...) == signer. claimPlanets (Cosmicverse.sol 90-99) and mintPresale require it. The signer is stored by setVoucherSigner (onlyOwner). Signer and owner are the same account at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: validateVoucher has none (line 24).
- Ruled out: a gas-fixed recovery: ecrecover is called without a fixed gas amount.
- Ruled out: holdings and withdraw paths not examined; the card makes no claim about them.
- Ruled out: vouchers are held by recipients and checked at claim time, but the owner (also the signer) can already void them without migrating by setting a new signer (CosmicverseVoucherSigner.sol 12-14) or closing claims, so this stays a notice, not PQ-15.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
