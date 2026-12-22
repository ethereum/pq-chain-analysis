---
id: e-order-01f26d6c-fixed-signer
format: 2
title: Order payments stop if the fixed quote signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer's account takes real code; buyers who submit its quotes cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  name: E_order
  code: verified
  code_url: https://etherscan.io/address/0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the quote signer's account free of real code, or deploy a new contract with a new signer before it
  migrates.
evidence_level: source
checks:
- id: check-signer
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  lines:
  - 59
  - 60
  has: 'require(signer == service, "order: signer invalid signature");'
  says: check recovers the signer with ECDSA and requires it to equal service
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  line: 17
  has: address immutable private service;
  says: service is an immutable, so no function can change it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: service-set
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  line: 13
  has: service=0x9fAf461C1720A875Be2A5909e2Ea405660A9d6A2;
  says: the constructor fixes the service key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-set
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  line: 12
  has: owner=0x2e5DF740448e2a83d1C54aC3b4201AC72B4d793d;
  says: the constructor fixes the owner that receives payments
  for:
  - evidence-2
- id: eorder-check
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  lines:
  - 29
  - 32
  has: check(order,amount,deadline,v,r,s);
  says: eorder, the ETH payment, runs check
  for:
  - what
- id: uorder-check
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  lines:
  - 45
  - 47
  has: check(order,amount,deadline,v,r,s);
  says: uorder, the USDC payment, runs check
  for:
  - what
- id: eth-to-owner
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  line: 38
  has: payable(owner).transfer(address(this).balance);
  says: eorder sends the contract's whole ETH balance to owner
  for:
  - evidence-2
- id: usdc-to-owner
  source: '0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021'
  file: contracts/E_order.sol
  line: 48
  has: IERC20(usdc).transferFrom(msg.sender,owner,amount);
  says: uorder pulls USDC from the caller straight to owner
  for:
  - evidence-2
- id: service-eoa
  code: '0x9faf461c1720a875be2a5909e2ea405660a9d6a2'
  is: empty
  says: the service key's account holds no code at the block
  for:
  - action
- id: service-nonce
  nonce: '0x9faf461c1720a875be2a5909e2ea405660a9d6a2'
  is: 16
  says: the service key has sent 16 transactions, so it is live
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01f26d6c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: E_order: eorder and uorder pay for an order only when the service''s EIP-712 quote (with deadline)
    recovers to the immutable service key; no setter, no ERC-1271 path; payments go straight to the fixed owner.
    PQ-17, INFORMATIONAL, liveness, unfixed: third-party: buyers submit the service''s quotes and cannot make its
    key vouch (#3442, #3437). The service account has no code and 16 transactions. Author and refuter agree; no
    corrections.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check() compares ECDSA.recover of the EIP-712 quote with immutable service; eorder/uorder call it; no setter or 1271; checks ok: PQ-17 third-party"
  claims: "d01329cba67fb8b90366fab069963260852a27960b8bedafffa2f515ff69b18f"
related: []
---

## What happens

This contract takes payment for an order, in ETH or USDC, only with a quote signed by one service key fixed at deployment. No function can replace that key; if its account takes real code, every order payment reverts, and buyers holding its quotes cannot make it vouch.

## Evidence

- [check](https://etherscan.io/address/0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021#code) requires the recovered signer to equal `service`, an immutable set in the constructor.
- [eorder and uorder](https://etherscan.io/address/0x01f26d6c935ca96ef4c0729e1abf7b8ef99ca021#code) pass each payment straight to the fixed owner address.

## Reviewer notes

### Mechanism

eorder (lines 29-43) and uorder (lines 45-54) both call check (lines 56-61), which hashes (order, amount, deadline) as EIP-712 typed data under the domain VII_order, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal service. service and owner are immutables (lines 16-17) set in the constructor (lines 12-13) to two addresses that hold no code and have sent transactions at the block (nonces 16 and 15). The contract has no setter and no proxy. eorder takes ETH priced from the Uniswap V2 USDC/WETH pair, refunds the excess to the caller and sends the rest to owner; uorder pulls USDC from the caller to owner. A buyer submits the service's signed quote in a transaction the buyer sends, so the service's account cannot have vouched for it. If the service key's account takes real code, check reverts for every quote and only a new deployment restores ordering; an EIP-7702 delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: check has only ECDSA.recover (lines 56-61) and both paying functions call it.
- Ruled out: a way to replace the key: service is immutable (line 17), the code has no setter and the tool read no proxy slots and no upgrade selector.
- Ruled out: an unset or code-holding key: the service address has no code and nonce 16 at block 26,438,999.
- Ruled out: a break under EIP-8151 with nobody migrating: ECDSA.recover uses the precompile with all gas forwarded (no fixed gas amount).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
