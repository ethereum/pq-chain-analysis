---
id: nativebridge-0e4298bd-signer-quorum
format: 2
title: "Native-token bridge pays out on validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pay out the ETH held; the owner can replace validators, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  name: "NativeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "unlock"
  source: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  file: "contracts/NativeBridge.sol"
  lines: [328, 334]
  has: "_verifySignature(payload.txKey, signature, msg.sender)"
  says: "unLockTokenVL requires a validator caller and that caller's own signature of the transfer key"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  source: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  file: "contracts/NativeBridge.sol"
  line: 437
  has: "return ecrecover(ethSignedMessageHash, v, r, s);"
  says: "the signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  file: "contracts/NativeBridge.sol"
  line: 446
  has: "return recoverSigner(txKey, signature) == signer;"
  says: "the recovered address must equal the validator; there is no other branch"
  for:
  - evidence-1
  - what
- id: "execute"
  source: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  file: "contracts/NativeBridge.sol"
  lines: [367, 386]
  has: "payable(recipientAddr).call{value: data.amount}(\"\")"
  says: "at the threshold the stored amount of ETH is sent to the recipient"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  file: "contracts/NativeBridge.sol"
  lines: [198, 205]
  has: "function addValidator(address validator) external onlyOwner {"
  says: "the owner adds a validator"
  for:
  - evidence-2
  - justification
  - action
- id: "remove"
  source: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  file: "contracts/NativeBridge.sol"
  lines: [210, 218]
  has: "function removeValidator(address validator) external onlyOwner {"
  says: "the owner removes a validator"
  for:
  - evidence-2
- id: "recalc"
  source: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  file: "contracts/NativeBridge.sol"
  line: 192
  has: "threshold = (validators.length * 2 + 2) / 3;"
  says: "adding or removing a validator resets the threshold to two thirds of the set, rounded up"
  for:
  - evidence-2
- id: "owner"
  call: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  fn: "owner()(address)"
  args: []
  is: "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "threshold"
  call: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  fn: "threshold()(uint256)"
  args: []
  is: "2"
  says: "two validator signatures release a transfer"
  for:
  - what
- id: "owner-live"
  nonce: "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d"
  min: 20
  says: "the owner account has sent 20 transactions: a live key"
  for:
  - notes
  - what
  - justification
- id: "v0"
  call: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  fn: "validators(uint256)(address)"
  args: ["0"]
  is: "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d"
  says: "the first validator is the owner"
  for:
  - notes
  - what
  - justification
- id: "v1"
  call: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  fn: "validators(uint256)(address)"
  args: ["1"]
  is: "0xbda83db19c92f5cd38095a241a3636ea58ee4b45"
  says: "the second validator"
  for:
  - notes
  - what
  - justification
- id: "v2"
  call: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  fn: "validators(uint256)(address)"
  args: ["2"]
  is: "0x0cf4499912cde9d833a0876653e41ff1a045ff25"
  says: "the third validator"
  for:
  - notes
  - what
  - justification
- id: "v3"
  call: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  fn: "validators(uint256)(address)"
  args: ["3"]
  reverts: true
  says: "there are exactly three validators"
  for:
  - notes
  - what
  - justification
- id: "c0"
  code: "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d"
  is: "empty"
  says: "the first validator has no code at the block"
  for:
  - notes
  - what
  - justification
- id: "c1"
  code: "0xbda83db19c92f5cd38095a241a3636ea58ee4b45"
  is: "empty"
  says: "the second validator has no code at the block"
  for:
  - notes
  - what
  - justification
- id: "c2"
  code: "0x0cf4499912cde9d833a0876653e41ff1a045ff25"
  is: "empty"
  says: "the third validator has no code at the block"
  for:
  - notes
  - what
  - justification
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"]
  is: "0"
  says: "the bridge holds no ETH at the block"
  for:
  - notes
  - what
  - justification
- id: "paused"
  call: "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"
  fn: "paused()(bool)"
  args: []
  is: "false"
  says: "the bridge is not paused"
  for:
  - notes
  - what
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Validators, threshold 2, no pause, 0 ETH, live owner all read at the block; MEDIUM matches step 3 (new deployment)."
  claims: "5b3cb14413805423e4c88d234b1d36a9aed6a2af36dd24281dc4cf8ec53f8dc1"
related:
- nativebridge-0e4298bd-rotate-signer-before-migrating
---

## What happens

This bridge pays out ETH when enough of its validators have each sent their own ECDSA signature of the transfer. A quantum attacker who derives those validators' keys can pay itself what the bridge holds. It holds no ETH at the block.

## Evidence

- [unLockTokenVL](https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code) requires the calling validator's ECDSA signature and pays out at the threshold.
- The [owner](https://etherscan.io/address/0x2f7e48cac0e3ab2ae287847a5499beb077165d9d) can remove and add validators; the threshold is then reset to two thirds.

## Reviewer notes

### Mechanism

unLockTokenVL (lines 324-370) requires msg.sender to be a validator and _verifySignature(txKey, signature, msg.sender): recoverSigner (409-438) runs ecrecover on the personal-sign hash of txKey and the result must equal the caller (line 446). When signatureCount reaches threshold, _execute (372-407) sends the stored amount of ETH to the recipient. distributeFee (468-509) pays fees only to recovered addresses that are validators. addValidator and removeValidator (198-223, onlyOwner) change the set and reset threshold to (2n+2)/3. At the block: validators 0x2f7e…5d9d (also the owner), 0xbda8…4b45 and 0x0cf4…ff25, all without code; threshold 2; not paused; 0 ETH. The owner can also move ETH out with withdraw or rescueTokenVL, and tokens with rescueTokenCCIP, without any validator signature. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 18,904 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x2f7e48cac0e3ab2ae287847a5499beb077165d9d
- Sourcify for 0x0e4298bd81dd9d1779adb40fa140a987f645a5b2: verified, name NativeBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the validators, the threshold, the pause flag, the ETH held and the owner read at the block; MEDIUM kept (exposure rubric, step 3: validators can only be other ECDSA keys, so the fix is a new deployment).