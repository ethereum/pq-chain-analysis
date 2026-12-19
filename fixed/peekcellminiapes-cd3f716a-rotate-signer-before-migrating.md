---
id: peekcellminiapes-cd3f716a-rotate-signer-before-migrating
format: 2
title: Mini Apes redeem stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored signer moves its account to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c'
  name: PeekcellMiniApes
  code: verified
  code_url: https://etherscan.io/address/0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d9172dff3b78234cc0f57a028c6b35feef4e92b'
value:
  usd: 872
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setExpectedSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c'
  file: src/PeekcellMiniApes.sol
  line: 38
  has: if (digest.recover(signature) != expectedSigner) revert InvalidValue("Invalid Signature");
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: burn
  source: '0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c'
  file: src/PeekcellMiniApes.sol
  lines:
  - 90
  - 92
  has: expectedSignerRecovered(signature, abi.encodePacked(_miniId, _baycId))
  says: burnToRedeem requires the stored signer's signature
  for:
  - what
- id: setter
  source: '0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c'
  file: src/PeekcellMiniApes.sol
  lines:
  - 56
  - 57
  has: function setExpectedSigner(address _expectedSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c'
  fn: expectedSigner()(address)
  is: '0x19e3AFefddc414CD8BAC88C65305e0C08126B1F2'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0x19e3afefddc414cd8bac88c65305e0c08126b1f2'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: owner
  call: '0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c'
  fn: owner()(address)
  is: '0x9D9172DfF3b78234Cc0F57a028c6b35fEEf4e92b'
  says: the owner is a live Safe
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x9d9172dff3b78234cc0f57a028c6b35feef4e92b'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two signatures
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd3f716a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PeekcellMiniApes (verified): burnToRedeem accepts only signatures from the stored expectedSigner
    (a key account); the owner, a 2-of-2 Safe, can replace it with setExpectedSigner. Re-rated from LOW to INFORMATIONAL
    PQ-17; holds 0.483 ETH (whose open). The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back every claim: the code-free stored signer is ECDSA-recovered in burnToRedeem, and an onlyOwner setter lets the owner, a live 2-of-2 Safe (getOwners gives 2 owners, threshold 2), replace it. PQ-17, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "c0f8c4b0b8f6c9b3964f6b4ca7b02912fbd240265a0b7f8d01c3fef8b29f4997"
related: []
---

## What happens

This NFT contract lets a Mini Ape holder burn it for a new token only with a signature from one stored signer, an account without code. If that account takes real code, redeeming fails; an EIP-7702 delegation keeps working.

## Evidence

- [expectedSignerRecovered](https://etherscan.io/address/0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c#code) recovers the signature with ECDSA and reverts unless it matches expectedSigner.
- [setExpectedSigner](https://etherscan.io/address/0xcd3f716acdbe6017ae4d991ae777be1c4d5e467c#code) lets the owner, a two-of-two Safe, replace the signer.

## Reviewer notes

### Mechanism

burnToRedeem (lines 90-101) runs the expectedSignerRecovered modifier (lines 36-40), which hashes the arguments, domain and caller, recovers the signer with Solady ECDSA and reverts unless it equals the stored expectedSigner. The stored signer is an account without code at the block. setExpectedSigner (lines 56-58) is onlyOwner; the owner is a Safe with threshold 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the modifier compares the recovered address only (line 38).
- Ruled out: a fixed gas amount: the recovery is Solady's ECDSA library, which the scanner did not flag with a gas constant.
- Ruled out: an unset key: expectedSigner is non-zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
