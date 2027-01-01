---
id: bladeapproximateexchange-719df930-fixed-signer
format: 2
title: Blade pool stops trading if its fixed quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the swap, deposit or one-asset exit and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  name: BladeApproximateExchange
  code: verified
  code_url: https://etherscan.io/address/0x719df930aec4fe1202e1356720c74f3a830c726b#code
  copies: 2
  family: 'e031608b35f7be3af2b1756dfd13de87'
  upgradeable: 'no'
  admin: '0xd8cc0304de58fce5147796606db14500d94b5ef2'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before moving the designated signer's account to real code, deploy a new pool with another signer; this
  pool's signer cannot change.
evidence_level: source
checks:
- id: recover
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/libraries/BladeSignatureLib.sol
  line: 295
  has: address signer = ECDSA.recover(digest, sig.v, sig.r, sig.s);
  says: every quote signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: reject
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/libraries/BladeSignatureLib.sol
  lines:
  - 297
  - 306
  has: revert SignatureValidation();
  says: a signature that does not recover to the expected signer, directly or with tx.origin appended, reverts
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/base/BladeCommonExchange.sol
  line: 47
  has: address immutable public DESIGNATED_SIGNER;
  says: the trusted signer is an immutable fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uses
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/base/BladeCommonExchange.sol
  line: 139
  has: BladeSignatureLib.verifyDigestSignature(digest, sig, DESIGNATED_SIGNER);
  says: the expected signer is always DESIGNATED_SIGNER
  for:
  - evidence-1
  - what
- id: swap
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/base/BladeCommonExchange.sol
  lines:
  - 574
  - 596
  has: _verifyDigestSignature(digest, sig);
  says: swaps verify the designated signer's signature
  for:
  - what
- id: deposit
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/base/BladeCommonExchange.sol
  lines:
  - 427
  - 460
  has: _verifyDigestSignature(digest, sig);
  says: deposits verify the designated signer's signature
  for:
  - what
- id: single-wd
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/base/BladeCommonExchange.sol
  lines:
  - 502
  - 531
  has: _verifyDigestSignature(digest, sig);
  says: single-asset withdrawals verify the designated signer's signature
  for:
  - what
