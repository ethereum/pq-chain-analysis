---
id: erc721lazypayableclaim-56fe278e-rotate-signer-before-migrating
format: 2
title: Signed mints stop if a claim's signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints break only if a signing key moves to real code; the creator's admins can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  name: ERC721LazyPayableClaim
  project: manifold
  code: verified
  code_url: https://etherscan.io/address/0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a claim's signing address with updateClaim before that key's account moves to real code.
evidence_level: source
checks:
- id: team
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/ERC721LazyPayableClaim.sol
  line: 22
  has: '@author manifold.xyz'
  says: the verified source names Manifold as its author
  for:
  - project
  - what
- id: recover
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 221
  has: address signer = message.recover(signature);
  says: the mint signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 222
  has: signer != signingAddress) revert InvalidSignature();
  says: the recovered address must equal the claim's signing address
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/ERC721LazyPayableClaim.sol
  line: 310
  has: _checkSignatureAndUpdate(creatorContractAddress, instanceId, signature, message, nonce, claim.signingAddress
  says: mintSignature checks the signature against the claim's stored signing address
  for:
  - evidence-1
  - what
- id: mustsig
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/ERC721LazyPayableClaim.sol
  line: 229
  has: if (claim.signingAddress != address(0)) revert MustUseSignatureMinting();
  says: while a signing address is set, the open mint reverts
  for:
  - what
- id: guard
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/ERC721LazyPayableClaim.sol
  line: 104
  has: creatorAdminRequired(creatorContractAddress)
  says: updateClaim is restricted to the creator contract's admins
  for:
  - action
  - evidence-3
  - justification
- id: update
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/ERC721LazyPayableClaim.sol
  line: 130
  has: 'signingAddress: claimParameters.signingAddress'
  says: updateClaim overwrites the claim's signing address
  for:
  - action
  - evidence-3
  - justification
- id: adminmod
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 67
  has: require(creatorCoreContract.isAdmin(msg.sender)
  says: creatorAdminRequired lets any admin of the creator contract call
  for:
  - action
  - evidence-3
  - justification
- id: fee
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 106
  has: 'payableCost += merkle ? MINT_FEE_MERKLE : MINT_FEE;'
  says: each mint adds a platform fee that stays in this contract
  for:
  - whose
- id: withdraw
  source: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  file: contracts/lazyclaim/LazyPayableClaim.sol
  line: 79
  has: function withdraw(address payable receiver, uint256 amount) external override adminRequired
  says: only the contract's own admins withdraw the ETH it holds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  is: '1000000000000000'
  says: the contract holds 0.001 ETH of fees
  for:
  - whose
- id: signedtx
  tx: '0xb43e130715e2d6344f90a9f6a17555e9adbbf73dd4a1f921552d286fedad2c03'
  to: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  ok: true
  says: a mintSignature call to this contract succeeded
  for:
  - evidence-2
- id: oldkey
  code: '0x0edfc8a85002600ff589e99c6e047d0f227811d8'
  is: empty
  says: the key recovered in the example mint has no code
  for:
  - notes
- id: oldclaim
  call: '0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000094d000000000000000000000000000000000000000000000000000000000000094d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064dfcdc00000000000000000000000000000000000000000000000000000000064e82740000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077b94a55684c95d59a8f56a234b6e555fc79997c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002b533666795f31524b462d4a6c556a6f67584970524d7666395a74713133684c674279477a72564d41416c6b000000000000000000000000000000000000000000'
  says: getClaim for the example mint's claim returns a zero signing address (the last word of the tuple head)
  data: '0x0f79ab39000000000000000000000000f279e4d18aa013143bb8242e0d65bcc62acbbb5a00000000000000000000000000000000000000000000000000000000045e68f0'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56fe278e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. ERC721LazyPayableClaim 0x56fe278e lets a claim''s mints, when the claim
    has a signing address, go through only with that key''s ECDSA signature (ecrecover only, no ERC-1271, no fixed
    gas); a creator contract''s admins can replace the key first with updateClaim. The old note was wrong: setMembershipAddress
    does not replace it. PQ-17 migration notice, INFORMATIONAL. The 0.001 ETH is mint fees only its Safe-owned admins
    can withdraw. Which claims still have a signing address stays an open question, so it stays a candidate. The
    refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSignature recovers via ECDSA and requires claim.signingAddress (LazyPayableClaim.sol:221-222); updateClaim (line 130, admin-gated) replaces it; tx 0xb43e\u2026 is a successful mintSignature"
  claims: "90e84ba326d77037e27332ce4b1f7e2392e8ffa3d124cfa3e6f9385d384a5298"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verified source shows mintSignature recovers to the claim's stored signing address (recover, compare) with the open mint shut while it is set (mustsig), and admins replace the key by updateClaim (guard, update)"
  claims: "90e84ba326d77037e27332ce4b1f7e2392e8ffa3d124cfa3e6f9385d384a5298"
related: []
---

## What happens

This Manifold extension mints NFTs for creators' claims; a claim with a signing address mints only with an ECDSA signature from that address. If that key's account takes real code, its signatures stop counting and signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [mintSignature](https://etherscan.io/address/0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1#code) recovers the signature with ECDSA and requires the claim's stored signing address.
- [A real signed mint](https://etherscan.io/tx/0xb43e130715e2d6344f90a9f6a17555e9adbbf73dd4a1f921552d286fedad2c03) shows the signed path in use.
- [updateClaim](https://etherscan.io/address/0x56fe278ec785e8ae6dfb0fda0af4cc7a1b62baf1#code) lets the creator contract's admins replace a claim's signing address.

## Reviewer notes

### Mechanism

mintSignature (ERC721LazyPayableClaim.sol line 310) passes the claim's stored signingAddress to _checkSignatureAndUpdate, which recovers the signer with OpenZeppelin ECDSA (LazyPayableClaim.sol line 221) and reverts unless it equals signingAddress (line 222). While signingAddress is set, the open mint paths revert with MustUseSignatureMinting (line 229). updateClaim (lines 100-130), callable by any admin of the creator contract (creatorAdminRequired, LazyPayableClaim.sol line 67), overwrites signingAddress with a new key, or with zero to reopen the open mint. The per-mint fee stays in this contract and only its admins withdraw it (lines 79, 106).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing address with code: _checkSignatureAndUpdate only recovers and compares (lines 221-222).
- Ruled out: a signature that another party holds and acts on before the contract checks it: the signature is checked in the same call that mints, so this is a notice, not a rated finding.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA's ecrecover, which forwards all gas.
- Ruled out: the signing key of the 2023 example mint (0x0edfc8a85002600ff589e99c6e047d0f227811d8, recovered from that transaction's signature) has no code at the block, and that claim's signingAddress now reads zero, so it no longer uses a signature.

### Questions

- Which claims still have a signing address set at block 26,438,999, and who holds those keys? This needs the ClaimInitialized and ClaimUpdated logs of this address; no call to it is known in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
