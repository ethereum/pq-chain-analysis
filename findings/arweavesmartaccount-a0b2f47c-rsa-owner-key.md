---
id: arweavesmartaccount-a0b2f47c-rsa-owner-key
format: 2
title: 'Arweave smart account moves funds on one RSA-4096 owner signature'
status: confirmed
severity: MEDIUM
justification: 'The owner''s RSA key is fixed in code with no other path; the owner can only move funds to a new account'
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  name: "ArweaveSmartAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move what the account holds to an account with a post-quantum signer; this account''s owner key cannot change.'
evidence_level: source
primitive: rsa
checks:
- id: owner-check
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveSmartAccount.sol
  lines: [300, 301]
  has: 'return modulus.length == 512 && sha256(modulus) == ownerId && ArweaveRSAPSS.verify(digest, rsaSignature, modulus);'
  says: 'An owner signature is an RSA-PSS signature under a 4096-bit modulus whose hash is the stored ownerId.'
  for: [what, evidence-1, justification, notes]
- id: owner-immutable
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveSmartAccount.sol
  line: 42
  has: 'bytes32 public immutable ownerId;'
  says: 'The owner is fixed in code at deployment.'
  for: [what, justification, action, admin, evidence-3, notes]
- id: execute
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveSmartAccount.sol
  lines: [136, 143]
  has: 'results = _executeCalls(calls);'
  says: 'execute runs any calls, with value, once the owner signature checks out.'
  for: [what, evidence-2, notes]
- id: modexp
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveRSAPSS.sol
  line: 14
  has: 'address internal constant MODEXP = address(0x05);'
  says: 'The RSA check uses the modexp precompile.'
  for: [what, evidence-1, notes]
- id: modlen
  source: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  file: src/ArweaveRSAPSS.sol
  line: 7
  has: 'uint256 internal constant MODULUS_LENGTH = 512;'
  says: 'The modulus is 512 bytes, 4096 bits.'
  for: [what, evidence-1, notes]
- id: owner-id
  call: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  fn: ownerId()(bytes32)
  is: "0x364d660c7e3b6a8f71af9e84430f7915c59f27cb24f503f88a10e3ce4bc08d84"
  says: 'The owner''s key hash at the block.'
  for: [notes]
- id: used
  call: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  fn: nonce()(uint256)
  is: "4"
  says: 'The owner has authorised four executions.'
  for: [what, whose]
- id: exec-tx
  tx: "0x8cd9fe082a58f95d04e3fd891d2b97d8bf2068611eafb2759d52e8b0b0452ed9"
  to: "0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f"
  ok: true
  says: 'A successful owner-signed execute; its calldata carries the 512-byte modulus whose sha256 is ownerId.'
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a260ee-9989-72f0-8608-486b3fa339b8, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the source shows the fixed RSA-4096 ownerId, the 512-byte modulus check, and execute running any calls; the only open point is the owners' RSA-4096 category question (#1160)."
  claims: "1269f59d97f780d26cb31157851249d14c190bb5c4a6fd6b5a5cb558b7505ad2"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account holds nothing and its owner key is immutable, so the fix is the owner (4 executions run) moving its assets to a new account by its own signature. MEDIUM fits, as for an empty wallet."
  claims: "d1e258d09251b11cf230f3df6f4ccc73a5b7bbfbea198db6c8797d23bd5598a4"
related: []
---

## What happens

This smart account runs any calls its owner authorises with an RSA-PSS signature under a 4096-bit Arweave key, fixed when the account is made. Each signed call publishes the key's modulus; a quantum attacker who factors it can sign calls that empty the account.

## Evidence

- [_isOwnerSignature](https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code) accepts a 4096-bit RSA-PSS signature from the key whose hash is ownerId.
- [execute](https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code) runs any calls, with value, once that signature checks out.
- [ownerId](https://etherscan.io/address/0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f#code) is an immutable: no function changes the owner.

## Reviewer notes

### Mechanism

execute and invalidateNonce build an EIP-712 digest and call _isOwnerSignature (lines 289-302): profile 0 signs the digest directly, profile 1 (Wander signMessage) its sha256. Both require a 512-byte modulus whose sha256 equals the immutable ownerId, and ArweaveRSAPSS.verify, which checks the signature with modexp (address 0x05, exponent 65537) and PSS decoding. isValidSignature (ERC-1271) uses the same check. The contract has no owner setter, no proxy and no other signer: the card shows the pattern's category (quantum-exposure), and only the owner moving its assets to a new account protects them.

### Checks

- Category: the card shows its pattern's category, as AGENTS.md sets it for every card, so the RSA key's size doesn't change it.
- eth_getCode at block 26,598,000: 9,321 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0xa0b2f47cf2da7b8756ac89012db56c8617bbc62f: verified, name ArweaveSmartAccount
- value at block 26,598,000: 0.00 ETH + 0 priced tokens = $0
- The modulus is 512 bytes (4,096 bits), from MODULUS_LENGTH and the 512-byte length check; ownerId at the block is 0x364d660c... and nonce() is 4.
- The modulus is public: each of the account's four execute transactions to the block carries it in calldata (bytes 580-1091 of 0x8cd9fe08, whose sha256 equals ownerId; checked from the transaction input).
- MEDIUM proposed: the owner key cannot change, and the fix is the owner moving the assets to a new account.
- Found by a structlog scan of callers of the modexp precompile with a 4096-bit modulus (task #1139).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: for #1341 the modulus is 512 bytes (4,096 bits); the RSA-4096 category is the owners' question #1160, so the entry stays a candidate.
- 2026-12-10: second reading for #1448; every fact checked, MEDIUM kept. The modulus is shown on chain in the account's own execute calldata. Stays a candidate on the owners' category question #1160.
- 2026-12-29: the category question is closed: a card's category is its pattern's (AGENTS.md) (#6034).
