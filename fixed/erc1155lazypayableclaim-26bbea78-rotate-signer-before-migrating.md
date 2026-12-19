---
id: erc1155lazypayableclaim-26bbea78-rotate-signer-before-migrating
format: 2
title: Signature-minted claims stop if a claim's signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a claim's signing key takes real code; the creator's admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  name: ERC1155LazyPayableClaim
  label: 'Manifold: ERC1155 Lazy Payable Claim (Extension)'
  code: verified
  code_url: https://etherscan.io/address/0x26bbea7803dcac346d5f5f135b57cf2c752a02be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
value:
  usd: 15478
  basis: held
activity:
  txs_90d: 4418
impact: liveness
action: Set a new signingAddress with updateClaim, as the creator contract's admin, before a claim's signing key
  takes real code.
evidence_level: executed
checks:
- id: rec
  source: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 230
  has: address signer = message.recover(signature);
  says: the signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 231
  has: if (message != expectedMessage || signer != signingAddress) revert InvalidSignature();
  says: the recovered address must equal the claim's signingAddress
  for:
  - evidence-1
  - what
- id: mintrev
  source: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  file: contracts/lazyclaim/ERC1155LazyPayableClaim.sol
  line: 254
  has: if (claim.signingAddress != address(0)) revert MustUseSignatureMinting();
  says: mintProxy refuses a claim that has a signingAddress
  for:
  - what
- id: mintrev1
  source: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  file: contracts/lazyclaim/ERC1155LazyPayableClaim.sol
  line: 201
  has: if (claim.signingAddress != address(0)) revert MustUseSignatureMinting();
  says: mint refuses a claim that has a signingAddress
  for:
  - what
- id: mbrev
  call: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  data: '0x26c858a400000000000000000000000082a6908e1f2602a791adbcff8515f3b504f2b8c600000000000000000000000000000000000000000000000000000000cfe5a0f0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x2fc35322'
  says: mintBatch on the example claim reverts with MustUseSignatureMinting
  for:
  - what
- id: claim
  call: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ff14dad100343a01cb7599aa7485c4892378e74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011dfb12572e1ec63d8958a76a6e5e040dd258c71000000000000000000000000000000000000000000000000000000000000002b506e77506c74696946474244433654676a682d49384a747a4d496f4c6963616f4564435137457a5672474d000000000000000000000000000000000000000000'
  says: the example claim stores signingAddress 0x11dfb125...8c71
  data: '0x0f79ab3900000000000000000000000082a6908e1f2602a791adbcff8515f3b504f2b8c600000000000000000000000000000000000000000000000000000000cfe5a0f0'
  for:
  - what
- id: skcode
  code: '0x11dfb12572e1ec63d8958a76a6e5e040dd258c71'
  is: empty
  says: the example signing key's account has no code
  for:
  - notes
- id: sknonce
  nonce: '0x11dfb12572e1ec63d8958a76a6e5e040dd258c71'
  is: 0
  says: the example signing key has nonce 0
  for:
  - notes
- id: upd
  source: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  file: contracts/lazyclaim/ERC1155LazyPayableClaim.sol
  lines:
  - 84
  - 112
  has: 'signingAddress: claimParameters.signingAddress'
  says: updateClaim, for a creator admin, rewrites the claim's signingAddress
  for:
  - action
  - justification
  - what
- id: updok
  call: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  data: '0xe505bb0100000000000000000000000082a6908e1f2602a791adbcff8515f3b504f2b8c600000000000000000000000000000000000000000000000000000000cfe5a0f00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ff14dad100343a01cb7599aa7485c4892378e740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000002b506e77506c74696946474244433654676a682d49384a747a4d496f4c6963616f4564435137457a5672474d000000000000000000000000000000000000000000'
  from: '0x0ff14dad100343a01cb7599aa7485c4892378e74'
  is: 0x
  says: the creator's owner can set a new signing key on the example claim
  for:
  - action
  - justification
  - what
- id: updno
  call: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  data: '0xe505bb0100000000000000000000000082a6908e1f2602a791adbcff8515f3b504f2b8c600000000000000000000000000000000000000000000000000000000cfe5a0f00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ff14dad100343a01cb7599aa7485c4892378e740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000002b506e77506c74696946474244433654676a682d49384a747a4d496f4c6963616f4564435137457a5672474d000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Wallet is not an administrator for contract
  says: a caller that is not a creator admin is refused
  for:
  - action
  - justification
- id: rtx
  tx: '0xedb069051720737dce72975dd6e33cb3f38fedf6676eb6446b31eaaad36b9eda'
  to: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  ok: true
  says: a real mintSignature sent to this contract succeeded
  for:
  - evidence-2
- id: rtoday
  replay: '0xedb069051720737dce72975dd6e33cb3f38fedf6676eb6446b31eaaad36b9eda'
  run: today
  ok: true
  says: it succeeds replayed as sent
  for:
  - evidence-2