- id: burn
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/base/BladeCommonExchange.sol
  lines:
  - 563
  - 572
  has: function burnToWithdraw(uint256 amount) external {
  says: burnToWithdraw pays out a pro-rata share for burned LP tokens with no signature
  for:
  - evidence-2
  - justification
  - what
- id: unlock
  source: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  file: contracts/base/BladeCommonExchange.sol
  lines:
  - 356
  - 365
  has: _transfer(address(this), msg.sender, poolTokens);
  says: unlockDeposit releases a vested deposit to its depositor with no signature
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x282d5b17c1c81ab734e9691e2926deab8c002dc0'
  says: the designated signer is 0x282d...2dc0
  for:
  - notes
- id: signer-code
  code: '0x282d5b17c1c81ab734e9691e2926deab8c002dc0'
  is: empty
  says: the signer account has no code today
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: upgradeTo(address)
  absent: true
  says: the pool has no upgrade function
  for:
  - action
- id: vest
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: vestingDeposits(address)(uint256,uint256)
  args:
  - '0xe60e3990108dcbbc3c276b05439326186bbff3df'
  is:
  - 1760659211
  - 4554379600000000512
  says: one depositor's vested deposit holds all 4.55 LP tokens
  for:
  - whose
- id: supply
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: totalSupply()(uint256)
  is: 4554379600000000512
  says: the LP supply is 4.55 tokens
  for:
  - whose
- id: canunlock
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: canUnlockDeposit(address)(bool)
  args:
  - '0xe60e3990108dcbbc3c276b05439326186bbff3df'
  is: true
  says: that deposit can be unlocked now
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x719df930aec4fe1202e1356720c74f3a830c726b'
  is: 1723712
  says: the pool holds 1.72 USDC
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x719df930aec4fe1202e1356720c74f3a830c726b'
  is: 597098
  says: the pool holds 0.60 USDT
  for:
  - notes
- id: usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x719df930aec4fe1202e1356720c74f3a830c726b'
  is: 1000000000000000000
  says: the pool holds 1 USDS
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x719df930aec4fe1202e1356720c74f3a830c726b'
  is: 326370385235743
  says: the pool holds 0.00033 WETH
  for:
  - notes
- id: pool-lp
  call: '0x719df930aec4fe1202e1356720c74f3a830c726b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x719df930aec4fe1202e1356720c74f3a830c726b'
  is: 4554379600000000512
  says: the pool itself holds those LP tokens for the depositor
  for:
  - whose
- id: lp-code
  code: '0xe60e3990108dcbbc3c276b05439326186bbff3df'
  is: empty
  says: the sole LP is an account with no code
  for:
  - notes
- id: lp-nonce
  nonce: '0xe60e3990108dcbbc3c276b05439326186bbff3df'
  is: 580
  says: and a live key (580 transactions)
  for:
  - notes
- id: "who-sends"
  source: "0x719df930aec4fe1202e1356720c74f3a830c726b"
  file: "contracts/variants/BladeApproximateExchange.sol"
  line: 102
  has: "function deposit("
  says: "deposit doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-719df930-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BladeApproximateExchange: the pool signer can never be replaced, so trading stops if it takes
    code; the only LP 0xe60e...f3df owns the whole 4.55 LP supply and can unlock and burnToWithdraw with no signature:
    a migration notice, liveness, users. The PQ-19 triage entry on this address is a separate issue (the LP token''s
    permit). Re-rated MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s objection (whose) was applied; a second
    round agreed.'
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 23 checks re-ran ok; swaps, deposits and one-asset exits stop, but burnToWithdraw and unlockDeposit pay with no signature, so the pool's funds stay reachable; signer is immutable."
  claims: "6c6a9a4ccd534b5b98f5ae0f03075520a41b7955a5968fa6cbd62041d52fda17"
related: []
---

## What happens

Swaps, deposits and single-asset withdrawals need an ECDSA signature from a signer fixed at deployment. If that signer's account takes real code, they all revert, and burnToWithdraw needs no signature. Traders cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyDigestSignature](https://etherscan.io/address/0x719df930aec4fe1202e1356720c74f3a830c726b#code) reverts unless ECDSA recovers DESIGNATED_SIGNER, an immutable.
- [burnToWithdraw](https://etherscan.io/address/0x719df930aec4fe1202e1356720c74f3a830c726b#code) and unlockDeposit pay out with no signature.

## Reviewer notes

### Mechanism

verifyDigestSignature (BladeSignatureLib.sol 288-309) recovers the EIP-712 digest with ECDSA, then the digest with tx.origin appended, and reverts SignatureValidation unless either equals DESIGNATED_SIGNER (immutable, BladeCommonExchange.sol 47, set in the constructor). It guards swaps (_verifySwapSignature, 574-597), deposits (_depositChecks, _singleDepositChecks) and withdrawSingleAsset (_singleWithdrawChecks). It has no ERC-1271 path. burnToWithdraw (563-572) burns LP tokens for a pro-rata share, and unlockDeposit (356-365) releases a vested deposit, both with no signature. At the block the signer 0x282d...2dc0 has no code and nonce 0; the whole LP supply (4.55) sits in one vested deposit that can be unlocked now. The pool holds about $4 of WETH, USDC, USDT and USDS. Amended text: traders need the key's signature and lose the swap, deposit or one-asset exit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: funds locked: burnToWithdraw and unlockDeposit need no signature, so LPs exit with the signer migrated.
- Ruled out: a rotation path: DESIGNATED_SIGNER is immutable and the pool has no upgrade function; the owner (a Safe) can only set the triage role and take fees.
- Ruled out: an ERC-1271 path for a signer with code: verifyDigestSignature has none (lines 288-309).
- Ruled out: the separate permit/signed-shortcut lead on this address (triage eip-8151-signed-shortcut-lost) is a different issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
