---
id: bladeapproximateexchange-989e8f54-fixed-signer
format: 2
title: Blade pool stops swaps and deposits once its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the swap, deposit or one-asset exit and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  name: BladeApproximateExchange
  code: verified
  code_url: https://etherscan.io/address/0x989e8f547fbca65f4fb0af41e50e4058e6c68166#code
  copies: 2
  family: '29a62d15ef4c6787853ea55195cdf51b'
  upgradeable: 'no'
  admin: '0xa372e7f8ba1f0377667c8c52fea2bc3e271a0e68'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the quote signer a plain account, or redeploy with a new signer first; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: immutable
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/base/BladeCommonExchange.sol
  line: 47
  has: address immutable public DESIGNATED_SIGNER;
  says: the signer is immutable
  for:
  - action
  - justification
  - what
- id: ctor
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/base/BladeCommonExchange.sol
  line: 109
  has: DESIGNATED_SIGNER = theSigner;
  says: the constructor sets the signer
  for:
  - justification
- id: verify
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/base/BladeCommonExchange.sol
  line: 139
  has: BladeSignatureLib.verifyDigestSignature(digest, sig, DESIGNATED_SIGNER);
  says: signatures are checked against the fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/libraries/BladeSignatureLib.sol
  lines:
  - 295
  - 306
  has: address signer = ECDSA.recover(digest, sig.v, sig.r, sig.s);
  says: the library recovers with ECDSA and reverts on mismatch
  for:
  - evidence-1
  - what
- id: dep-sig
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/base/BladeCommonExchange.sol
  line: 460
  has: _verifyDigestSignature(digest, sig);
  says: deposits need the signature
  for:
  - what
- id: wd-sig
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/base/BladeCommonExchange.sol
  line: 531
  has: _verifyDigestSignature(digest, sig);
  says: single-asset withdrawals need the signature
  for:
  - what
- id: swap-sig
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/base/BladeCommonExchange.sol
  line: 596
  has: _verifyDigestSignature(digest, sig);
  says: swaps need the signature
  for:
  - what
- id: signer
  call: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  says: the signer at the block
  for:
  - action
- id: signer-eoa
  code: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  is: empty
  says: the signer has no code
  for:
  - action
  - what
- id: supply
  call: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist
  for:
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  is: '200000'
  says: the pool holds 0.2 USDT
  for:
  - what
- id: "who-sends"
  source: "0x989e8f547fbca65f4fb0af41e50e4058e6c68166"
  file: "contracts/base/BladeCommonExchange.sol"
  line: 269
  has: "IERC20(tokenAt(i)).safeTransferFrom(msg.sender, address(this), transferAmount);"
  says: "transmitAndDeposit acts for its sender: traders send it with the signature"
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
- who: r-989e8f54, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BladeApproximateExchange (a sibling of 0x719df930): the immutable DESIGNATED_SIGNER gates swaps,
    deposits and single-asset withdrawals; the only signature-free exit is pro-rata burnToWithdraw; 0 LP supply,
    0.2 USDT: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyDigestSignature compares ECDSA recoveries to immutable DESIGNATED_SIGNER (lines 47, 109, 139, 295-306), no setter or pause; signer has no code; traders lose, unfixed third-party"
  claims: "831f6e899f5538f2b7a6b770aa4c832883ec5e74b76584e3682527202bbd2e8c"
related: []
---

## What happens

Every swap, deposit and single-asset withdrawal needs a quote signed with ECDSA by a signer fixed when the pool was deployed. Once that signer's account takes real code, these calls revert. Traders cannot make it vouch. The pool has no LP tokens and holds 0.2 USDT at the block.

## Evidence

- [verifyDigestSignature](https://etherscan.io/address/0x989e8f547fbca65f4fb0af41e50e4058e6c68166#code) recovers the quote signature and reverts unless it equals DESIGNATED_SIGNER.

## Reviewer notes

### Mechanism

_verifyDigestSignature (BladeCommonExchange.sol line 139) calls BladeSignatureLib.verifyDigestSignature with the immutable DESIGNATED_SIGNER (line 47, set in the constructor at line 109). The library (lines 288-309) recovers the signature with ECDSA, retries with tx.origin appended to the digest, and reverts SignatureValidation unless either recovery equals the signer. Deposits (line 460), single-asset deposits (line 496), single-asset withdrawals (line 531) and swaps (line 596) all go through it. burnToWithdraw (line 563) needs no signature. totalSupply is 0 at the block, so no LP holds a share. Amended text: traders need the key's signature and lose the swap, deposit or one-asset exit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the library only compares ECDSA recoveries with the signer (lines 295-306).
- Ruled out: a setter for the signer: DESIGNATED_SIGNER is immutable and only the constructor assigns it.
- Ruled out: a direct path for the signer: no function checks msg.sender against DESIGNATED_SIGNER.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
