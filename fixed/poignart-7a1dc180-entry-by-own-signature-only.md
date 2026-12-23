---
id: poignart-7a1dc180-entry-by-own-signature-only
format: 2
title: PoignART artists whose accounts take real code can no longer sign vouchers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an artist moves its account to real code; the minter multisig can still mint for it.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  name: PoignART
  code: verified
  code_url: https://etherscan.io/address/0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 541
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn allowlisted artists that vouchers stop working once their account has real code; mint for them with
  extendedMinting.
evidence_level: source
checks:
- id: redeem
  source: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  file: contracts/PoignART.sol
  line: 139
  has: address signer = _verify(voucher, signature);
  says: redeem recovers the signer of the voucher
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  file: contracts/PoignART.sol
  line: 226
  has: return digest.recover(signature);
  says: the signer is recovered with ECDSA from the EIP-712 digest of the voucher
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: allow
  source: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  file: contracts/PoignART.sol
  line: 142
  has: require(verifyArtist(signer, merkleProof), "Not authorized!");
  says: the recovered signer must be in the artist allowlist
  for:
  - evidence-1
  - what
- id: mintsigner
  source: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  file: contracts/PoignART.sol
  lines:
  - 112
  - 118
  has: _mint(signer, tokenId);
  says: the token is minted to the artist and moved to the buyer
  for:
  - what
- id: unpaused
  call: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused
  for:
  - what
- id: root
  call: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  fn: _merkleRoot()(bytes32)
  args: []
  is: '0x9786c2d5047ac6925d5a2e61fd69e9c90bd8dbe9ecf21395ea1fe53f76e0b264'
  says: an artist allowlist root is set
  for:
  - what
- id: extended
  source: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  file: contracts/PoignART.sol
  lines:
  - 162
  - 174
  has: onlyRole(MINTER_ROLE)
  says: extendedMinting mints for any signer without a signature, for the minter role only
  for:
  - action
  - evidence-3
  - justification
  - what
- id: minter
  call: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x10e1439455bd2624878b243819e31cfee9eb721c'
  is: true
  says: the Unchain Safe holds the minter role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-threshold
  call: '0x10e1439455bd2624878b243819e31cfee9eb721c'
  fn: getThreshold()(uint256)
  args: []
  is: 4
  says: the minter is a Safe that needs 4 owner signatures
  for:
  - evidence-3
  - what
- id: tx
  tx: '0xa594958a107b3631e9f0fb1536d0414d3028b35195c10f2aafdb3889c093dec9'
  to: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  ok: true
  says: a buyer redeemed a signed voucher here
  for:
  - evidence-2
- id: withdraw
  source: '0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370'
  file: contracts/PoignART.sol
  lines:
  - 195
  - 200
  has: require(payable(UNCHAIN).send(address(this).balance));
  says: what the contract holds can only be sent to the UNCHAIN address fixed in the code
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a1dc180, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoignART redeem mints only on an allowlisted artist''s ECDSA voucher, no ERC-1271; a migrated
    artist loses redeem, while the minter-role Safe can still mint for it via extendedMinting. Migration notice
    PQ-21, INFORMATIONAL (re-rated from LOW). Refuter agreed; no corrections.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers the voucher signer via ECDSA (PoignART.sol:139,226) and requires it in the Merkle allowlist (142); no 1271; extendedMinting is MINTER_ROLE-only, held by a 4-of-10 Safe"
  claims: "dc7d4d18ed05139a74babe0b4f5f1ac579c80ded8405f5c397f2bb2bf6173ebc"
related: []
---

## What happens

PoignART mints art for buyers who bring a voucher an allowlisted artist signed with ECDSA; it is not paused. Vouchers of an artist whose account has real code stop counting; an EIP-7702 delegation still works. The minter multisig can still mint for that artist.

## Evidence

- [redeem](https://etherscan.io/address/0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370#code) recovers the voucher's signer with ECDSA and requires it to be in the artist allowlist.
- [A voucher redeemed in 2022](https://etherscan.io/tx/0xa594958a107b3631e9f0fb1536d0414d3028b35195c10f2aafdb3889c093dec9) through this signed path.
- [extendedMinting](https://etherscan.io/address/0x7a1dc1805f079a07ffd03845d3ec5b51ec8f9370#code) lets the minter role, held by a 4-of-10 Safe, mint for any artist without a signature.

## Reviewer notes

### Mechanism

redeem (PoignART.sol, lines 126-145) calls _verify, which hashes the voucher with EIP-712 and recovers its signer with OpenZeppelin ECDSA.recover (line 226; ecrecover at ECDSA.sol line 169). The recovered address must be a leaf of the stored Merkle root (verifyArtist, line 142); the token is minted to that signer and moved to the redeemer (lines 112-118), the buyer paying at least the voucher price and minimumPrice in the same call. The recovered address is neither named in the call nor the caller: it becomes the participant. There is no ERC-1271 path. extendedMinting (lines 162-174) does the same mint for any signer without a signature, but only for MINTER_ROLE, which the Unchain Safe (0x10e1439455bd2624878b243819e31cfee9eb721c, Safe 1.3.0, threshold 4, nonce 67) holds at the block. The contract is not paused and its Merkle root is set. Sale proceeds can only go to the UNCHAIN constant (withdrawAll, lines 195-200).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for artists with code: the code has no ERC-1271 selector 0x1626ba7e and _verify only calls ECDSA.recover.
- Ruled out: a voucher checked again after a buyer relied on it: the buyer pays in the same redeem call that checks the signature, so nobody has acted on it before the check.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas; the scan found no gas constant.
- Ruled out: a closed path: paused() is false and _merkleRoot is set at the block; a pauser could pause it, which does not close it for good.
- Ruled out: a direct call by the artist: none exists; the only signature-free path is extendedMinting, gated on MINTER_ROLE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
