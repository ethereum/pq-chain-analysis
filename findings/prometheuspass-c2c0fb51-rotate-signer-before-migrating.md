---
id: prometheuspass-c2c0fb51-rotate-signer-before-migrating
format: 2
title: Voucher mints fail if the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer's account takes real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  name: PrometheusPass
  code: verified
  code_url: https://etherscan.io/address/0xc2c0fb5194cd13f282005f49c40613040ef685a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc45c8e56a92310990cd950fb5ff59bd28e5ccda7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the stored voucher signer with setVoucherSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: voucher
  source: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  file: contracts/PrometheusPassVoucher.sol
  line: 25
  has: return ecrecover(h2, v.sig.v, v.sig.r, v.sig.s) == signer;
  says: each voucher's signature is recovered with ECDSA and must recover the stored voucher signer
  for:
  - evidence-1
  - justification
  - what
- id: requiresig
  source: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  file: contracts/PrometheusPassDistribution.sol
  line: 96
  has: PrometheusPassVoucher.validateVoucher(v, getVoucherSigner()),
  says: the private-sale mint requires the voucher to carry the stored signer's signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  file: contracts/PrometheusPassVoucherSigner.sol
  line: 14
  has: function setVoucherSigner(address newVoucherSigner) public onlyOwner {
  says: only the contract's owner can replace the voucher signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  fn: getVoucherSigner()(address)
  is: '0xfd98fc120459ed7dfc17963a6c0179c2e50efa83'
  says: the voucher signer stored at the block
  for:
  - what
- id: signer-code
  code: '0xfd98fc120459ed7dfc17963a6c0179c2e50efa83'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xfd98fc120459ed7dfc17963a6c0179c2e50efa83'
  is: 0
  says: the signer's account has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  fn: owner()(address)
  is: '0xc45c8e56a92310990cd950fb5ff59bd28e5ccda7'
  says: the owner that can call setVoucherSigner
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0xc45c8e56a92310990cd950fb5ff59bd28e5ccda7'
  min: 1
  says: the owner is an account that transacts
  for:
  - notes
- id: supply
  call: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  fn: totalSupply()(uint256)
  is: 1400
  says: 1,400 passes are minted at the block
  for:
  - what
- id: sale-supply
  source: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  file: contracts/PrometheusPassDistribution.sol
  line: 28
  has: uint public constant FOR_SALE_SUPPLY = MAX_SUPPLY - RESERVED_SUPPLY;
  says: the sale cap is a constant 1,800 (1,888 supply less 88 reserved) with no setter
  for:
  - what
- id: not-paused
  call: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: sale-open
  call: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  fn: isPrivateSaleOpen()(bool)
  is: true
  says: the voucher sale's time window is open at the block
  for:
  - what
- id: public-mint
  source: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  file: contracts/PrometheusPassDistribution.sol
  lines:
  - 72
  - 80
  has: function publicSaleMint(address to) external payable
  says: publicSaleMint mints without any voucher or signature check
  for:
  - what
- id: mint2021
  tx: '0x11f2fe96d6f83cb89f382f81047b6c2fbde26453abdf3bba767ef13657a0a042'
  to: '0xc2c0fb5194cd13f282005f49c40613040ef685a4'
  ok: true
  says: a private-sale voucher mint succeeded in the October 2021 sale
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2c0fb51, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PrometheusPass private-sale minting (verified source): privateSaleMint requires a voucher whose
    single plain-ecrecover recovery equals the stored getVoucherSigner (Distribution.sol l96, Voucher.sol l25 inlined),
    replaceable only by the owner''s setVoucherSigner — correcting the old note''s ''the holder rotates it'': the
    signer key holder (0xfd98fa83, an EOA that has never sent a transaction) has no power to replace the key. Re-rated
    LOW to INFORMATIONAL: PQ-17 migration notice — voucher mints revert once the signer''s account takes real code,
    until the owner installs a fresh key; an EIP-7702 delegation keeps working. Path open at the block: not paused,
    1,400 of 1,800 sale mints used, both sale time gates passed. Public mints need no signature, so the notice covers
    only voucher mints; no replay, fixed-gas, or ERC-1271 beside it; the last traced voucher mint was October 2021
    (691 recoveries then, none later — stated in the Reviewer notes as log-only). 0 ETH held. Author and refuter
    agree (21 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is check-backed: sole recovery is the voucher library's ecrecover vs the stored signer; only writer is the onlyOwner setter; path live (unpaused, under cap); owner active; no duplicate."
  claims: "b988e49225db4d62678374be5d0f71cae05e16634c5dcc5520f5b30011d03968"
related: []
---

## What happens

A private-sale mint needs a voucher signed by the stored voucher signer, which only the owner can replace. If the signer's account takes real code, every voucher mint fails until the owner stores a new signer. The sale still had 400 mints open; public mints need no signature.

## Evidence

- The [verified source](https://etherscan.io/address/0xc2c0fb5194cd13f282005f49c40613040ef685a4#code) checks each voucher's signature with ECDSA against the stored voucher signer.
- A [private-sale mint](https://etherscan.io/tx/0x11f2fe96d6f83cb89f382f81047b6c2fbde26453abdf3bba767ef13657a0a042) succeeded in the October 2021 sale.

## Reviewer notes

### Mechanism

privateSaleMint (PrometheusPassDistribution.sol lines 82-102) requires an unclaimed voucher id, a signature that validates, the exact sale price, room under the sale cap and an unpaused contract, then mints a pass to the voucher's recipient. validateVoucher (PrometheusPassVoucher.sol lines 48-54) hashes the voucher, recovers the signature with ecrecover and requires it to equal the signer passed in; privateSaleMint passes getVoucherSigner(), the private _voucherSigner of PrometheusPassVoucherSigner.sol. The only writer of that slot is setVoucherSigner (line 14), gated onlyOwner; the constructor sets it at deployment. The contract is not a proxy and not upgradeable, so the stored key is replaceable only by the owner 0xC45c...Cda7. Under EIP-8151 an ecrecover of an account holding real code returns nothing, so the comparison fails and every voucher mint reverts with 'PrometheusPass: Invalid voucher' until the owner installs a fresh key; an EIP-7702 delegation on the signer's account still recovers. publicSaleMint (lines 72-80) takes no signature and keeps working. State at block 26,438,999: totalSupply 1,400 against the constant sale cap 1,800 (1,888 less 88 reserved), both sale windows open, paused false; the stored signer 0xfd98...fa83 is an account with no code that has never sent a transaction; the owner is an active account. The study's trace tables show 691 recoveries of this signer in the October 2021 sale and none later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not closed: the sale is not sold out (1,400 of the 1,800 sale supply minted, a constant cap with no setter) and the contract is not paused, so voucher mints are still possible.
- Ruled out: No ERC-1271 path: the only recovery in the verified source is the voucher library's ecrecover, compared directly with the stored signer; nothing asks the signer's account for a signature.
- Ruled out: The signer is set: 0xfd98...fa83 at the block, an account with no code that has never sent a transaction.
- Ruled out: No fixed-gas issue beside this notice: the recovery is a plain ecrecover call with no constant gas argument.
- Ruled out: No replay cited: the study's tables show no recovery in this contract's recent transactions and list no replay run for its code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
