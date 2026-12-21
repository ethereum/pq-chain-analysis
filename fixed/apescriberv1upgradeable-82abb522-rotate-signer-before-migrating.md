---
id: apescriberv1upgradeable-82abb522-rotate-signer-before-migrating
format: 2
title: Ethscribing stops if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82abb52285be2e509b7cd8e91f7d665d6373f32f'
  name: ApescriberV1Upgradeable
  code: verified
  code_url: https://etherscan.io/address/0x6df4dd58ad481e47c03306e231ec1c473b24dbda#code
  proxy_of: '0x6df4dd58ad481e47c03306e231ec1c473b24dbda'
  copies: 1
  upgradeable: 'yes'
  admin: '0x50d1a1408271021663b1dfa0245aa575a7315562'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer key with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6df4dd58ad481e47c03306e231ec1c473b24dbda'
  file: contracts/ApescriberV1.sol
  lines:
  - 105
  - 107
  has: if (structHash.recover(signature) != SIGNER) {
  says: ethscribe reverts unless the ECDSA-recovered address equals the stored SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6df4dd58ad481e47c03306e231ec1c473b24dbda'
  file: contracts/ApescriberV1.sol
  lines:
  - 181
  - 183
  has: function setSigner(address newSigner) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x82abb52285be2e509b7cd8e91f7d665d6373f32f'
  slot: '0x0'
  is: '0x0000000000000000000000000bd378c45ddcceb871fe9b15555a68674f84baf8'
  says: the proxy's SIGNER (slot 0) is set at the block
  for:
  - what
- id: signer-eoa
  code: '0x0bd378c45ddcceb871fe9b15555a68674f84baf8'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x82abb52285be2e509b7cd8e91f7d665d6373f32f'
  fn: owner()(address)
  is: '0x50d1a1408271021663b1dfa0245aa575a7315562'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x50d1a1408271021663b1dfa0245aa575a7315562'
  min: 4393
  says: the owner account has sent 4,393 transactions, so it is a live key
  for:
  - action
- id: rotate
  call: '0x82abb52285be2e509b7cd8e91f7d665d6373f32f'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x50d1a1408271021663b1dfa0245aa575a7315562'
  is: 0x
  says: setSigner called by the owner at the block succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-others
  call: '0x82abb52285be2e509b7cd8e91f7d665d6373f32f'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: setSigner from any other address reverts with OwnableUnauthorizedAccount
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82abb52285be2e509b7cd8e91f7d665d6373f32f'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-82abb522, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x6df4dd58). PQ-17 INFORMATIONAL: ApeScriberV1Upgradeable''s ethscribe needs
    an ECDSA signature from the stored SIGNER (slot 0, keyless); the owner (keyless, 4,393 txs) can setSigner, passing
    from the owner and reverting from others. Holds 0 ETH; whose null. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "dd88d7dca6785c0b45c921d84130e5d8b0d4a6db4612550c8dc4f21ef30a7d1f"
related: []
---

## What happens

This contract lets a user ethscribe content only with an ECDSA signature from one stored signer key. If that key's account moves to real code, every ethscribe call reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [ethscribe](https://etherscan.io/address/0x6df4dd58ad481e47c03306e231ec1c473b24dbda#code) reverts unless the recovered signer equals the stored SIGNER.
- [setSigner](https://etherscan.io/address/0x6df4dd58ad481e47c03306e231ec1c473b24dbda#code) lets the [owner](https://etherscan.io/address/0x50d1a1408271021663b1dfa0245aa575a7315562) replace the signer key.

## Reviewer notes

### Mechanism

The proxy delegates to ApescriberV1Upgradeable. ethscribe (lines 80-119) checks the content hash, rejects a nonce older than 300 blocks, builds an EIP-712 hash of the caller, id, content hash and nonce, recovers it with OpenZeppelin ECDSA and reverts with InvalidSignature unless the result equals SIGNER (line 105). SIGNER is storage slot 0 of the proxy, 0x0bd378c45ddcceb871fe9b15555a68674f84baf8 at the block, an account without code (nonce 2). setSigner (lines 181-183, onlyOwner) replaces it; the owner is 0x50d1a1408271021663b1dfa0245aa575a7315562, an account without code that has sent 4,393 transactions. An eth_call of setSigner from the owner at the block succeeds; from another address it reverts with OwnableUnauthorizedAccount. ethscribe moves no value: it records the hash and emits the ethscription events.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: ethscribe has none (lines 93-107).
- Ruled out: a direct path without the signature: no other function emits the ethscription events; prescribe is commented out in this source (lines 121-177).
- Ruled out: a fault under EIP-8151 with nobody migrating: the recovery goes through OpenZeppelin ECDSA with all gas forwarded, no fixed gas amount.
- Ruled out: value at stake: the proxy holds 0 ETH at the block; ethscribe is not payable and moves no funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
