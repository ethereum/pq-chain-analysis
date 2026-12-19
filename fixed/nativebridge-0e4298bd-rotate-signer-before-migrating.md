---
id: nativebridge-0e4298bd-rotate-signer-before-migrating
format: 2
title: Bridge validators must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the owner can replace that validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  name: NativeBridge
  code: verified
  code_url: https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2f7e48cac0e3ab2ae287847a5499beb077165d9d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator's key with removeValidator and addValidator before that validator's account moves to
  real code.
evidence_level: source
checks:
- id: unlock
  source: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  file: contracts/NativeBridge.sol
  lines:
  - 328
  - 334
  has: _verifySignature(payload.txKey, signature, msg.sender)
  says: unLockTokenVL requires a validator caller and that caller's own signature of the transfer key
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  file: contracts/NativeBridge.sol
  line: 437
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  file: contracts/NativeBridge.sol
  line: 446
  has: return recoverSigner(txKey, signature) == signer;
  says: the recovered address must equal the validator; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: execute
  source: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  file: contracts/NativeBridge.sol
  lines:
  - 367
  - 386
  has: 'payable(recipientAddr).call{value: data.amount}("")'
  says: at the threshold the stored amount of ETH is sent to the recipient
  for:
  - evidence-1
  - what
- id: add
  source: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  file: contracts/NativeBridge.sol
  lines:
  - 198
  - 205
  has: function addValidator(address validator) external onlyOwner {
  says: the owner adds a validator
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  file: contracts/NativeBridge.sol
  lines:
  - 210
  - 218
  has: function removeValidator(address validator) external onlyOwner {
  says: the owner removes a validator
  for:
  - action
  - evidence-2
  - justification
- id: recalc
  source: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  file: contracts/NativeBridge.sol
  line: 192
  has: threshold = (validators.length * 2 + 2) / 3;
  says: adding or removing a validator resets the threshold to two thirds of the set, rounded up
  for:
  - evidence-2
- id: owner
  call: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  fn: owner()(address)
  args: []
  is: '0x2f7e48cac0e3ab2ae287847a5499beb077165d9d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x2f7e48cac0e3ab2ae287847a5499beb077165d9d'
  min: 20
  says: 'the owner account has sent 20 transactions: a live key'
  for:
  - action
  - justification
- id: threshold
  call: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  fn: threshold()(uint256)
  args: []
  is: '2'
  says: two validator signatures release a transfer
  for:
  - what
- id: v0
  call: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  fn: validators(uint256)(address)
  args:
  - '0'
  is: '0x2f7e48cac0e3ab2ae287847a5499beb077165d9d'
  says: the first validator is the owner
  for:
  - what
- id: v1
  call: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  fn: validators(uint256)(address)
  args:
  - '1'
  is: '0xbda83db19c92f5cd38095a241a3636ea58ee4b45'
  says: the second validator
  for:
  - what
- id: v2
  call: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  fn: validators(uint256)(address)
  args:
  - '2'
  is: '0x0cf4499912cde9d833a0876653e41ff1a045ff25'
  says: the third validator
  for:
  - what
- id: v3
  call: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  fn: validators(uint256)(address)
  args:
  - '3'
  reverts: true
  says: there are exactly three validators
  for:
  - what
- id: c0
  code: '0x2f7e48cac0e3ab2ae287847a5499beb077165d9d'
  is: empty
  says: the first validator has no code at the block
  for:
  - action
  - justification
- id: c1
  code: '0xbda83db19c92f5cd38095a241a3636ea58ee4b45'
  is: empty
  says: the second validator has no code at the block
  for:
  - action
  - justification
- id: c2
  code: '0x0cf4499912cde9d833a0876653e41ff1a045ff25'
  is: empty
  says: the third validator has no code at the block
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  is: '0'
  says: the bridge holds no ETH at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  is: '8000'
  says: the bridge holds 0.008 USDC
  for:
  - what
- id: paused
  call: '0x0e4298bd81dd9d1779adb40fa140a987f645a5b2'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the bridge is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0e4298bd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NativeBridge pays a transfer only when 2 of its 3 validators each submit their own ECDSA signature,
    which must recover to the caller (no ERC-1271 path); the live owner (20 transactions) replaces a validator with
    removeValidator and addValidator. Not paused; holds no ETH and 0.008 USDC. Re-rated LOW to INFORMATIONAL, PQ-17.
    Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unLockTokenVL needs the caller's own ecrecover signature (NativeBridge.sol:328-334,437,446); the owner, a live key, replaces validators via add/removeValidator (198-223)"
  claims: "23cec9e14d7c059470ac01080e269371af85bf1d46de240f99c6c995c2d35901"
related: []
---

## What happens

This bridge pays out ETH when 2 of its 3 validators each submit their own ECDSA signature of the transfer. A validator whose account moves to real code no longer counts; an EIP-7702 delegation keeps working. At the block it holds no ETH and 0.008 USDC, and it is not paused.

## Evidence

- [unLockTokenVL](https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code) requires the calling validator's ECDSA signature and pays out at the threshold.
- The [owner](https://etherscan.io/address/0x2f7e48cac0e3ab2ae287847a5499beb077165d9d) can remove and add validators; the threshold is then reset to two thirds.

## Reviewer notes

### Mechanism

unLockTokenVL (lines 324-370) requires msg.sender to be a validator and _verifySignature(txKey, signature, msg.sender): recoverSigner (409-438) runs ecrecover on the personal-sign hash of txKey and the result must equal the caller (line 446). When signatureCount reaches threshold, _execute (372-407) sends the stored amount of ETH to the recipient. distributeFee (468-509) pays fees only to recovered addresses that are validators. addValidator and removeValidator (198-223, onlyOwner) change the set and reset threshold to (2n+2)/3. At the block: validators 0x2f7e…5d9d (also the owner), 0xbda8…4b45 and 0x0cf4…ff25, all without code; threshold 2; not paused; 0 ETH. The owner can also move ETH out with withdraw or rescueTokenVL, and tokens with rescueTokenCCIP, without any validator signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: _verifySignature only compares the ecrecover result with the caller (line 446).
- Ruled out: a fixed gas amount: recoverSigner uses Solidity's ecrecover, which forwards the available gas (line 437).
- Ruled out: a direct path for the payout without a signature: unLockTokenVL always checks the signature (lines 331-334); only the owner's withdraw and rescue functions move funds without one.
- Ruled out: the owner losing control if it migrates: onlyOwner checks msg.sender, so the owner can still replace validators from an account with real code.
- Ruled out: the third validator 0x0cf4…ff25 has sent no transaction (nonce 0); it is presumed live and is not needed for the threshold of 2.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
