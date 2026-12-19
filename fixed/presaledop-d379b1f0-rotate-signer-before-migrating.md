---
id: presaledop-d379b1f0-rotate-signer-before-migrating
format: 2
title: Signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is recovered with ECDSA; the owner can replace it with changeSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  name: PreSaleDop
  code: verified
  code_url: https://etherscan.io/address/0xd379b1f07fa72a2a052fadfd31f678506a429a58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d0cf00f85015567084e79a76a65d6f5e912b8d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace signerWallet with changeSigner before it takes real code; createNewRound and updateRound are onlyOwner
  too.
evidence_level: source
checks:
- id: name
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 17
  has: contract PreSaleDop is
  says: the contract's declared name
  for:
  - name
- id: eth-hdr
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 418
  has: function purchaseWithEth(
  says: purchaseWithEth is declared here
  for:
  - what
- id: eth-call
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 432
  has: _verifyCode(code, deadline, v, r, s);
  says: purchaseWithEth calls _verifyCode
  for:
  - what
- id: usdt-hdr
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 476
  has: function purchaseWithUsdt(
  says: purchaseWithUsdt is declared here
  for:
  - what
- id: usdt-call
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 490
  has: _verifyCode(code, deadline, v, r, s);
  says: purchaseWithUsdt calls _verifyCode
  for:
  - what
- id: vc-hdr
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 579
  has: function _verifyCode(
  says: _verifyCode is declared here
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 591
  has: signerWallet !=
  says: signerWallet is compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 592
  has: ECDSA.recover(
  says: the recovered address comes from ECDSA.recover
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 599
  has: revert InvalidSignature();
  says: a mismatch reverts
  for:
  - evidence-1
  - what
- id: chg
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 334
  has: function changeSigner(
  says: changeSigner is declared here
  for:
  - action
  - evidence-2
  - justification
  - what
- id: chg-guard
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 336
  has: onlyOwner
  says: changeSigner carries the onlyOwner guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: chg-sets
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 342
  has: signerWallet = newSigner;
  says: changeSigner assigns the stored signer
  for:
  - action
- id: buy-src
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 189
  has: if (!buyEnable) {
  says: canBuy reverts when buyEnable is false
  for:
  - what
- id: end-src
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 463
  has: if (block.timestamp >= dataRound.endTime) {
  says: a round whose endTime is not after the block time reverts
  for:
  - what
- id: signer
  call: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  fn: signerWallet()(address)
  is: '0x3b0c9401816142a2af1064a2975825fe98925fd3'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x3b0c9401816142a2af1064a2975825fe98925fd3'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x3b0c9401816142a2af1064a2975825fe98925fd3'
  is: 0
  says: the signer account nonce reads 0
  for:
  - what
- id: owner
  call: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  fn: owner()(address)
  is: '0x9d0cf00f85015567084e79a76a65d6f5e912b8d2'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x9d0cf00f85015567084e79a76a65d6f5e912b8d2'
  is: empty
  says: the owner account holds no code at the block
  for:
  - evidence-2
- id: buy
  call: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  fn: buyEnable()(bool)
  is: true
  says: buyEnable reads true
  for:
  - what
- id: r1
  call: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  fn: rounds(uint8)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - '1693448040'
  - '1693534380'
  - '10000000000000000'
  says: round 1 start, end and price
  for:
  - what
- id: r2
  call: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  fn: rounds(uint8)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - '1693654980'
  - '1693827840'
  - '15000000000000000'
  says: round 2 start, end and price
  for:
  - what
- id: r3
  call: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  fn: rounds(uint8)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - '1693897200'
  - '1694329200'
  - '200000000000000000'
  says: round 3 start, end and price
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp
  for:
  - what
- id: ri-src
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 79
  has: uint8 private _roundIndex;
  says: _roundIndex is declared here
  for:
  - what
- id: ri-slot
  storage: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  slot: '0x0'
  is: '0x0000000000000000000001039d0cf00f85015567084e79a76a65d6f5e912b8d2'
  says: slot 0 holds owner in its low 20 bytes, then _roundIndex (03) and buyEnable (01)
  for:
  - what
- id: cnr-hdr
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 239
  has: function createNewRound(
  says: createNewRound is declared here
  for:
  - action
- id: cnr-guard
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 243
  has: onlyOwner
  says: createNewRound carries the onlyOwner guard
  for:
  - action
- id: upd-hdr
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 284
  has: function updateRound(
  says: updateRound is declared here
  for:
  - action
- id: upd-guard
  source: '0xd379b1f07fa72a2a052fadfd31f678506a429a58'
  file: contracts/PreSaleDop.sol
  line: 289
  has: onlyOwner
  says: updateRound carries the onlyOwner guard
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd379b1f0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is recovered with ECDSA; the owner can replace it with changeSigner
    first.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: _verifyCode compares signerWallet with ECDSA.recover (lines 591-599), changeSigner is onlyOwner and sets signerWallet (334-342), signer has no code, nonce 0."
  claims: "6075f1c77b81196a37fe6b7f63f808536d5feb4d89d364e4cf2e36c40e9f9179"
related: []
---

## What happens

Both purchase functions call _verifyCode, which reverts unless ECDSA.recover gives signerWallet. signerWallet has no code, nonce 0; changeSigner is onlyOwner. buyEnable reads true; block time reads 1794969479; rounds 1-3 end at 1693534380, 1693827840, 1694329200; _roundIndex reads 3.

## Evidence

- [_verifyCode](https://etherscan.io/address/0xd379b1f07fa72a2a052fadfd31f678506a429a58#code) reverts unless the address from ECDSA.recover equals signerWallet.
- [changeSigner](https://etherscan.io/address/0xd379b1f07fa72a2a052fadfd31f678506a429a58#code) is onlyOwner; owner() reads an address with no code.

## Reviewer notes

### Mechanism

eth-call and usdt-call: both purchase functions call _verifyCode; vc-hdr, cmp, recover, revert: it compares signerWallet with the ECDSA.recover result and reverts otherwise. chg and chg-guard: changeSigner is onlyOwner; owner and owner-code read the owner. cnr-hdr, cnr-guard, upd-hdr, upd-guard: createNewRound and updateRound are onlyOwner. Other guards read at the block: buy (buyEnable), r1 to r3 (round end times, compared with now at end-src), ri-src and ri-slot (_roundIndex).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-code and signer-nonce read the current signer: no code, nonce 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
