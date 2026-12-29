---
id: timeout-1a4076c2-fixed-signer
format: 2
title: "Holders' royalty share stays locked if Time Out Origin's fixed key takes code"
status: candidate
severity: CRITICAL
justification: "Holders' share of royalties would be locked for good: a claim needs the fixed key, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  name: Timeout
  code: verified
  code_url: https://etherscan.io/address/0x1a4076c26842501da0d6d879dd7a78810f8da727#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99a7130dc775db71e5252de59f0f156df1b96d89'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Deploy a contract with a replaceable signer before opening sales, and keep this signer's account free of real code."
evidence_level: source
checks:
- id: set-aside
  source: "0x1a4076c26842501da0d6d879dd7a78810f8da727"
  file: "contracts/Timeout.sol"
  line: 139
  has: 'claimFunds += value * 25 / 100;'
  says: "receive() sets a quarter of an incoming payment aside for holders"
  for: [what, justification, notes, whose]
- id: claim-pays
  source: "0x1a4076c26842501da0d6d879dd7a78810f8da727"
  file: "contracts/Timeout.sol"
  lines: [710, 711]
  has: 'uint256 totalClaim = claimFunds / portionForClaim * portion;'
  says: "claim pays a holder from that money, after the coupon check on line 704"
  for: [what, justification, notes]
- id: recover
  source: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  file: contracts/lib/FunctionLib.sol
  line: 114
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: the coupon signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  file: contracts/lib/FunctionLib.sol
  lines:
  - 25
  - 26
  has: if (_isVerifiedCoupon(digest, coupon) != signer)
  says: a mint coupon whose recovered address differs from the signer reverts
  for:
  - evidence-1
  - justification
  - what
- id: claim-compare
  source: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  file: contracts/Timeout.sol
  line: 704
  has: FunctionLib.verifyCouponForClaim(WhiteListSigner, coupon, couponClaim);
  says: claims are checked against the same stored signer
  for:
  - what
- id: written
  source: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  file: contracts/Timeout.sol
  line: 67
  has: address private WhiteListSigner = 0x99A7130dc775dB71E5252dE59F0f156DF1B96d89;
  says: the signer is written at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  slot: '0x10'
  is: '0x00000000000000000000000099a7130dc775db71e5252de59f0f156df1b96d89'
  says: the stored signer at the block is 0x99a7...6d89
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: phase
  call: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  fn: phase()(uint8)
  is: '0'
  says: the sale is in its first phase, before any signed phase
  for:
  - what
- id: phase-enum
  source: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  file: contracts/lib/DataLibrarry.sol
  lines:
  - 31
  - 37
  has: Phase01,
  says: phase 0 is Phase01; the signed mints need Phase02 and Phase03
  for:
  - what
- id: supply
  call: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists
  for:
  - what
- id: set-phase
  source: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  file: contracts/Timeout.sol
  lines:
  - 180
  - 185
  has: phase = _phase;
  says: the owner sets the sale phase
  for:
  - what
- id: owner
  call: '0x1a4076c26842501da0d6d879dd7a78810f8da727'
  fn: owner()(address)
  is: '0x99a7130dc775db71e5252de59f0f156df1b96d89'
  says: the owner is the same address as the signer
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x99a7130dc775db71e5252de59f0f156df1b96d89'
  is: empty
  says: the signer and owner is an account without code
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x99a7130dc775db71e5252de59f0f156df1b96d89'
  is: 218
  says: 'the owner has sent 218 transactions: a live key'
  for:
  - what
- id: "who-sends"
  source: "0x1a4076c26842501da0d6d879dd7a78810f8da727"
  file: "contracts/Timeout.sol"
  line: 304
  has: "_mint(msg.sender, quantity);"
  says: "privatesalesmint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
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
- who: r-1a4076c2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Timeout (Time Out Origin) checks mint and claim coupons with ecrecover against WhiteListSigner,
    which is written only where it is declared (Timeout.sol line 67) and no function changes; transferOwnership
    changes only the owner and the contract is not a proxy. A key no function replaces moves the row to fixed-signer:
    INFORMATIONAL, PQ-17 (was LOW, rotate-signer-before-migrating). The signer and owner are one account with no
    code (218 transactions); the sale is in phase 0 with no token minted, so the path is dormant and the owner can
    open it with setPhase. No ERC-1271 path; holds 0 ETH. Refuter agreed, including on the move; no corrections.'
related: []
---

## What happens

This NFT contract sets 25% of incoming royalties aside for holders, who claim them only with a coupon of one ECDSA key fixed at deployment. If that key's account takes real code, every claim fails, and nothing replaces the key. The owner can take the money, but holders can't make it pay them.

## Evidence

- [The coupon check](https://etherscan.io/address/0x1a4076c26842501da0d6d879dd7a78810f8da727#code) recovers the signer with ecrecover and compares it with a signer written at deployment.
- The signer, [0x99a7…6d89](https://etherscan.io/address/0x99a7130dc775db71e5252de59f0f156df1b96d89), is also the owner and is an account without code.

## Reviewer notes

### Mechanism

privatesalesmint (Timeout.sol 283-310) and whitelistsalesmint (319-338) call FunctionLib.verifyCoupon with WhiteListSigner; claim (693-715) calls verifyCouponForClaim. Both hash the coupon fields and call _isVerifiedCoupon (FunctionLib.sol 109-116), a bare ecrecover, and revert InvalidCoupon unless the result equals WhiteListSigner (lines 25 and 83). WhiteListSigner is a private storage variable initialised on Timeout.sol line 67 (slot 16 holds 0x99a7...6d89 at the block); no function in the sources writes it again, and the contract is not a proxy. Under EIP-8151 ecrecover returns nothing for an account with real code, so every coupon fails; a delegated account still recovers. At the block phase() is 0 (Phase01) and totalSupply() is 0: premint was never called and no signed phase has run. setPhase (180-186) is onlyOwner and the owner is a live EOA (nonce 218), so the signed phases can be opened. Amended text: buyers need the key's signature and lose the coupon mint or claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). receive() adds 25% of each payment to claimFunds, and claim is the holders' only way to it. An owner's own choice to pay is no way out for users (the census on #6055). No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: path closed for good: the sale is dormant (Phase01, no supply) but the owner, a live EOA, can call setPhase.
- Ruled out: a replaceable signer: no setter writes WhiteListSigner; only the constructor-time initialiser on line 67 sets it.
- Ruled out: the owner's withdrawClaimFunds (lines 151-168) as holders' way out: it pays the owner's choice. claimFunds is 0 at the block; no token is minted yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: INFORMATIONAL to CRITICAL: royalties set aside for holders leave only on the fixed key's coupon (the census on #6088).
