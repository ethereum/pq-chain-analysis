---
id: contract-7fc9c19c-rotate-signer-before-migrating
format: 2
title: Staking pool's reward claims stop if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  label: 'deployed by Truth AIDOGE: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x7fc9c19ced994a8ef28df46be4c95772de5eeefd#code
  proxy_of: '0x9ad178d6d67de7b6f1178fbe115877d57b2ca7b7'
  copies: 2
  family: a00c7986fc79315063a9308966f194fa
  upgradeable: 'yes'
  admin: '0xc5723739dd99e85fa7795765b0738e569b7626fe'
value:
  usd: 6595
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the old one with delSigner before the signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: claimsel
  selector: '0x9ad178d6d67de7b6f1178fbe115877d57b2ca7b7'
  fn: claim(uint128[],uint256[],uint256[],uint256[],bytes[])
  says: the implementation has the signed claim function
  for:
  - what
- id: setcheck
  bytecode: '0x9ad178d6d67de7b6f1178fbe115877d57b2ca7b7'
  has: 611ee5606f82858561241456
  says: the claim passes the signer set at slot 0x6f, the hash and the signature to the signature check
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0x9ad178d6d67de7b6f1178fbe115877d57b2ca7b7'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the precompile at address 1 is called with all remaining gas
  for:
  - notes
- id: sigrevert
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  data: '0x533842e000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000195d26c67000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000013ca77157e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041c095d44c52967157446f993c68b6a39ef66ab93b337e5908509db5f14e1c38c030e3f4c478a54770c6a51483bffa5481b9c7c74ae47762338459eca875ab511f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'SignatureChecker: Invalid signature'
  says: a claim whose signature does not recover to a stored signer reverts at the signature check
  for:
  - evidence-1
  - what
- id: signers
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  fn: getSigners()(address[])
  is:
  - '0x926d869b6e84cba1aa3de58af0f3ad6495dde403'
  says: the signer set holds one key
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x926d869b6e84cba1aa3de58af0f3ad6495dde403'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x926d869b6e84cba1aa3de58af0f3ad6495dde403'
  is: 0
  says: 'the signer key has never sent a transaction: a signing-only key'
  for:
  - notes
- id: claimtx
  tx: '0x487177690eed791056c075bee999e8be6af96edd94631e2fbb854396d3882616'
  to: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  ok: true
  says: a signed claim to this address succeeded
  for:
  - evidence-1
  - what
- id: noerc1271
  bytecode: '0x9ad178d6d67de7b6f1178fbe115877d57b2ca7b7'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: owner
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  fn: owner()(address)
  is: '0x1d817c31123531259d30a867c39a86cfdb9ad0c1'
  says: the owner that can change the signer set
  for:
  - evidence-2
- id: ownercode
  code: '0x1d817c31123531259d30a867c39a86cfdb9ad0c1'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: addsigner
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1d817c31123531259d30a867c39a86cfdb9ad0c1'
  is: 0x
  says: the owner can add a signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - evidence-2
- id: delsigner
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  fn: delSigner(address)(bool)
  args:
  - '0x926d869b6e84cba1aa3de58af0f3ad6495dde403'
  from: '0x1d817c31123531259d30a867c39a86cfdb9ad0c1'
  is: true
  says: the owner can remove the current signer
  for:
  - action
  - evidence-2
- id: epoch
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  fn: epoch()(uint256)
  is: 35
  says: the current reward epoch is 35
  for:
  - what
- id: epochstart
  call: '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  fn: currentEpochStartAt()(uint256)
  is: 1707696000
  says: epoch 35 started at 1707696000, 2024-02-12
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7fc9c19ced994a8ef28df46be4c95772de5eeefd'
  is: 3654523261410656679
  says: the pool holds about 3.65 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fc9c19c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The NFT staking pool pays
    ETH claims only when an ECDSA signature recovers to its stored signer set (one key 0x926d...e403), with no ERC-1271
    path; the owner can rotate it with addSigner and delSigner (simulated calls succeed from the owner, others are
    refused). Whose the 3.65 ETH is and the team stay open. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim (0x533842e0) checks an ECDSA signer against the stored set (bad signature reverts); one codeless signer, no 1271 in bytecode; owner addSigner/delSigner succeed"
  claims: "d2395eccc425b27b2508c805ff78248a27cb31161ac24234a0877e7c01814833"
related: []
---

## What happens

This NFT staking pool pays ETH rewards on claims signed by a key in its stored signer set, checked with ECDSA. If that key's account takes real code, claims fail until the owner adds a new signer; an EIP-7702 delegation keeps working. Its reward epoch 35 has been open since 2024-02-12.

## Evidence

- A [claim](https://etherscan.io/tx/0x487177690eed791056c075bee999e8be6af96edd94631e2fbb854396d3882616) paid out on the signer's signature; any other key's signature is refused.
- The [owner](https://etherscan.io/address/0x1d817c31123531259d30a867c39a86cfdb9ad0c1) can add and remove signers with addSigner and delSigner; other callers are refused.

## Reviewer notes

### Mechanism

Unverified code; read from the implementation's bytecode. The claim function (selector 0x533842e0) builds a hash that includes the contract's address and the claim fields, then calls an internal check (at 0x2414) with the signer set kept at slot 0x6f. That check recovers the signature with ECDSA (OpenZeppelin-style, the precompile called with all remaining gas) and tests membership of the recovered address in the set (EnumerableSet index map at slot 0x70); if absent it reverts with "SignatureChecker: Invalid signature". On success it marks the nonce and the epoch claimed and sends ETH to the caller with a full-gas call. The set holds one key, 0x926d...e403, an account without code that has never sent a transaction (a signing-only key). addSigner and delSigner are onlyOwner ("Ownable: caller is not the owner"); the owner is 0x1d81...d0c1, an account without code, presumed live. A simulated addSigner from the owner at the block succeeds; from another address it reverts. epoch() is 35 and currentEpochStartAt is 1707696000 (2024-02-12); the operator's endEpoch call would advance it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the ERC-1271 selector 0x1626ba7e is absent from the implementation's bytecode, and the membership test compares only the recovered address.
- Ruled out: a gas amount fixed in the code: the precompile is called with GAS (all remaining gas), so the higher recovery price alone breaks nothing.
- Ruled out: a fault on the payout: ETH is sent to the claimer with all gas, so a claimer whose account has real code is still paid.
- Ruled out: the second address of this code's family is not in this dossier; it is a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
