---
id: merchantconsolidator-2f5e05a6-own-signature-only-exit
format: 2
title: Merchants with real code can no longer change their payout recipient
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a merchant moves its own account to real code; sweeps to the bound recipient go on.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f5e05a65f25d7bec3d8f02a9689cdf43eccd3e6'
  name: MerchantConsolidator
  code: verified
  code_url: https://etherscan.io/address/0x2f5e05a65f25d7bec3d8f02a9689cdf43eccd3e6#code
  copies: 3
  family: d54dd91dc42dc30c395222a07c676a7a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 135
impact: liveness
action: Merchants should set the payout recipient they want to keep before moving their account to real code.
evidence_level: source
checks:
- id: cosig
  source: '0x2f5e05a65f25d7bec3d8f02a9689cdf43eccd3e6'
  file: contracts/Merchantconsolidator.sol
  lines:
  - 226
  - 228
  has: _recoverSigner(digest, merchantSignature) != merchant
  says: a rebind of an existing recipient needs the merchant's ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep
  source: '0x2f5e05a65f25d7bec3d8f02a9689cdf43eccd3e6'
  file: contracts/Merchantconsolidator.sol
  lines:
  - 337
  - 343
  has: _batchSweepETH(sources, recipient, ethWeiToRetain, msg.sender);
  says: the merchant sweeps by a direct call
  for:
  - justification
  - what
- id: caller
  source: '0x2f5e05a65f25d7bec3d8f02a9689cdf43eccd3e6'
  file: contracts/Merchantconsolidator.sol
  line: 325
  has: if (msg.sender != merchant && !isAuthorizedRelayer[msg.sender]) revert UnauthorizedCaller();
  says: the sweep needs only the merchant or a relayer as caller
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-2f5e05a6, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MerchantConsolidator: rebinding a merchant''s payout recipient needs the merchant''s own ECDSA
    signature (and the registrar''s); no direct function rebinds it, so a merchant whose account takes code loses
    only that; sweeping to the current recipient still works by a direct call, nothing locks: PQ-16 notice. Re-rated
    MEDIUM to INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

The consolidator sweeps merchants' payment addresses to a bound recipient; changing that recipient needs the merchant's own ECDSA signature. A merchant whose account takes real code can no longer rebind it; sweeping to the current recipient still works. An EIP-7702 delegation keeps working.

## Evidence

- [_assignSourcesWithSignature](https://etherscan.io/address/0x2f5e05a65f25d7bec3d8f02a9689cdf43eccd3e6#code) requires a 65-byte ECDSA signature recovering to the merchant to rebind a recipient.

## Reviewer notes

### Mechanism

assignSourcesWithSignature, registerAndSweepETH and registerAndSweepERC20 all go through _assignSourcesWithSignature: it requires a registrar signature, and when any source already bound to this merchant would get a different recipient, also a 65-byte signature that _recoverSigner (ecrecover) maps to the merchant (lines 226-228). No other function writes authorizedRecipientOf. batchSweep and batchSweepERC20 let the merchant (or an authorised relayer) sweep sources to their bound recipient by a direct call (line 325), with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a merchant with code: there is none, only ecrecover (line 227).
- Ruled out: a direct rebind by the merchant, the registrar or ADMIN: no function writes the recipient without the merchant's signature.
- Ruled out: the registrar key is a separate notice: ADMIN can replace it with setRegistrar (lines 317-318).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
