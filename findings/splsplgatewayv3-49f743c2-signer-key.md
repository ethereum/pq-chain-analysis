---
id: splsplgatewayv3-49f743c2-signer-key
format: 2
title: "Game sale sets its referral cut on one forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "Forging it only gives a buyer a discount; the owner can swap the signer or stop the sale."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6"
  name: "SPLSPLGatewayV3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0df49ec6f01db7f287df8312d2fd05fe1f0a6c2e"
value:
  usd: 11729
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a sale contract that checks its terms with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6"
  file: "contracts2/SPLSPLGatewayV3.sol"
  line: 284
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for:
  - action
  - what
  - evidence-1
  - justification
- id: "match"
  source: "0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6"
  file: "contracts2/SPLSPLGatewayV3.sol"
  line: 285
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - what
  - evidence-1
- id: "setter"
  source: "0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6"
  file: "contracts2/SPLSPLGatewayV3.sol"
  line: 102
  has: "function setValidater"
  says: "setValidater changes the signer"
  for:
  - evidence-2
  - justification
- id: "signer"
  call: "0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6"
  fn: "validater()(address)"
  is: "0xaf1d50904a05ebe26ecb17333161be2971eb4a69"
  says: "The signer it keeps in storage is 0xaf1d50904a05ebe26ecb17333161be2971eb4a69 at the block"
  for:
  - what
- id: "no-1271"
  bytecode: "0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for:
  - notes
- id: "not-paused"
  call: "0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6"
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
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: buy (SPLSPLGatewayV3.sol 137) caps the shares at the payment, validateSig recovers the stored signer (284-285), the sale is not paused, and setValidater is the owner's"
  claims: "b7eae73a32b90727edf57795eb68757a8ac7a84fd47e410788eeb2b5aa760d29"
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: buy (SPLSPLGatewayV3.sol 137) caps the shares at the payment, validateSig recovers the stored signer (284-285), the sale is not paused, and setValidater is the owner's"
  claims: "b703046fcbf76e956fd2f90dc920187bcbc9a374b63b2f68c84c430a4602eb94"
related:
- splsplgatewayv3-49f743c2-rotate-signer-before-migrating
---

## What happens

This contract sells game items for ETH and sends part of the price to a referrer. The share comes from terms signed with ECDSA by one stored key. A quantum attacker who derives that key can sign itself the largest share on its own purchases. The ETH held here isn't exposed.

## Evidence

- [validateSig](https://etherscan.io/address/0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6#code) recovers the terms' signer with ECDSA and requires the stored key.
- The owner can [change the key](https://etherscan.io/address/0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6#code), which still signs with ECDSA.

## Reviewer notes

### Mechanism

buy (SPLSPLGatewayV3.sol 137) requires the referral, cash-back and guild shares to stay within 100 % of msg.value, checks validateSig (282) and sends the referral share to the referrer. So a forged signature returns at most the buyer's own payment. The sale is not paused at the block. withdrawEther is the owner's. Rated LOW (exposure rubric): nothing the contract holds can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 6,682 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x0df49ec6f01db7f287df8312d2fd05fe1f0a6c2e
- Sourcify for 0x49f743c2d3ba45fadf2768ba30844d0ecd548bc6: verified, name SPLSPLGatewayV3
- value at block 26,700,000: 7.52 ETH + 1 priced token = $11,729
- Ruled out: a share above the payment: the sum is capped.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; LOW kept.
