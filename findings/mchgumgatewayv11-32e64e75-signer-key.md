---
id: mchgumgatewayv11-32e64e75-signer-key
format: 2
title: "MCH GUM sale gateway takes referral terms one ECDSA key signs"
status: confirmed
severity: LOW
justification: "A forged signature only redirects up to 20% of the buyer's own payment; an operator can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  name: "MCHGUMGatewayV11"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32e64e75091d13c64f11db67ea94ac16951629b9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 600
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 601
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 415
  has: "function setValidater"
  says: "setValidater changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "validater()(address)"
  is: "0x35c5fd312ef06b88ae7d2f9928dbebf486d0784d"
  says: "The signer it keeps in storage is 0x35c5fd312ef06b88ae7d2f9928dbebf486d0784d at the block"
  for:
  - what
- id: "owner-now"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "owner()(address)"
  is: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "signer-code"
  code: "0x35c5fd312ef06b88ae7d2f9928dbebf486d0784d"
  is: "empty"
  says: "the signer's account has no code: an ECDSA key controls it"
  for:
  - notes
- id: "bp-cap"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 470
  has: "require(_referralBasisPoint + ethBackBasisPoint + landBasisPoint <= BASE, \"Invalid basis points\");"
  says: "the signed referral share is capped by the eth-back and land shares"
  for:
  - what
  - justification
- id: "ref-from-payment"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 583
  has: "uint256 referralValue = msg.value.mul(_referralBasisPoint).div(BASE);"
  says: "the referral is paid out of the buyer's own payment"
  for:
  - what
  - justification
- id: "ethback-bp"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "ethBackBasisPoint()(uint256)"
  is: "5000"
  says: "the eth-back share is 5,000 of 10,000"
  for:
  - what
  - justification
- id: "land-bp"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "landBasisPoint()(uint256)"
  is: "3000"
  says: "the land share is 3,000 of 10,000, leaving at most 2,000 for a referral"
  for:
  - what
  - justification
- id: "setter-gate"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 415
  has: "function setValidater(address _varidater) public onlyOperator() {"
  says: "only an operator replaces the signer"
  for:
  - evidence-2
  - justification
- id: "unpaused"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for:
  - notes
- id: "owner-operator"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "isOperator(address)(bool)"
  args: ["0xe7af11370c3bab51230d8307454350bdf6d68f4a"]
  is: true
  says: "the owner is an operator"
  for:
  - notes
  - justification
- id: "owner-live"
  nonce: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
  min: 771
  says: "the owner key has sent 771 transactions"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: buy and buyGUM pay a signed referral share, capped at 2,000 of 10,000, out of the buyer's own msg.value (lines 470, 583); nothing held is released"
  claims: "42ce08fb66a2b73f276d0cfd58979199f9cbc88df922af1ecc6fb6ea605c9e86"
related:
- mchgumgatewayv11-32e64e75-rotate-signer-before-migrating
---

## What happens

This gateway sells game items for ETH. A stored key signs each buyer's referral share and land type with ECDSA, and the shares are paid out of the buyer's own payment. A quantum attacker who derives the key can send up to 20% of its own payment back to an address it picks.

## Evidence

- [validateSig](https://etherscan.io/address/0x32e64e75091d13c64f11db67ea94ac16951629b9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setValidater](https://etherscan.io/address/0x32e64e75091d13c64f11db67ea94ac16951629b9#code) changes the signer; only an operator can call it.

## Reviewer notes

### Mechanism

validateSig (MCHGUMGatewayV11.sol, line 598) recovers a signer on line 600 and tests it on line 601 against the signer it keeps in storage (validater() returns 0x35c5fd312ef06b88ae7d2f9928dbebf486d0784d). Neither isValidSignature selector is in the code, so that account is never asked. setValidater (MCHGUMGatewayV11.sol, line 415) writes it. buy and buyGUM pay the referral share and the land share out of msg.value; the shares may not exceed BASE together with the 5,000 eth-back points, and land takes 3,000, so a referral is at most 2,000 of 10,000. Rated LOW (exposure rubric, step 1): nothing the gateway holds can be taken, only part of a buyer's own payment redirected. The path is live at the block: the gateway is not paused, buyGUM has no pause at all, and the signer key has no code. The owner, a key account with transactions, is an operator.

### Checks

- eth_getCode at block 26,700,000: 13,240 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe7af11370c3bab51230d8307454350bdf6d68f4a
- Sourcify for 0x32e64e75091d13c64f11db67ea94ac16951629b9: verified, name MCHGUMGatewayV11
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader; re-rated MEDIUM to LOW (exposure rubric, step 1): the signature sets only the referral and land shares of a purchase paid with the buyer's own ETH, so it releases and mints nothing; title, text and justification corrected.