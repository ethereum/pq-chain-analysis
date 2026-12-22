---
id: mcpayment-e317a4f1-entry-by-own-signature-only
format: 2
title: Payment requests signed from accounts with real code can no longer be paid
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an issuer's signing account takes real code; the issuer can sign with another key.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe317a4f1450116b2fd381446deab41c882d6136d'
  name: MCPayment
  code: verified
  code_url: https://etherscan.io/address/0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2#code
  proxy_of: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe76bef620174ca8b923411605a59f542dcdf03fe'
value:
  usd: 5939
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell issuers to sign payment requests from an account without real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: rec
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: contracts/payment/MCPayment.sol
  line: 471
  has: (address recovered, ECDSA.RecoverError err, ) = hashTypedData.tryRecover(signature);
  says: the payment request's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inv
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: contracts/payment/MCPayment.sol
  lines:
  - 328
  - 331
  has: revert InvalidSignature();
  says: a recovery error reverts the payment
  for:
  - evidence-1
  - what
- id: zero
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: when ecrecover returns no address, tryRecover reports InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payid
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: contracts/payment/MCPayment.sol
  line: 198
  has: bytes32 paymentId = keccak256(abi.encode(signer, paymentData.nonce));
  says: the recovered address only names the payment; it is compared with no stored key
  for:
  - action
  - justification
  - what
- id: issuer
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: contracts/payment/MCPayment.sol
  line: 299
  has: Issuer address that signed the payment
  says: the signer of a payment request is the issuer
  for:
  - action
  - what
- id: credit
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: contracts/payment/MCPayment.sol
  line: 226
  has: $.balance[paymentData.recipient] += issuerPart;
  says: native payments are credited to the recipient named in the request
  for:
  - what
- id: erc20
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: contracts/payment/MCPayment.sol
  lines:
  - 458
  - 460
  has: token.safeTransfer(paymentData.recipient, issuerPart);
  says: token payments forward the issuer's part to the recipient; the owner's part stays
  for:
  - what
  - whose
- id: ownerwd
  source: '0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2'
  file: contracts/payment/MCPayment.sol
  lines:
  - 414
  - 421
  has: IERC20(token).safeTransfer(owner(), amount);
  says: the owner withdraws the contract's whole token balance
  for:
  - evidence-2
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe317a4f1450116b2fd381446deab41c882d6136d'
  is: '2090240000'
  says: the contract holds 2,090.24 USDC
  for:
  - evidence-2
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe317a4f1450116b2fd381446deab41c882d6136d'
  is: '3853313750'
  says: the contract holds 3,853.31 USDT
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe317a4f1450116b2fd381446deab41c882d6136d'
  is: '0'
  says: the contract holds no ETH, so no recipient balance is waiting
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-e317a4f1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-21). The MCPayment proxy pays only on an issuer''s
    ECDSA-signed request; a recovery that returns no address reverts InvalidSignature, with no ERC-1271 path, and
    the signer is never compared with a stored key, so an issuer can sign with another key. It holds 2,090.24 USDC
    and 3,853.31 USDT that the owner (live, no code) withdraws, so whose is operator. The payer''s permit fallback
    is the token''s check. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay/payERC20 revert InvalidSignature when tryRecover fails (MCPayment.sol:328-331, 471; ECDSA.sol:148-150); the signer only names the paymentId (198, 428)"
  claims: "4f4375715caa195de3b04e2acf276b61facc8b834b7b591e7daedb47ee61cc4c"
related: []
---

## What happens

This contract takes a payer's ETH or tokens against a payment request an issuer signs with ECDSA, and records the payment under the signer's address. If the signing account takes real code, its requests no longer verify and cannot be paid; an EIP-7702 delegation keeps working.

## Evidence

- [pay and payERC20](https://etherscan.io/address/0x9fb6e4ea70cc0f8df4a524f2984fb09a67c7a8c2#code) recover the issuer's signature on the request and revert InvalidSignature when no address comes back.
- The [contract](https://etherscan.io/address/0xe317a4f1450116b2fd381446deab41c882d6136d#asset-tokens) holds 2,090 USDC and 3,853 USDT, which ownerERC20Withdraw sends to the owner.

## Reviewer notes

### Mechanism

The proxy runs MCPayment 1.0.7. pay, payERC20 and payERC20Permit recover an EIP-712 signature over the payment request (recipient, amount, expiry, nonce, metadata) with OpenZeppelin ECDSA.tryRecover (line 471) and revert InvalidSignature on any error (lines 328-331, 357-360). The recovered address is compared with nothing: it only names the payment (paymentId = keccak256(signer, nonce), lines 198 and 428) for the double-payment check, the Payment event and isPaymentDone (line 299 calls it the issuer that signed). Funds go to paymentData.recipient: native payments are credited to the recipient's balance (line 226), which issuerWithdraw pays to the caller without a signature (lines 394-396, 475-483); token payments forward the issuer's part straight to the recipient (line 459) and leave the owner's percentage (15 at the block) in the contract, which ownerERC20Withdraw sends to the owner (lines 414-420). Under EIP-8151 ecrecover returns nothing for a signer with real code, tryRecover reports InvalidSignature (ECDSA.sol lines 148-150), and the payment reverts. Because no stored key is checked, an issuer keeps receiving payments by signing with an account that has no real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only check is ECDSA.tryRecover (line 471).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin uses the plain ecrecover builtin (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a signature relied on earlier and checked later: the request is verified in the same call that takes the payment, so nothing another party already acted on is voided.
- Ruled out: a lock of funds already paid: native balances leave by issuerWithdraw, a direct call by the recipient, and token payments go straight to the recipient.
- Ruled out: the payer's own permit in payERC20Permit: a failing token permit falls back to an existing allowance (lines 288-292), so a payer with real code approves directly; that permit is the token's, not this contract's.
- Ruled out: the implementation 0x9fb6e4ea run alone: it is not used on its own; this card is about the initialized proxy (owner 0xae15d2023a76174a940cbb2b7f44012c728b9d74, an account without code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
