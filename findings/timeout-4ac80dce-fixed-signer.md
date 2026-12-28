---
id: timeout-4ac80dce-fixed-signer
format: 2
title: Timeout coupons stop working if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed mint or claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ac80dcece5b257d91fc0058f2178c2bd16c9867'
  name: Timeout
  code: verified
  code_url: https://etherscan.io/address/0x4ac80dcece5b257d91fc0058f2178c2bd16c9867#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99a7130dc775db71e5252de59f0f156df1b96d89'
value:
  usd: 42
  whose: operator
  basis: held
activity:
  txs_90d: 23
impact: liveness
unfixed: third-party
action: Keep the coupon signer's account free of real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: signer
  source: '0x4ac80dcece5b257d91fc0058f2178c2bd16c9867'
  file: contracts/Timeout.sol
  line: 62
  has: address private WhiteListSigner = 0x99A7130dc775dB71E5252dE59F0f156DF1B96d89;
  says: the coupon signer is an address written in the contract's declaration
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4ac80dcece5b257d91fc0058f2178c2bd16c9867'
  file: contracts/lib/FunctionLib.sol
  line: 114
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: the coupon is recovered with ecrecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: compare
  source: '0x4ac80dcece5b257d91fc0058f2178c2bd16c9867'
  file: contracts/lib/FunctionLib.sol
  line: 25
  has: if (_isVerifiedCoupon(digest, coupon) != signer)
  says: the recovered address must equal the stored signer
  for:
  - evidence-2
- id: slot
  storage: '0x4ac80dcece5b257d91fc0058f2178c2bd16c9867'
  slot: '0x8'
  is: '0x00000000000000000000000099a7130dc775db71e5252de59f0f156df1b96d89'
  says: the stored signer is 0x99a7130d...
  for:
  - evidence-1
  - justification
  - what
- id: "who-sends"
  source: "0x4ac80dcece5b257d91fc0058f2178c2bd16c9867"
  file: "contracts/Timeout.sol"
  line: 314
  has: "_mint(msg.sender, quantityToMint);"
  says: "the mint goes to its sender: a buyer sends it with the coupon"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x4ac80dcece5b257d91fc0058f2178c2bd16c9867"
  file: "contracts/Timeout.sol"
  line: 133
  has: "function withdrawGameFunds() external onlyOwner {"
  says: "the owner withdraws the sale and game funds"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ac80dce-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WhiteListSigner is initialised in its declaration (Timeout.sol line 62) and passed to FunctionLib.verifyCoupon
    and verifyCouponForClaim, which compare the address from ecrecover with it. No ERC-1271 path exists in the library.
    INFORMATIONAL PQ-17 under fixed-signer (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks pass on the node: the hardcoded signer (slot 0x8, no setter) is matched against a bare ecrecover with no ERC-1271 path, and the signer has no code at the block. PQ-17, INFORMATIONAL and the action all fit the rules."
  claims: "794533587d04d043d7bee2f2043f519d03d0b56c734c6fc83eab0cd730d4817d"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed coupon mint or claim of NFTs; game funds pay by direct claimGame on a token, no signature; owner withdraws sale funds; signer set in its declaration."
  claims: "6c5c7301f43622839648019b26df2ea45d40ae78d6c423dec002e43f85e99c0c"
related: []
---

## What happens

Timeout's private-sale mint, whitelist mint and claim accept a coupon signed with ECDSA by one stored address. If that address moves to real code, its coupons stop being accepted. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [The signer address is set in its declaration](https://etherscan.io/address/0x4ac80dcece5b257d91fc0058f2178c2bd16c9867#code) and each coupon is matched against it.
- [The coupon is recovered with ecrecover](https://etherscan.io/address/0x4ac80dcece5b257d91fc0058f2178c2bd16c9867#code) and compared with that address.

## Reviewer notes

### Mechanism

WhiteListSigner is initialised in its declaration (Timeout.sol line 62) and passed to FunctionLib.verifyCoupon and verifyCouponForClaim, which compare the address from ecrecover with it. No ERC-1271 path exists in the library. Amended text: buyers need the key's signature and lose the signed mint or claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: the coupon check only calls ecrecover (FunctionLib.sol line 114).
- Ruled out: the old claim that a function can replace the key: the signer is not the Ownable owner slot; the owner functions in Timeout.sol (setPhase, setBaseUri, withdraw functions) do not write it, so this is a fixed signer, not a rotatable one.
- Ruled out: the signer account has no code at the block, so nothing is affected today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
