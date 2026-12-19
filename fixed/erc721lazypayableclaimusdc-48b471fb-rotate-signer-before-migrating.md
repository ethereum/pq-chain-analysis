---
id: erc721lazypayableclaimusdc-48b471fb-rotate-signer-before-migrating
format: 2
title: USDC lazy-claim mint signers must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints of a claim stop if its signer takes real code; the creator admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  name: ERC721LazyPayableClaimUSDC
  code: verified
  code_url: https://etherscan.io/address/0x48b471fb4f2d996c251b570ac5cd84542ebdfad2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
value:
  usd: 999
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each claim's creator-contract admin set a new signing address with updateClaim before the old signer's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  file: contracts/lazyclaim/LazyPayableClaimCore.sol
  line: 269
  has: address signer = message.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  file: contracts/lazyclaim/LazyPayableClaimCore.sol
  line: 270
  has: signer != signingAddress) revert
  says: the recovered address must equal the claim's signing address
  for:
  - evidence-1
- id: ecrecover
  source: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile only (OpenZeppelin ECDSA, v4.8)
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code has no ERC-1271 selector, so a signer with real code is never asked
  for:
  - justification
  - what
- id: mintsig
  source: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  file: contracts/lazyclaim/ERC721LazyPayableClaimUSDC.sol
  lines:
  - 197
  - 205
  has: claim.signingAddress
  says: mintSignature checks the signature against the claim's signing address
  for:
  - what
- id: updater
  source: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  file: contracts/lazyclaim/ERC721LazyPayableClaimCore.sol
  lines:
  - 111
  - 114
  has: creatorAdminRequired(creatorContractAddress)
  says: updateClaim is callable by an admin of the creator contract
  for:
  - action
  - evidence-2
  - justification
- id: setsigner
  source: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  file: contracts/lazyclaim/ERC721LazyPayableClaimCore.sol
  line: 148
  has: 'signingAddress: claimParameters.signingAddress'
  says: updateClaim overwrites the claim's signing address
  for:
  - action
  - evidence-2
  - justification
- id: admin
  source: '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  file: contracts/lazyclaim/LazyPayableClaimCore.sol
  lines:
  - 59
  - 62
  has: creatorCoreContract.isAdmin(msg.sender)
  says: creatorAdminRequired asks the creator contract whether the caller is its admin
  for:
  - action
  - evidence-2
- id: bal-now
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  is: '998830100'
  says: the extension holds 998.83 USDC at the block
  for:
  - what
- id: bal-then
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48b471fb4f2d996c251b570ac5cd84542ebdfad2'
  at: 24000000
  is: '998830100'
  says: the same balance at block 24,000,000, so no mint fee came in and nothing was withdrawn since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48b471fb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDC lazy-claim mint signers must be replaced before taking real code. Each claim of this USDC mint
    extension can name a signing address, and signed mints recover it with ECDSA. A signer whose account takes real
    code stops counting; an EIP-7702 delegation keeps working. Its USDC balance has not changed since block 24,000,000.
    Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSignature recovers with ECDSA and compares to claim.signingAddress (LazyPayableClaimCore.sol:269-270), no ERC-1271; updateClaim replaces it; open question keeps it a candidate."
  claims: "0f214f8f400d508cb36f055d1351b642ec563c6537db0ba09dbeac3c5da2d75d"
related: []
---

## What happens

Each claim of this USDC mint extension can name a signing address, and signed mints recover it with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its USDC balance has not changed since block 24,000,000.

## Evidence

- [_checkSignatureAndUpdate](https://etherscan.io/address/0x48b471fb4f2d996c251b570ac5cd84542ebdfad2#code) recovers the signer with ECDSA and compares it with the claim's signing address.
- [updateClaim](https://etherscan.io/address/0x48b471fb4f2d996c251b570ac5cd84542ebdfad2#code) lets an admin of the creator contract set a new signing address.

## Reviewer notes

### Mechanism

mintSignature (ERC721LazyPayableClaimUSDC.sol 176-215) passes claim.signingAddress to _checkSignatureAndUpdate (LazyPayableClaimCore.sol 253-273), which recovers the signer with OpenZeppelin ECDSA.recover (v4.8, plain ecrecover, no ERC-1271 path) and reverts unless it equals claim.signingAddress. The signing address is per claim, set in initializeClaim and replaced in updateClaim, both callable by an admin of the claim's creator contract (creatorAdminRequired). Under EIP-8151 a signer whose account takes real code recovers to nothing, so every mintSignature of its claims reverts until an admin sets a new key; setMembershipAddress, which an earlier note named, sets the membership contract, not a signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: setMembershipAddress is not a signer setter: it stores MEMBERSHIP_ADDRESS, which is zero at the block.
- Ruled out: A direct path for the signer's own act: none; signed mints are the claim's way to mint once a signing address is set (mint, mintBatch and mintProxy revert).
- Ruled out: The USDC the contract holds is fees or other payments, withdrawn by the owner or an admin; who it belongs to is not shown, so whose is left empty.

### Questions

- Which claims (creator contract, instance id) have a non-zero signingAddress at block 26,438,999? ClaimInitialized and ClaimUpdated logs of this address list them and getClaim(creator, id) reads the signer; and is any signer an account that may take real code?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
