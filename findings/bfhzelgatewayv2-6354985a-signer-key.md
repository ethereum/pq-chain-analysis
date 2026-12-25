---
id: bfhzelgatewayv2-6354985a-signer-key
format: 2
title: "ZEL sale accepts referral splits signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged key lets a buyer send part of its own payment to a second address; nothing held can be taken."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  name: "BFHZELGatewayV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6354985a51173b200ef0275345ff4e741ea376b4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x335944b36b02401fb35ca3aa64cc9468e5eb3742"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Retire the sale, or move to one that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  file: "BFHZELGatewayV2.sol"
  line: 536
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  file: "BFHZELGatewayV2.sol"
  line: 537
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  file: "BFHZELGatewayV2.sol"
  line: 387
  has: "function setValidater"
  says: "setValidater changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  fn: "validater()(address)"
  is: "0xa3833d8bf7f7b7166c07f3309f70459477a1a746"
  says: "The signer it keeps in storage is 0xa3833d8bf7f7b7166c07f3309f70459477a1a746 at the block"
  for:
  - what
- id: "owner-now"
  call: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  fn: "owner()(address)"
  is: "0x335944b36b02401fb35ca3aa64cc9468e5eb3742"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "buy-sig"
  source: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  file: "BFHZELGatewayV2.sol"
  line: 428
  has: "require(validateSig(encodeData(_user, _referrer, _referralBasisPoint), _signature), \"Invalid signature\");"
  says: "buy accepts a referrer and its share only with the validator's signature over them"
  for:
  - what
  - evidence-1
  - justification
- id: "referral-pay"
  source: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  file: "BFHZELGatewayV2.sol"
  line: 519
  has: "uint256 referralValue = msg.value.mul(_referralBasisPoint).div(BASE);"
  says: "the referral is paid out of the buyer's own payment"
  for:
  - what
  - justification
- id: "eth-held"
  call: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  fn: "ethBackBasisPoint()(uint256)"
  is: 5000
  says: "the ETH-back share is 50%, so a referral can take up to the other 50%"
  for:
  - notes
- id: "not-paused"
  call: "0x6354985a51173b200ef0275345ff4e741ea376b4"
  fn: "paused()(bool)"
  is: false
  says: "the sale is not paused at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy (line 428) checks the validator's ECDSA signature over buyer, referrer and share; the referral is a slice of msg.value (line 519) and the contract holds 0 ETH"
  claims: "6f2a820979bc1edd77d8938b494cd0cef36e74840f9f202a8cde3b8e00875254"
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy (line 428) checks the validator's ECDSA signature over buyer, referrer and share; the referral is a slice of msg.value (line 519) and the contract holds 0 ETH"
  claims: "731d95860056c8f64ef38722c0b275a65b0cabbec1d86379bba471aa8536b7f0"
related:
- bfhzelgatewayv2-6354985a-rotate-signer-before-migrating
---

## What happens

This contract sells ZEL for ETH. One stored key signs each purchase's referrer and referral share with ECDSA, and the share is paid from the buyer's own payment. A quantum attacker who derives the key can buy with any share to a second address of its own, cutting what the seller keeps.

## Evidence

- [validateSig](https://etherscan.io/address/0x6354985a51173b200ef0275345ff4e741ea376b4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setValidater](https://etherscan.io/address/0x6354985a51173b200ef0275345ff4e741ea376b4#code) changes the signer.

## Reviewer notes

### Mechanism

validateSig (BFHZELGatewayV2.sol, line 534) recovers a signer on line 536 and tests it on line 537 against the signer it keeps in storage (validater() returns 0xa3833d8bf7f7b7166c07f3309f70459477a1a746). Neither isValidSignature selector is in the code, so that account is never asked. setValidater (BFHZELGatewayV2.sol, line 387) writes it. buy (line 428) and buyZEL (line 457) check the signature over buyer, referrer and share; the referral and the ETH back are slices of msg.value (lines 509-521), and the contract keeps no balance (withdrawEther is for withdrawers only). It is not paused at the block, but nothing has called it since 2020. Rated LOW (exposure rubric, step 1): a forged key only shifts a buyer's own payment, and nothing the contract holds can be taken; it was MEDIUM as a release of pooled tokens, which the code does not do.

### Checks

- eth_getCode at block 26,700,000: 7,287 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x335944b36b02401fb35ca3aa64cc9468e5eb3742
- Sourcify for 0x6354985a51173b200ef0275345ff4e741ea376b4: verified, name BFHZELGatewayV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Value: 0 ETH at the block; the Sold events stop in block 10,887,683 (Xatu logs), so the sale is unused.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader and rewritten: the contract is a sale whose signature sets a referral split, not a gateway that releases tokens; re-rated LOW (step 1).
