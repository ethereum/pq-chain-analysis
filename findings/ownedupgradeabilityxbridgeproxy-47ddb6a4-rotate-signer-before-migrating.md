---
id: ownedupgradeabilityxbridgeproxy-47ddb6a4-rotate-signer-before-migrating
format: 2
title: XBridge signers must be replaced before one moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Payouts need all seven signers; one moving to real code stops them until the owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  name: OwnedUpgradeabilityXBridgeProxy
  code: verified
  code_url: https://etherscan.io/address/0x47ddb6a433b76117a98fbeab5320d8b67d468e31#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer with changeAdmin before that signer's account moves to real code.
evidence_level: source
checks:
- id: impl
  call: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  fn: implementation()(address)
  is: '0x354CCA2F55ddE182d36fE34D673430E226a3cB8C'
  says: the proxy runs XBridge at 0x354cca2f at the block
  for:
  - evidence-1
- id: unlockcall
  source: '0x354cca2f55dde182d36fe34d673430e226a3cb8c'
  file: contracts/XBridge4.sol
  lines:
  - 205
  - 206
  has: require(success, "INVALID_RECOVERED_SIGNER");
  says: unlock pays out only after verify accepts the signatures
  for:
  - what
- id: all
  source: '0x354cca2f55dde182d36fe34d673430e226a3cb8c'
  file: contracts/XBridge4.sol
  lines:
  - 363
  - 364
  has: require(sigR.length == len && sigS.length == len && sigV.length == len, "INVALID_NUMBER_OF_SIGNERS");
  says: verify needs one signature per stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x354cca2f55dde182d36fe34d673430e226a3cb8c'
  file: contracts/XBridge4.sol
  line: 367
  has: address signer = ecrecover(hash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x354cca2f55dde182d36fe34d673430e226a3cb8c'
  file: contracts/XBridge4.sol
  line: 369
  has: require(admin[i] == signer, "INVALID_VALIDATOR");
  says: each recovered address must equal the stored signer at its position
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x354cca2f55dde182d36fe34d673430e226a3cb8c'
  file: contracts/XBridge4.sol
  lines:
  - 558
  - 563
  has: admin = newAdmin;
  says: changeAdmin, owner only, replaces the signer list
  for:
  - action
  - evidence-2
  - justification
- id: signers
  call: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  fn: getSigners()(address[])
  from: '0xfE6BB1654227fA21b8A65A6A89F6489fc3CC2fcD'
  is:
  - '0x7a18af231E37C30c0548889f817Ca6369cE4E927'
  - '0x8b08EC2F24C811730201F2434B0586eF71039146'
  - '0x3be0ae6382499D613C8A7f893945499cA8156dFc'
  - '0x4418Eb259fA7e8C90AABF37A7eAb722421fC403B'
  - '0xD8941458a7abad7A9b8c72Da0d59702d2A23e169'
  - '0xCa9Deb46cb153DC6862533A1447dbDb8D1e2125F'
  - '0x64d9c84D49Aa3628a16B4Db4d9D085076691d59A'
  says: seven signers are stored at the block
  for:
  - justification
  - what
- id: owner
  call: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  fn: owner()(address)
  from: '0xfE6BB1654227fA21b8A65A6A89F6489fc3CC2fcD'
  is: '0xfE6BB1654227fA21b8A65A6A89F6489fc3CC2fcD'
  says: the XBridge owner is 0xfe6bb165
  for:
  - action
  - evidence-2
  - justification
- id: powner
  call: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  fn: proxyOwner()(address)
  is: '0xfE6BB1654227fA21b8A65A6A89F6489fc3CC2fcD'
  says: the proxy owner is the same account
  for:
  - what
- id: ownernonce
  nonce: '0xfe6bb1654227fa21b8a65a6a89f6489fc3cc2fcd'
  is: 199
  says: the owner has sent 199 transactions
  for:
  - action
  - evidence-2
- id: maint
  call: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  fn: maintenance()(bool)
  is: true
  says: the proxy is in maintenance at the block
  for:
  - what
- id: maintsrc
  source: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  file: contracts/OwnedUpgradeabilityProxyFactory.sol
  lines:
  - 157
  - 158
  has: 'require(msg.sender == proxyOwner(), ''OwnedUpgradeabilityProxy: FORBIDDEN'');'
  says: in maintenance the fallback admits only the proxy owner
  for:
  - what
- id: forbidden
  call: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  fn: getSigners()(address[])
  reverts_with: 'OwnedUpgradeabilityProxy: FORBIDDEN'
  says: a call from anyone else is refused at the block
  for:
  - what
- id: setmaint
  source: '0x47ddb6a433b76117a98fbeab5320d8b67d468e31'
  file: contracts/OwnedUpgradeabilityProxyFactory.sol
  line: 52
  has: function setMaintenance(bool _maintenance) external onlyProxyOwner {
  says: the proxy owner can lift maintenance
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
- who: r-47ddb6a4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: this XBridge proxy unlocks only on plain ECDSA signatures from all seven
    stored signers (no ERC-1271); the live owner can replace them with changeAdmin. In maintenance at the block.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (XBridge4.sol:362-372) needs all 7 stored signers via ecrecover with no ERC-1271; owner-only changeAdmin rotates them; maintenance state and its lifting are read"
  claims: "413f03b05ccc452cb666e71f511b92b9f54b9e098d53ecb35003a109dc32a1c4"
related: []
---

## What happens

This bridge pays out a transfer only when all seven stored signers sign it with ECDSA. It is in maintenance at the block: only its owner can call it, and the owner can lift that. A signer whose account moves to real code stops counting, which blocks payouts; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x354cca2f55dde182d36fe34d673430e226a3cb8c#code) recovers every signature with ecrecover and requires it to equal the stored signer at the same position.
- [changeAdmin](https://etherscan.io/address/0x354cca2f55dde182d36fe34d673430e226a3cb8c#code) lets the owner replace the signer list; the owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

The proxy delegates every call to XBridge (implementation slot keccak256("com.proxy.implementation")). unlock (lines 185-206) calls verify, which requires exactly one signature per stored signer (lines 363-364), recovers each with ecrecover over an EIP-191 hash (line 367) and requires it to equal admin[i] (line 369). There is no ERC-1271 branch. changeAdmin (lines 558-563, onlyOwner) replaces the list with at least three addresses. The XBridge owner and the proxy owner are the same externally owned account (nonce 199). The proxy's maintenance flag is set at the block, so its fallback only admits the proxy owner (proxy lines 156-158); setMaintenance (line 52) lets the proxy owner lift it. None of the seven signers has code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 362-372).
- Ruled out: a path closed for good: the proxy owner can call setMaintenance and changeAdmin, and has sent 199 transactions.
- Ruled out: an unused implementation: this is the proxy; it runs 0x354cca2f55dde182d36fe34d673430e226a3cb8c at the block.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
