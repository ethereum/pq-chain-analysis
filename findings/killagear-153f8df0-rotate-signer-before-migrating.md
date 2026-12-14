---
id: killagear-153f8df0-rotate-signer-before-migrating
format: 2
title: KILLAGEAR's signed trait minting stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  name: KILLAGEAR
  code: verified
  code_url: https://etherscan.io/address/0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Set the signer only to a key without real code, and replace it with setSigner before that account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  file: contracts/KILLAGEAR.sol
  lines:
  - 249
  - 256
  has: signer !=
  says: the recovered address must equal the stored signer, else InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  file: contracts/KILLAGEAR.sol
  line: 83
  has: _mint(msg.sender, id, amount, "");
  says: signed tokenize mints the ids to the caller
  for:
  - what
- id: setter
  source: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  file: contracts/KILLAGEAR.sol
  lines:
  - 174
  - 175
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: airdrop
  source: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  file: contracts/KILLAGEAR.sol
  lines:
  - 119
  - 125
  has: _mint(to[i], typeId[i], n[i], "");
  says: the owner mints traits by airdrop without a signature
  for:
  - evidence-3
- id: zero
  source: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery to the zero address is rejected, so an unset signer matches nothing
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the signer is unset at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  fn: owner()(address)
  is: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  says: the owner that can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  min: 1359
  says: the owner has sent 1,359 transactions, a live key
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
- id: no1271oz
  bytecode: '0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-153f8df0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KILLAGEAR (verified): the signed tokenize compares only the recovered address with the stored
    signer (lines 249-256), no ERC-1271 selector in either form. signer() is zero at the block (read twice) and
    OpenZeppelin recover rejects zero, so signed minting is off; the owner (no code, 1,359 transactions) can turn
    it on with setSigner, and the card says so. airdrop and the authority tokenize mint without a signature. Migration
    notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature (KILLAGEAR.sol:249-256) compares ECDSA recovery to stored signer, set by onlyOwner setSigner; signer() is zero, card says dormant; owner is a live EOA"
  claims: "b15c010218b3b25b336e0195a1681f2ad03e08caebd53faba3d0654a1d2eae6d"
related: []
---

## What happens

KILLAGEAR mints trait tokens to a caller who brings a message signed by one stored signer key. The signer is unset at this block, so signed minting is off until the owner sets one. A signer whose account takes real code would stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkSignature](https://etherscan.io/address/0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8#code) requires the ECDSA-recovered address to equal the stored signer; the owner replaces it with setSigner.
- [signer()](https://etherscan.io/address/0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8#readContract) returns the zero address, which no signature can recover to.
- [airdrop](https://etherscan.io/address/0x153f8df0ce6a014e21f6fe6825129c53fa6ce0d8#code) lets the owner mint traits without any signature.

## Reviewer notes

### Mechanism

tokenize(uint256,uint256[],uint256[],uint256,bytes) calls checkSignature (KILLAGEAR.sol lines 242-257), which hashes the caller, nonce, ids, amounts and expiry as an eth-signed message, recovers it with OpenZeppelin ECDSA and reverts unless the result equals the stored signer; it then mints the ids to the caller (line 83). OpenZeppelin's tryRecover returns an error for a zero result (ECDSA.sol line 170), so with signer unset no signature passes. setSigner (line 174) is onlyOwner; the owner is an EOA with 1,359 transactions. Owner airdrop (lines 119-127) and authority tokenize (lines 90-104) mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkSignature has none, and the runtime code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a closed path: signer is unset, but the owner is a live EOA and setSigner can set a new key, so the path is dormant, not closed.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas through OpenZeppelin ECDSA, no gas constant; the dossier lists no replays.
- Ruled out: a voucher another party relies on: the signature is checked in the same call that mints, and it expires.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
