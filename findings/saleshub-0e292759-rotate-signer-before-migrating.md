---
id: saleshub-0e292759-rotate-signer-before-migrating
format: 2
title: SalesHub validator key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator's account takes real code without ERC-1271; the admin Safe can then replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  name: SalesHub
  code: verified
  code_url: https://etherscan.io/address/0x40ea66c12c8c25ba23af964c50463f8b01ea2144#code
  proxy_of: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  copies: 4
  family: f0c7347c64a057b91989362d7ec9eafa
  upgradeable: 'yes'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator with updateValidator, or give its new code ERC-1271, before its account takes real
  code.
evidence_level: source
checks:
- id: create-sig
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  lines:
  - 274
  - 282
  has: SignatureChecker.isValidSignatureNow(
  says: createSale reverts unless the stored validator signed the sale's pricing
  for:
  - evidence-1
  - what
- id: fin-sig
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  lines:
  - 627
  - 635
  has: impossibleFiValidator,
  says: finalizeSale reverts unless the stored validator signed the allocation root
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 24
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: the library tries ECDSA first and asks the signer through ERC-1271 only when that fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  lines:
  - 760
  - 764
  has: impossibleFiValidator = newValidator;
  says: updateValidator, callable by DEFAULT_ADMIN_ROLE, replaces the validator key
  for:
  - action
  - evidence-2
  - justification
- id: deposit-pull
  source: '0x40ea66c12c8c25ba23af964c50463f8b01ea2144'
  file: src/SalesHub.sol
  lines:
  - 379
  - 383
  has: msg.sender,
  says: deposits pull the payment token from the depositor
  for:
  - whose
- id: validator
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: impossibleFiValidator()(address)
  args: []
  is: '0x69F33e02555b0634Beef0406F99Cc7F632B13891'
  says: the stored validator key
  for:
  - what
- id: validator-eoa
  code: '0x69f33e02555b0634beef0406f99cc7f632b13891'
  is: empty
  says: the validator has no code at the block
  for:
  - notes
- id: validator-live
  nonce: '0x69f33e02555b0634beef0406f99cc7f632b13891'
  is: 989
  says: the validator key has sent 989 transactions
  for:
  - notes
- id: admin
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcee7690822d4fb43572c5ec99632b0c1725530a7'
  is: true
  says: the treasury Safe holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xcee7690822d4fb43572c5ec99632b0c1725530a7'
  fn: getThreshold()(uint256)
  args: []
  is: 4
  says: the admin Safe needs 4 owner signatures (of 13)
  for:
  - evidence-2
- id: hashes
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: nextSaleId()(uint64)
  args: []
  is: 1
  says: one sale has been created
  for:
  - what
- id: sale
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: getDepositorsCount(bytes32)(uint32)
  args:
  - '0x657e38957c859368c49b580f010dae70cc0321c304be27db42a51bba31cb1827'
  is: 3
  says: the sale has three depositors
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  is: 1986928
  says: the contract holds 1.99 USDC
  for:
  - what
  - whose
- id: sale-state
  call: '0x0e292759f3b8189ccf3eb33c0ab0aee8da8f142a'
  fn: sales(bytes32)(address,uint40,uint40,address,uint16,uint16,uint32,uint8,uint8,address,uint8,bool,bool,bool,uint120,uint120,uint120,bytes32,bytes32,bytes32)
  args:
  - '0x657e38957c859368c49b580f010dae70cc0321c304be27db42a51bba31cb1827'
  is:
  - '0x3849e45c510b1f0f208ec71e840c650b1d655cd8'
  - 1780984800
  - 1786255200
  - '0x3849e45c510b1f0f208ec71e840c650b1d655cd8'
  - 0
  - 0
  - 3
  - 0
  - 1
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 2
  - false
  - true
  - false
  - 1987928
  - 10000000000000
  - 0
  - '0x8057fad5a5fa7f18160b7a689d49f15ac6aa4340b0057459a068cde796cc350d'
  - '0xa6e92fdc97928d04f379fd96c03e3c7abc67784f14e7857553a048ef6fd004c7'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: sale 0 is ACTIVE (state 1, not finalized), LOCKDROP, with endTime 1786255200 (2026-08-09) and 3 depositors
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e292759, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. SalesHub 0x0e292759 accepts new sales and finalizations only with a
    signature from one stored validator (0x69f3.., no code, nonce 989), checked by OpenZeppelin 4.9 SignatureChecker,
    which tries ECDSA first and asks ERC-1271 only when that fails, so the validator still counts if its new code
    answers ERC-1271; the admin, a 4-of-13 Safe, can replace it with updateValidator: PQ-17 migration notice, INFORMATIONAL.
    Impact liveness: the one ended sale holds about 2 USDC, which the admin can release by cancelling (refunds need
    no signature). depositWithSignature is a separate issue, added as its own row by reader-51. The refuter agreed
    with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createSale/finalizeSale check impossibleFiValidator via OZ 4.9 SignatureChecker (SalesHub.sol:274-282, 627-635); updateValidator (760-764) is admin-only, held by a 4-of-13 Safe"
  claims: "ff623a262db5ee49ff28ccbe63f1876d85ee0465fa6b42035e746afa736028af"
related: []
---

## What happens

SalesHub creates and finalizes token sales only with a signature from one stored validator key. If that account takes real code that does not answer ERC-1271, both stop; an EIP-7702 delegation keeps working. Its one sale ended in August 2026 unfinalized; it holds about 2 USDC of three depositors.

## Evidence

- [finalizeSale and createSale](https://etherscan.io/address/0x40ea66c12c8c25ba23af964c50463f8b01ea2144#code) check the stored validator's signature with OpenZeppelin 4.9's SignatureChecker.
- [updateValidator](https://etherscan.io/address/0x40ea66c12c8c25ba23af964c50463f8b01ea2144#code) replaces the key; a 4-of-13 Safe holds the admin role that calls it.

## Reviewer notes

### Mechanism

The proxy runs SalesHub (UUPS). createSale (OPERATOR_ROLE, lines 268-282) and finalizeSale (curator or admin, lines 623-635) check an eth-signed message with SignatureChecker.isValidSignatureNow(impossibleFiValidator, ...). The library (OpenZeppelin 4.9.0, lines 24-28) tries ECDSA first and, when that fails, asks the signer through ERC-1271 with the full signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so the validator still counts only if its new code answers ERC-1271. updateValidator (lines 760-764, DEFAULT_ADMIN_ROLE) replaces the key. At the block the validator is an EOA (nonce 989) and DEFAULT_ADMIN_ROLE is held by the treasury, a Safe 1.4.1 with threshold 4 of 13 owners. One sale exists (nextSaleId 1): ACTIVE, LOCKDROP, 3 depositors, 1,987,928 USDC units deposited, endTime 1786255200 (2026-08-09) before the block's time; finalizing it needs the validator's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path that makes this not affected: OpenZeppelin 4.9 tries ECDSA first and falls back to ERC-1271 only on mismatch (SignatureChecker lines 24-28), so the validator's new code must answer ERC-1271.
- Ruled out: a locked-funds impact: cancelSale (lines 747-752, admin, no signature) sets the sale CANCELLED and claimAllocation (lines 687-695) then refunds each depositor without a signature.
- Ruled out: depositWithSignature (lines 389-417) checks a depositor's own signature, with deposit (lines 334-386) beside it as a direct call: a separate notice about a signed shortcut, not this card.
- Ruled out: the validator being a contract or unset: it is an EOA with 989 transactions at the block.
- Ruled out: the other three addresses that run this code are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
