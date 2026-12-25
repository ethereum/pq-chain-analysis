---
id: paygatewayv1-b0fc0799-signer-key
format: 2
title: "Payment gateway pays refunds on one backend key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays refunds at will; the owner can upgrade the gateway."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb0fc079917fd0334576e96c0742417786be8326e"
  name: "PayGatewayV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb0fc079917fd0334576e96c0742417786be8326e#code
  proxy_of: "0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a4a40c142312994e48b3c77c54180e123e41413"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the gateway to check a post-quantum backend signature."
evidence_level: source
checks:
- id: "ecdsa-pay"
  source: "0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  file: "contracts/KunstifyPayGateWayV1.sol"
  line: 161
  has: "if (signedHash.recover(signature) != backendSigner) revert InvalidSignature();"
  says: "the payment signature must recover with ECDSA to the stored backendSigner"
  for: [evidence-1, what, justification, action]
- id: "ecdsa-refund"
  source: "0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  file: "contracts/KunstifyPayGateWayV1.sol"
  line: 153
  has: "if (signedHash.recover(signature) != backendSigner) revert InvalidSignature();"
  says: "the refund signature must recover with ECDSA to the stored backendSigner"
  for: [evidence-1, what, justification, action]
- id: "pay-check"
  source: "0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  file: "contracts/KunstifyPayGateWayV1.sol"
  line: 84
  has: "_verifyPaymentSignature(sessionId, msg.sender, merchant, amount, feeInBps, token, chainId, signature);"
  says: "pay checks the backend signature before moving funds"
  for: [evidence-1, what]
- id: "refund-check"
  source: "0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  file: "contracts/KunstifyPayGateWayV1.sol"
  line: 127
  has: "_verifyRefundSignature(merchantId, amount, token, receiver, signature);"
  says: "refund checks the backend signature before paying out"
  for: [evidence-1, what]
- id: "rotate"
  source: "0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  file: "contracts/KunstifyPayGateWayV1.sol"
  lines: [191, 195]
  has: "function setBackendSigner(address _signer) external onlyOwner {"
  says: "the owner can replace the backend signer"
  for: [evidence-2, what]
- id: "signer"
  call: "0xb0fc079917fd0334576e96c0742417786be8326e"
  fn: "backendSigner()(address)"
  is: "0x016d7d0f1308c8691faf9b478d62c954c83d5b02"
  says: "the backend signer is set at the block"
  for: [what]
- id: "owner"
  call: "0xb0fc079917fd0334576e96c0742417786be8326e"
  fn: "owner()(address)"
  is: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  says: "the owner at the block"
  for: [evidence-2, what]
- id: "paused"
  call: "0xb0fc079917fd0334576e96c0742417786be8326e"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused"
  for: [evidence-2]
- id: "do-upgrade"
  call: "0xb0fc079917fd0334576e96c0742417786be8326e"
  data: "0x3659cfe6000000000000000000000000259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  from: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  is: "0x"
  says: "an upgrade passes when 0x6a4a…1413 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xb0fc079917fd0334576e96c0742417786be8326e"
  data: "0x3659cfe6000000000000000000000000259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund (123-127) pays any receiver any amount on backendSigner's ECDSA signature (153); the gateway is unpaused; the owner's upgrade passes and another account's reverts"
  claims: "8e3b0c21c5809ab4cadb4d375b9fffd9eab7b098d990606a2a46b968b04cd2f5"
related:
- paygatewayv1-b0fc0799-rotate-signer-before-migrating
---

## What happens

This gateway takes payments and pays refunds on requests that one stored backend key signed with ECDSA. A quantum attacker who derives that key can sign refunds of what the gateway holds to itself.

## Evidence

- [pay and refund](https://etherscan.io/address/0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34#code) revert unless ECDSA recovers the stored backendSigner.
- [setBackendSigner](https://etherscan.io/address/0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34#code) lets the owner, an account without code, replace the signer; the gateway is not paused.

## Reviewer notes

### Mechanism

pay (PayGatewayV1 78) and refund (123) run when not paused and call _checkSigner: ECDSA.recover of the EIP-191 hash must equal backendSigner (153, 161). setBackendSigner and the upgrade are the owner's. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 708 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x6a4a40c142312994e48b3c77c54180e123e41413
- the verified source of 0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34 can upgrade: _authorizeUpgrade in PayGatewayV1 does not always revert
- Sourcify for 0xb0fc079917fd0334576e96c0742417786be8326e: verified, name ERC1967Proxy
- Sourcify for 0x259a4e0d7da4dbb96ebf1f77fdd46ed1c89f8a34: verified, name PayGatewayV1
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second check on a refund: the backend's signature decides.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
