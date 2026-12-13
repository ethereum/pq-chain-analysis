---
id: killatraits-0e9e3eff-rotate-signer-before-migrating
format: 2
title: KILLATRAITS signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed minting stops if the signer key takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  name: KILLATRAITS
  code: verified
  code_url: https://etherscan.io/address/0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 83
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  file: contracts/KILLATRAITS.sol
  lines:
  - 211
  - 218
  has: .recover(signature)
  says: checkSignature recovers the signature with ECDSA and reverts with InvalidSignature unless it equals the
    stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  file: contracts/KILLATRAITS.sol
  line: 77
  has: _mint(msg.sender, id, amount, "");
  says: a signed tokenize mints the traits to the caller
  for:
  - what
  - whose
- id: guards
  source: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  file: contracts/KILLATRAITS.sol
  lines:
  - 68
  - 71
  has: if (block.timestamp > expires) revert TokenizationRequestExpired();
  says: the signed path checks only the signature, its expiry, its nonce and the array lengths
  for:
  - what
- id: rotate
  source: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  file: contracts/KILLATRAITS.sol
  lines:
  - 146
  - 148
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: airdrop
  source: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  file: contracts/KILLATRAITS.sol
  lines:
  - 101
  - 108
  has: _mint(to[i], typeId[i], n[i], "");
  says: the owner can mint traits to any address without a signature
  for:
  - what
- id: signer
  call: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  fn: signer()(address)
  is: '0x74175a7826e34eb2fd023313dc3dafd6d43838b4'
  says: a signer key is set
  for:
  - what
- id: signer-code
  code: '0x74175a7826e34eb2fd023313dc3dafd6d43838b4'
  is: empty
  says: the signer account has no code yet
  for:
  - what
- id: owner
  call: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  fn: owner()(address)
  is: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  says: the owner that can call setSigner and airdrop
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  min: 1359
  says: the owner account sends transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-signed
  tx: '0x782ce85a2d3d523a6367b06122e181d41b3eba0c4cb0b24a0ccb4af24aaf587b'
  to: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  ok: true
  says: a call to this contract succeeded
  for:
  - evidence-3
- id: tokenized-log
  logs: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  topic: '0x3fb6f5383103fdf94714bdd624374cadef23bc9cedee8049fb8858fc0a289ede'
  from: 17340950
  to: 17340950
  count: 1
  says: a TokenizedRequest event, emitted only by the signed tokenize, was logged in that transaction's block
  for:
  - evidence-3
- id: tokenize-sel
  selector: '0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5'
  fn: tokenize(uint256,uint256[],uint256[],uint256,bytes)
  says: the signed tokenize function (selector 0x0d2a0776, the selector the transaction calls) is in the code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e9e3eff, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KILLATRAITS: tokenize mints traits only with an ECDSA signature from stored signer 0x7417…38b4, with
    no ERC-1271 path; the owner, a live account, can replace it with setSigner. Confirmed INFORMATIONAL PQ-17, live:
    a signer is set and only expiry, a nonce and array lengths guard it. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature (KILLATRAITS.sol:211-218) compares an ECDSA recovery with the stored signer, set and codeless at the block; setSigner (146-148) is onlyOwner and the owner is live"
  claims: "9cd2551091efe95ddc39c9410424db9be8842a1007877f95136ca6b11692c6c3"
related: []
---

## What happens

KILLATRAITS mints traits to a caller who brings a signature from its stored signer key. The path is live: a signer is set, and only the signature's expiry and nonce guard it. If that key takes real code, signed minting stops until the owner sets a new signer; the owner can still mint with airdrop.

## Evidence

- [checkSignature](https://etherscan.io/address/0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5#code) recovers the signature with ECDSA and reverts unless it matches the stored signer; there is no ERC-1271 path.
- [setSigner](https://etherscan.io/address/0x0e9e3eff16d2d19f5d7a04717d70b81f2c7465a5#code) lets the owner, an account that sends transactions, replace the signer.
- [A signed tokenize call](https://etherscan.io/tx/0x782ce85a2d3d523a6367b06122e181d41b3eba0c4cb0b24a0ccb4af24aaf587b) succeeded on this contract.

## Reviewer notes

### Mechanism

tokenize(uint256,uint256[],uint256[],uint256,bytes) calls checkSignature (lines 204-219), which hashes msg.sender, nonce, ids, amounts and expires as an eth-signed message, recovers it with OpenZeppelin ECDSA and reverts with InvalidSignature unless the result equals the stored signer. It then requires block.timestamp <= expires and an unused nonce, and mints each id to msg.sender (lines 68-80). There is no pause flag on this path. setSigner (lines 146-148) is onlyOwner; the owner at the block is 0x48cf2a4b8a74974beabf8db1f45f9123edc79c06, an account without code with nonce 1359. The signer at the block is 0x74175a7826e34eb2fd023313dc3dafd6d43838b4, with no code and nonce 0 (a pure signing key). Other minting paths without a signature: airdrop (owner only, lines 101-109) and tokenize(address,uint256[],uint256[]) for accounts the owner marks as authorities (lines 84-98).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: checkSignature has none (lines 204-219).
- Ruled out: an unset or already-migrated key: signer() returns 0x74175a7826e34eb2fd023313dc3dafd6d43838b4, which has no code at the block.
- Ruled out: a dead owner: owner() is an account with no code and nonce 1359, so setSigner and airdrop stay callable.
- Ruled out: a proxy or implementation: the address runs its own verified code, no proxy; the dossier lists no copies.
- Ruled out: holdings: the address holds 0 ETH and Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to it; the card makes no claim about holdings or exits.
- Ruled out: authorities: toggleAuthority emits no event, so the authority set cannot be listed; neither the owner nor the signer is an authority (storage slot reads). The card does not claim the signed path is the only way to mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
