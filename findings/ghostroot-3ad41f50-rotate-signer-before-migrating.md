---
id: ghostroot-3ad41f50-rotate-signer-before-migrating
format: 2
title: GhostRoot code mint stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  name: GhostRoot
  code: verified
  code_url: https://etherscan.io/address/0x3ad41f5055926ff40d499196fc59f34e6f4230fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57c853ff5a1acc42112d7fd7fec778fa86382456'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  file: GhostRoot.sol
  lines:
  - 156
  - 158
  has: require(recovered == signerAddress, "invalid");
  says: mint recovers the signer of the code's hash and requires it to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile only
  for:
  - what
- id: setsigner
  source: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  file: GhostRoot.sol
  lines:
  - 292
  - 296
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: toggle
  source: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  file: GhostRoot.sol
  lines:
  - 325
  - 329
  has: function toggleSignatureMint() external onlyOwner {
  says: the owner can turn the code mint on or off
  for:
  - what
- id: owner
  call: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  fn: owner()(address)
  is: '0x57c853ff5a1acc42112d7fd7fec778fa86382456'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x57c853ff5a1acc42112d7fd7fec778fa86382456'
  is: 13
  says: the owner account has sent 13 transactions and is live
  for:
  - justification
- id: ownercode
  code: '0x57c853ff5a1acc42112d7fd7fec778fa86382456'
  is: empty
  says: the owner account has no code
  for:
  - justification
- id: signer
  call: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  fn: signerAddress()(address)
  is: '0x7edbd2c0aa2e4c7a42f3363f6dcb29e192d37db0'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x7edbd2c0aa2e4c7a42f3363f6dcb29e192d37db0'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: sigoff
  call: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  fn: signatureMintActive()(bool)
  is: 'false'
  says: the code mint is off at the block
  for:
  - what
- id: pubon
  call: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  fn: publicMintActive()(bool)
  is: 'true'
  says: the public mint is open at the block
  for:
  - what
- id: minting
  call: '0x3ad41f5055926ff40d499196fc59f34e6f4230fb'
  fn: mintingActive()(bool)
  is: 'true'
  says: the global mint switch is on at the block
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
- who: r-3ad41f50, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: GhostRoot code mint checks one stored signer; owner can setSigner. Dormant. LOW
    -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "5e13e7a7aa9efe3c60c576e5fdc364cf7efc592f0a16b13e0983f5c2e46265b5"
related: []
---

## What happens

GhostRoot mints an NFT for a code only when the stored signer key signed it, recovered with ECDSA. If that signer account takes real code, code mints fail; an EIP-7702 delegation keeps working. The code mint is off at the block and the public mint is open, but the owner can switch it back.

## Evidence

- [mint](https://etherscan.io/address/0x3ad41f5055926ff40d499196fc59f34e6f4230fb#code) recovers the code's signature and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x3ad41f5055926ff40d499196fc59f34e6f4230fb#code) lets the owner replace the signer address.

## Reviewer notes

### Mechanism

mint (GhostRoot.sol lines 145-178) requires mintingActive and signatureMintActive, the exact price, supply below 2,000, the per-wallet limit and an unused code; it then recovers the EIP-191 hash of the code with OpenZeppelin ECDSA (which calls ecrecover, line 190 of ECDSA.sol) and requires the result to equal signerAddress (line 158). At the block mintingActive is true, signatureMintActive false and publicMintActive true, with 19 minted. toggleSignatureMint (onlyOwner, lines 325-329) reopens the code mint. setSigner (onlyOwner, lines 292-296) replaces signerAddress with any non-zero address. The owner is an account without code with 13 transactions; the signer is an account without code and nonce 0, presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint compares the ECDSA result only (lines 155-158), and ECDSA.sol calls ecrecover alone.
- Ruled out: a path closed for good: the code mint is off at the block, but the live owner can turn it on with toggleSignatureMint.
- Ruled out: a direct-call alternative for the signer's act: publicMint needs no signature but is a separate phase the owner opens; the signer has no direct way to authorise a code.
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover call that forwards the gas it needs.
- Ruled out: a rated issue: the code signature is checked in the same call that mints, so no party relies on it earlier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
