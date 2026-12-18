---
id: web3registrar-f1938295-rotate-signer-before-migrating
format: 2
title: Name registrations stop if the order signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1938295912ea6dd0679b29ea89a36d233c4b2ed'
  name: Web3Registrar
  code: verified
  code_url: https://etherscan.io/address/0x03cbcdc32fe61e6c6a34afe9c766407224a12206#code
  proxy_of: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb10f0e0b3aa21051fb794d20d912ff07d72a2c3a'
value:
  usd: 6
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with setVerifierAddress, or give its new code an ERC-1271 answer, before its account
  takes real code.
evidence_level: source
checks:
- id: register-verify
  source: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  file: contracts/Web3Registrar.sol
  lines:
  - 119
  - 122
  has: verifyOrder(order, signature);
  says: register checks the order's signature before minting the name
  for:
  - what
- id: verify
  source: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  file: contracts/Web3RegistrarVerifier.sol
  lines:
  - 21
  - 30
  has: verifierAddress,
  says: verifyOrder checks the order signature against the stored verifierAddress
  for:
  - evidence-1
  - what
- id: recover
  source: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  lines:
  - 30
  - 32
  has: if (error == ECDSAUpgradeable.RecoverError.NoError && recovered == signer) {
  says: the signature is first recovered with ECDSA and accepted if it matches the verifier
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  lines:
  - 35
  - 40
  has: IERC1271Upgradeable.isValidSignature.selector
  says: if ECDSA does not match, the verifier address is asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: has-1271
  bytecode: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  has: 1626ba7e
  says: the ERC-1271 selector is in the running code
  for:
  - what
- id: setter
  source: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  file: contracts/Web3RegistrarVerifier.sol
  lines:
  - 32
  - 34
  has: function setVerifierAddress(address newVerifierAddress) external onlyOwner {
  says: the owner can replace the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0xf1938295912ea6dd0679b29ea89a36d233c4b2ed'
  fn: verifierAddress()(address)
  is: '0xb440987224da004fb4598f54d0cf5688f89161a7'
  says: a verifier key is set at the block
  for:
  - what
- id: verifier-eoa
  code: '0xb440987224da004fb4598f54d0cf5688f89161a7'
  is: empty
  says: the verifier has no code at the block
  for:
  - what
- id: owner
  call: '0xf1938295912ea6dd0679b29ea89a36d233c4b2ed'
  fn: owner()(address)
  is: '0x0020001e43009b009ed2008100bb0cee00243400'
  says: the owner is a set address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x0020001e43009b009ed2008100bb0cee00243400'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x0020001e43009b009ed2008100bb0cee00243400'
  min: 55
  says: the owner has sent transactions
  for:
  - evidence-2
- id: keep-fee
  source: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  file: contracts/Web3Registrar.sol
  lines:
  - 130
  - 133
  has: uint256 remain = msg.value - order.price;
  says: register keeps the order price and refunds the rest
  for:
  - whose
- id: withdraw
  source: '0x03cbcdc32fe61e6c6a34afe9c766407224a12206'
  file: contracts/Web3Registrar.sol
  lines:
  - 204
  - 207
  has: function withdrawETH(address receiver) external onlyOwner {
  says: only the owner can take the ETH out
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f1938295, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Web3Registrar (verified): names are minted only for an order signed by the stored verifier, checked
    by OpenZeppelin 4.8 SignatureChecker (ECDSA first, ERC-1271 only on failure); the owner, a live EOA, can replace
    the verifier with setVerifierAddress: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW; registration
    works and 1,479 names are minted; the order price is the owner''s (whose: operator). The refuter agreed. Reader:
    no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register calls verifyOrder before the only _mint (Web3Registrar.sol:119-122); OZ SignatureChecker tries ECDSA then ERC-1271 on the verifier (30-40); onlyOwner setVerifierAddress; owner EOA nonce 55"
  claims: "1b8b0e0640dd556ee4e6cba64745de28a42b2eec1ef2f57129e7c3619044b234"
related: []
---

## What happens

This registrar mints a name only for an order signed by the verifier key it stores. If that account takes real code, its ECDSA signatures fail and orders pass only if the new code answers ERC-1271; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x03cbcdc32fe61e6c6a34afe9c766407224a12206#code) accepts an order when ECDSA recovers the stored verifier, else only if that address answers ERC-1271.
- [setVerifierAddress](https://etherscan.io/address/0x03cbcdc32fe61e6c6a34afe9c766407224a12206#code) replaces the verifier; only the owner, a key that has sent transactions, can call it.

## Reviewer notes

### Mechanism

register (Web3Registrar.sol 108-136) requires order.owner == msg.sender and a fresh timestamp (maxSignInterval is 600 s at the block), then calls verifyOrder (line 119) before _mint (line 122), the only mint. verifyOrder (Web3RegistrarVerifier.sol 21-30) calls OpenZeppelin 4.8.0 SignatureCheckerUpgradeable.isValidSignatureNow with the stored verifierAddress: it first runs ECDSA tryRecover and accepts a match (lines 30-32), else it staticcalls isValidSignature(bytes32,bytes) on the verifier (lines 35-40). Under EIP-8151 an account with real code no longer recovers, so registration then depends on that code answering ERC-1271 for the orders the backend signs. setVerifierAddress (line 32, onlyOwner) replaces the key. At the block the verifier 0xb440987224da004fb4598f54d0cf5688f89161a7 has no code and has never sent a transaction (it only signs off-chain); the owner 0x0020001e43009b009ed2008100bb0cee00243400 has no code and has sent 55 transactions, and also owns the ProxyAdmin. register keeps msg.value minus the refund of anything above order.price (line 130-133), and withdrawETH is owner-only, so the ETH held is the operator's fees. 1,479 names are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 makes it not affected: OpenZeppelin 4.8.0 tries ECDSA first and asks ERC-1271 only as a fallback, so a verifier whose new code does not answer ERC-1271 stops registrations (a migration notice, not a removal).
- Ruled out: A fixed gas amount on the recovery: tryRecover uses Solidity's ecrecover, which forwards all gas (ECDSAUpgradeable.sol line 152); nothing breaks with nobody migrating.
- Ruled out: A direct path without the verifier's signature: _mint is called only in register, after verifyOrder.
- Ruled out: Unused implementation: this row is the proxy, which holds 1,479 names and a set verifier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
