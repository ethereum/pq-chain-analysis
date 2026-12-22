---
id: paygatewayv1-b0fc0799-rotate-signer-before-migrating
format: 2
title: Payment gateway stops if its backend signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer moves to real code, and the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0fc079917fd0334576e96c0742417786be8326e'
  name: PayGatewayV1
  code: verified
  code_url: https://etherscan.io/address/0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34#code
  proxy_of: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6a4a40c142312994e48b3c77c54180e123e41413'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the backend signer with setBackendSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa-pay
  source: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  file: contracts/KunstifyPayGateWayV1.sol
  line: 161
  has: if (signedHash.recover(signature) != backendSigner) revert InvalidSignature();
  says: the payment signature must recover with ECDSA to the stored backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-refund
  source: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  file: contracts/KunstifyPayGateWayV1.sol
  line: 153
  has: if (signedHash.recover(signature) != backendSigner) revert InvalidSignature();
  says: the refund signature must recover with ECDSA to the stored backendSigner
  for:
  - evidence-1
  - what
- id: pay-check
  source: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  file: contracts/KunstifyPayGateWayV1.sol
  line: 84
  has: _verifyPaymentSignature(sessionId, msg.sender, merchant, amount, feeInBps, token, chainId, signature);
  says: pay checks the backend signature before moving funds
  for:
  - evidence-1
  - what
- id: refund-check
  source: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  file: contracts/KunstifyPayGateWayV1.sol
  line: 127
  has: _verifyRefundSignature(merchantId, amount, token, receiver, signature);
  says: refund checks the backend signature before paying out
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  file: contracts/KunstifyPayGateWayV1.sol
  lines:
  - 191
  - 195
  has: function setBackendSigner(address _signer) external onlyOwner {
  says: the owner can replace the backend signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb0fc079917fd0334576e96c0742417786be8326e'
  fn: backendSigner()(address)
  is: '0x016d7d0f1308c8691faf9b478d62c954c83d5b02'
  says: the backend signer is set at the block
  for:
  - what
- id: signer-eoa
  code: '0x016d7d0f1308c8691faf9b478d62c954c83d5b02'
  is: empty
  says: the backend signer has no code at the block
  for:
  - notes
- id: owner
  call: '0xb0fc079917fd0334576e96c0742417786be8326e'
  fn: owner()(address)
  is: '0x6a4a40c142312994e48b3c77c54180e123e41413'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x6a4a40c142312994e48b3c77c54180e123e41413'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x6a4a40c142312994e48b3c77c54180e123e41413'
  min: 55
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0xb0fc079917fd0334576e96c0742417786be8326e'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - evidence-2
- id: no1271
  selector: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - notes
- id: upgrade
  source: '0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34'
  file: contracts/KunstifyPayGateWayV1.sol
  line: 64
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner can upgrade
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0fc079917fd0334576e96c0742417786be8326e'
  is: 0
  says: the gateway holds no ETH at the block
  for:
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
- who: r-b0fc0799, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PayGatewayV1 UUPS proxy (added for implementation 0x259a4e0d): pay and refund each require an
    ECDSA signature from the stored backendSigner (no ERC-1271 path); the live owner, a different account, replaces
    it with setBackendSigner and alone can upgrade. Not paused, holds $0. Re-rated LOW to INFORMATIONAL (migration
    notice). The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: pay and refund require ECDSA from the stored backendSigner, owner-only setBackendSigner, not paused. PQ-17 INFORMATIONAL fits."
  claims: "305af33ff5f7c4f23a4a8e0f10a25e93519a0930c4aba934a757a101c21e4092"
related: []
---

## What happens

This payment gateway accepts a payment or pays a refund only with a signature of its stored backend signer, checked with ECDSA. If that signer's account moves to real code, both stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [pay and refund](https://etherscan.io/address/0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34#code) revert unless ECDSA recovers the stored backendSigner.
- [setBackendSigner](https://etherscan.io/address/0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34#code) lets the owner, an account without code, replace the signer; the gateway is not paused.

## Reviewer notes

### Mechanism

The address is an ERC1967 UUPS proxy running PayGatewayV1. pay (line 78, whenNotPaused) calls _verifyPaymentSignature (line 84), which calls _checkSigner; line 161 reverts unless ECDSA.recover of the EIP-191 hash equals backendSigner. refund (line 123, whenNotPaused) calls _verifyRefundSignature (line 127), whose line 153 makes the same comparison. OpenZeppelin 4.9 ECDSA.recover calls the precompile and has no ERC-1271 branch. setBackendSigner (lines 191-195, onlyOwner) writes a new non-zero signer. At the block: backendSigner is 0x016d7d0f..., an account without code; owner is 0x6a4a40c1..., an account without code that has sent 55 transactions; paused() is false, so both signed paths are live. _authorizeUpgrade (line 64) is onlyOwner, so the same owner can also upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both checks call ECDSA.recover only (lines 153 and 161), and isValidSignature(bytes32,bytes) is absent from the implementation.
- Ruled out: a signature another party holds and relies on later (rated): pay checks the backend signature in the same call that moves the buyer's funds; refund pays from what the gateway holds, which is 0 ETH at the block, and the owner can replace the signer and re-sign.
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: owner and signer the same key: backendSigner and owner are different addresses, so the 2,300-gas exit rule does not apply.
- Ruled out: a closed path: the gateway is not paused and the signer is set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