- id: r8151
  replay: '0xedb069051720737dce72975dd6e33cb3f38fedf6676eb6446b31eaaad36b9eda'
  run: eip8151
  ok: true
  says: it still succeeds under EIP-8151 at its own gas limit
  for:
  - evidence-2
- id: rcode
  replay: '0xedb069051720737dce72975dd6e33cb3f38fedf6676eb6446b31eaaad36b9eda'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 when the signing key's account has real code
  for:
  - evidence-2
  - justification
  - what
- id: rdel
  replay: '0xedb069051720737dce72975dd6e33cb3f38fedf6676eb6446b31eaaad36b9eda'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the signing key holds an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
- id: wd
  call: '0x26bbea7803dcac346d5f5f135b57cf2c752a02be'
  data: '0xf3fef3a30000000000000000000000007ef0d682280193fb1fb8dc6174f8a0c5bc4f02b00000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  is: 0x
  says: the owner Safe withdraws ETH without any signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-26bbea78, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Manifold ERC1155LazyPayableClaim: a claim with a signingAddress mints only via mintSignature
    (OpenZeppelin ECDSA == stored key, no ERC-1271); other mint paths revert MustUseSignatureMinting; the creator''s
    admin replaces the key with updateClaim. Replay: reverts only with signer code. 8.58 ETH of mint fees withdrawable
    by the owner Safe. LOW -> INFORMATIONAL PQ-17, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

Collectors mint a claim that has a signingAddress through mintSignature, which needs an ECDSA signature from that stored key; mint, mintBatch and mintProxy revert. If the key's account takes real code, those mints revert until a creator admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSignatureAndUpdate](https://etherscan.io/address/0x26bbea7803dcac346d5f5f135b57cf2c752a02be#code) recovers the signature with ECDSA and reverts unless it equals the claim's signingAddress.
- [A real signature mint](https://etherscan.io/tx/0xedb069051720737dce72975dd6e33cb3f38fedf6676eb6446b31eaaad36b9eda) passes replayed under EIP-8151 and reverts once its signer's account has real code.

## Reviewer notes

### Mechanism

mintSignature (ERC1155LazyPayableClaim.sol 278-301) checks totalMax, then _validateMintSignature (LazyPayableClaim.sol 193-198) and _checkSignatureAndUpdate (225-234): the message must equal the hash of creator, instance, nonce, mintFor, expiration and count, and message.recover(signature) (OpenZeppelin ECDSA, ecrecover only) must equal the claim's stored signingAddress, else InvalidSignature. mint, mintBatch and mintProxy revert with MustUseSignatureMinting when a claim has a signingAddress (lines 201, 227, 254), so such a claim has no unsigned mint. The key is per claim: initializeClaim and updateClaim (84-115) write signingAddress, gated by creatorAdminRequired, which asks the creator contract's isAdmin. Example: creator 0x82a6908e1f2602a791adbcff8515f3b504f2b8c6 ('Purple Illusions'), instance 0xcfe5a0f0, signingAddress 0x11dfb12572e1ec63d8958a76a6e5e040dd258c71 (no code, nonce 0), recovered in transaction 0xedb06905...6eda; the creator's owner 0x0ff14dad100343a01cb7599aa7485c4892378e74 (no code, nonce 2,322) can replace it with updateClaim (eth_call passes; another caller is refused). The study's replay of that transaction reverts only with real code at the signer and passes with an EIP-7702 delegation. The window also recovered 0x4aa16fd19070505070a08f0e367656a9984347b8 in transaction 0xcccfef5d...d760 for another claim.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signing key with code: _checkSignatureAndUpdate uses ECDSA recover only (LazyPayableClaim.sol line 230).
- Ruled out: A direct path for the same mint: mint, mintBatch and mintProxy revert with MustUseSignatureMinting on a claim that has a signingAddress (eth_call of mintBatch on the example claim returns 0x2fc35322).
- Ruled out: Locked funds: the 8.57 ETH of mint fees leave through withdraw, which the owner Safe 0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0 (2 of 3) can call without a signature (eth_call of 1 ETH passes).
- Ruled out: A fixed gas amount: the eip8151 replay passes at the sender's own gas limit.
- Ruled out: Filed format-1 card erc1155lazypayableclaim-26bbea78-rotate-signer-before-migrating rated this LOW; a key holder that must move its own account first makes it a migration notice. The format-1 cards on the ERC721LazyPayableClaim copies (0x23aa05a2..., 0x56fe278e...) and ERC1155LazyPayableClaim 0x85c71e0b... name the same per-claim signer pattern.
- Ruled out: A creator admin's airdrop mints claim tokens without a signature; it serves the admin, not collectors' purchases.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
