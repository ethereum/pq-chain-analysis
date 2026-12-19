---
id: apebond-04efd1f5-rotate-signer-before-migrating
format: 2
title: ApeBond tier signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Discount proofs stop working once the signer takes real code; the owner Safe can first set a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04efd1f55cadd70e709a9b2b578fd94c73f548fb'
  name: ApeBond
  code: verified
  code_url: https://etherscan.io/address/0xd6121f0a669c07aac8ebc7fb323361fd999c86b2#code
  proxy_of: '0xd6121f0a669c07aac8ebc7fb323361fd999c86b2'
  copies: 25
  family: 9a49a66d03050d7c626abe322ac1694c
  upgradeable: 'no'
  admin: '0x76e010758d2ae3b81973e2047ce70168ccae2abf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the tier signer with setTierBoostedDiscountExtensionData before that signer's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd6121f0a669c07aac8ebc7fb323361fd999c86b2'
  file: contracts/ApeBond/extensions/TierProof.sol
  line: 75
  has: address signer = ecrecover(digest, v, r, s);
  says: the proof's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xd6121f0a669c07aac8ebc7fb323361fd999c86b2'
  file: contracts/ApeBond/extensions/TierProof.sol
  line: 76
  has: if (signer == address(0)) revert InvalidSignature();
  says: a failed recovery reverts
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xd6121f0a669c07aac8ebc7fb323361fd999c86b2'
  file: contracts/ApeBond/extensions/TierProof.sol
  line: 77
  has: if (signer != authorizedSigner) revert UnauthorizedSigner();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: offchain
  source: '0xd6121f0a669c07aac8ebc7fb323361fd999c86b2'
  file: contracts/ApeBond/extensions/TierBoostedDiscountExtension/TierBoostedDiscountExtension.sol
  line: 178
  has: return TierProof.verifySignature(tierBoostedDiscountExtensionData.authorizedSigner
  says: the discount proof is checked against the stored signer
  for:
  - what
- id: empty
  source: '0xd6121f0a669c07aac8ebc7fb323361fd999c86b2'
  file: contracts/ApeBond/extensions/TierBoostedDiscountExtension/TierBoostedDiscountExtension.sol
  lines:
  - 149
  - 152
  has: if (_tierProofSignature.length == 0) {
  says: with no proof the discount is zero and nothing reverts
  for:
  - what
- id: setter
  source: '0xd6121f0a669c07aac8ebc7fb323361fd999c86b2'
  file: contracts/ApeBond/extensions/TierBoostedDiscountExtension/TierBoostedDiscountExtension.sol
  lines:
  - 112
  - 118
  has: onlyOwnerOrRole(OPERATIONS_ROLE)
  says: the owner or an operator can set a new authorized signer
  for:
  - action
  - evidence-2
  - justification
- id: ext-data
  call: '0x04efd1f55cadd70e709a9b2b578fd94c73f548fb'
  fn: tierBoostedDiscountExtensionData()(bool,address,address)
  is:
  - 'true'
  - '0x0000000000000000000000000000000000000000'
  - '0xe5571cb2536e7C5b5A2520e0c579E2e9e67B8305'
  says: the discount extension is active, with no points lens, and the stored signer is set
  for:
  - what
- id: signer-set
  call: '0x04efd1f55cadd70e709a9b2b578fd94c73f548fb'
  fn: tierBoostedDiscountExtensionData()(bool,address,address)
  is:
  - 'true'
  - '0x0000000000000000000000000000000000000000'
  - '0xe5571cb2536e7C5b5A2520e0c579E2e9e67B8305'
  says: the signer to replace is the address set here
  for:
  - action
- id: signer-eoa
  code: '0xe5571cb2536e7c5b5a2520e0c579e2e9e67b8305'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x04efd1f55cadd70e709a9b2b578fd94c73f548fb'
  fn: owner()(address)
  is: '0x76E010758D2AE3B81973e2047cE70168CcaE2AbF'
  says: the owner is a contract, not the zero address
  for:
  - action
  - justification
- id: safe
  call: '0x76e010758d2ae3b81973e2047ce70168ccae2abf'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a multisig that needs 3 signatures
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-04efd1f5, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ApeBond tier signer must be replaced before it moves to real code. This bond gives buyers a bigger
    discount for a points proof signed with ECDSA by one stored signer, which is active. If the signer''s account
    takes real code, its proofs are refused and a buyer who sends one reverts; with no proof a buyer still pays
    the base price. An EIP-7702 delegation still works. Replace the tier signer with setTierBoostedDiscountExtensionData
    before that signer''s account takes real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This bond gives buyers a bigger discount for a points proof signed with ECDSA by one stored signer, which is active. If the signer's account takes real code, its proofs are refused and a buyer who sends one reverts; with no proof a buyer still pays the base price. An EIP-7702 delegation still works.

## Evidence

- [TierProof.verifySignature](https://etherscan.io/address/0xd6121f0a669c07aac8ebc7fb323361fd999c86b2#code) recovers the proof's signer with ecrecover and reverts unless it equals the stored signer.
- [setTierBoostedDiscountExtensionData](https://etherscan.io/address/0xd6121f0a669c07aac8ebc7fb323361fd999c86b2#code) lets the owner or an operator replace the signer.

## Reviewer notes

### Mechanism

deposit calls trueBillPrice and payoutFor, which call billPrice then tierBoostedDiscount (TierBoostedDiscountExtension.sol 140-157). With the extension active, no points lens and a non-empty signature, it calls _getOffChainPoints, then TierProof.verifySignature (TierProof.sol 39-80), which recovers the EIP-712 TierProof digest with ecrecover (line 75), reverts on a zero result (76) and on a mismatch with the stored authorizedSigner (77). The signer is replaced by setTierBoostedDiscountExtensionData (owner or OPERATIONS_ROLE). An empty signature returns discount 0 (lines 150-152), so buying without a proof stays possible.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: ERC-1271 path for a signer with real code: verifySignature has none (TierProof.sol 39-80).
- Ruled out: the tier access extension (hasTierAccess) also uses verifySignature, but it is inactive at the block with signer unset, so it gates nothing here.
- Ruled out: no direct-call alternative to the signed discount: the discount tiers read only the proof or a points lens, and no lens is set.
- Ruled out: the signer is an EOA with no code at the block and a nonce of 7447; nothing in the chain or source shows who holds the key, so the action does not name its holder.
- Ruled out: nothing is held by this address (no ETH or USDC), so no funds are at stake here; 24 other addresses run the same code with their own state.
- Ruled out: paused is false at the block; the owner is a 3-of-6 Safe 1.3.0, so the setter is reachable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
