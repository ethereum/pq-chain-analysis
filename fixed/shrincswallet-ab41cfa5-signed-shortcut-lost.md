---
id: shrincswallet-ab41cfa5-signed-shortcut-lost
format: 2
title: ShrincsWallet owner loses user operations once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only user operations and ERC-1271 signatures; it still executes by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab41cfa52dab44ccb3c12e208816fe24a0d39a32'
  name: ShrincsWallet
  code: verified
  code_url: https://etherscan.io/address/0xc4e4652898bb12c4f0ba9083829689b1963135e7#code
  proxy_of: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  copies: 6282
  family: b5e7b5d9de5d4ae7100551b8ae374920
  upgradeable: 'yes'
  admin: '0xf9e4aacade41f61ba204f7375ba1b89a1928b277'
value:
  usd: 767
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Have the owner act by direct execute calls, or hand ownership on with transferOwnership, before its account
  moves to real code.
evidence_level: source
checks:
- id: uo-recover
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  lines:
  - 208
  - 211
  has: address recovered = ECDSA.tryRecover(
  says: each user operation's ECDSA co-signature is recovered
  for:
  - evidence-1
  - justification
  - what
- id: uo-match
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  line: 212
  has: if (recovered == address(0) || recovered != owner()) {
  says: the recovered address must be the stored owner, else validation fails
  for:
  - evidence-1
  - justification
  - what
- id: e1271-recover
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  line: 1462
  has: address recovered = ECDSA.tryRecoverCalldata(
  says: ERC-1271 recovers an ECDSA signature too
  for:
  - evidence-1
  - justification
  - what
- id: e1271-match
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  line: 1466
  has: if (recovered == address(0) || recovered != owner()) {
  says: the ERC-1271 signature must recover to the owner
  for:
  - evidence-1
  - justification
  - what
- id: exec-direct
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  lines:
  - 479
  - 503
  has: Codec.ACTION_EXECUTE,
  says: the direct execute verifies only a SHRINCS signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  line: 486
  has: ) external payable onlyOwner {
  says: the direct execute is callable by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checkowner
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: dependencies/solady-0.1.26/src/auth/Ownable.sol
  line: 155
  has: if iszero(eq(caller(), sload(_OWNER_SLOT))) {
  says: onlyOwner compares the caller with the stored owner, with no signature
  for:
  - evidence-2
- id: xfer
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  line: 546
  has: ) external payable onlyOwner {
  says: transferOwnership is callable by the owner
  for:
  - action
- id: xfer-set
  source: '0xc4e4652898bb12c4f0ba9083829689b1963135e7'
  file: contracts/shrincs/ShrincsWallet.sol
  line: 616
  has: _setOwner(newOwner);
  says: transferOwnership installs the new owner
  for:
  - action
- id: owner
  call: '0xab41cfa52dab44ccb3c12e208816fe24a0d39a32'
  fn: owner()(address)
  is: '0xf9e4aacade41f61ba204f7375ba1b89a1928b277'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xf9e4aacade41f61ba204f7375ba1b89a1928b277'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xf9e4aacade41f61ba204f7375ba1b89a1928b277'
  is: 603
  says: the owner has nonce 603
  for:
  - evidence-3
- id: tx-exec
  tx: '0x1489208abc0ff536bc4985a50a5efd2dc35a7ca0773e0029879aab70960d44a0'
  to: '0xab41cfa52dab44ccb3c12e208816fe24a0d39a32'
  ok: true
  says: the owner's direct execute call succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ab41cfa5, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ShrincsWallet EIP-1967 proxy (implementation 0xc4e4...35e7; 0.425 ETH; whose not established). Moved
    rotate-signer-before-migrating (LOW) -> signed-shortcut-lost, INFORMATIONAL PQ-19, impact liveness: the owner''s
    ECDSA co-signature (Solady tryRecover, no code check or ERC-1271) is required only for user operations and the
    wallet''s ERC-1271 replies; the owner can do the same acts directly with execute (caller check plus a hash-based
    SHRINCS signature) and transferOwnership. The owner 0xf9e4...b277 holds an EIP-7702 delegation (nonce 603) and
    used the direct execute. The family replay (another wallet) fails only with real code at the owner. The richest
    copy 0x52ef...0930 is left to review.rows copies. Refuter agreed with no objection.'
related: []
---

## What happens

This wallet runs calls its owner sends directly with a hash-based signature, or ERC-4337 operations carrying the owner's ECDSA co-signature. An owner whose account takes real code loses those operations and the wallet's ERC-1271 signatures but keeps direct calls; an EIP-7702 delegation still works.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xc4e4652898bb12c4f0ba9083829689b1963135e7#code) recovers the owner's ECDSA co-signature for each user operation; isValidSignature does the same for ERC-1271.
- [execute](https://etherscan.io/address/0xc4e4652898bb12c4f0ba9083829689b1963135e7#code) runs a call sent by the owner itself with a hash-based signature and no ECDSA; the owner used it in [this transaction](https://etherscan.io/tx/0x1489208abc0ff536bc4985a50a5efd2dc35a7ca0773e0029879aab70960d44a0).
- The owner [0xf9e4aacade41f61ba204f7375ba1b89a1928b277](https://etherscan.io/address/0xf9e4aacade41f61ba204f7375ba1b89a1928b277) holds an EIP-7702 delegation at the block and has nonce 603.

## Reviewer notes

### Mechanism

The 61-byte EIP-1967 proxy runs ShrincsWallet 0xc4e4...35e7. ERC-4337 validation (_validateSignature, lines 155-272) decodes the blob, recovers an ECDSA co-signature over the userOp hash with Solady ECDSA.tryRecover (all gas forwarded) and returns 1 unless it equals owner() (lines 208-217); only then does it verify the stateful SHRINCS signature. isValidSignature (852-861) calls _checkErc1271Signature, which also requires tryRecoverCalldata to return owner() (1462-1468) before the stateless SHRINCS check. The direct execute (479-518) is onlyOwner (Solady: caller() must equal the stored owner, Ownable line 155) and verifies only a SHRINCS signature; it needs no ECDSA. transferOwnership (538-620) is onlyOwner too, checks SHRINCS signatures and the new owner's acceptance through SignatureCheckerLib, and installs the new owner (line 616). So an owner whose account takes real code still calls execute and transferOwnership itself; only the 4337 path and ERC-1271 stop. The owner here is an EIP-7702 delegated account, which EIP-8151 still recovers, and it used the direct execute in 0x1489...44a0.

### Checks

- Header facts: this address alone, at block 26,438,999; 6,282 addresses run this code.
- Ruled out: the row's stored-key rotation issue: the owner with real code is not refused, since onlyOwner functions (execute, transferOwnership) compare the caller, not a signature; only the signed user-operation and ERC-1271 paths are lost. This conflicts with the filed card shrincswallet-ab41cfa5-rotate-signer-before-migrating (PQ-17, LOW).
- Ruled out: an ERC-1271 or code-size route for an owner with code: both checks use ECDSA tryRecover only (lines 208 and 1462).
- Ruled out: a fixed gas budget: Solady's recovery passes gas() to the precompile (ECDSA.sol line 104), so nothing fails with nobody migrating.
- Ruled out: the family replay 0xc36174e7...3dab: it is a user operation of another wallet of this code (0xf2edc275d1e04d9ad5cb734c717f8d4ec7f73e4f), not of this address; not cited.
- Ruled out: the richest wallet of this code is 0x52ef1c64f54cb6c4cd078b6973fdff85e29d0930, with its own owner; it is a separate wallet and not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
