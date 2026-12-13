---
id: claimsefosbuyseatclassic-f49d6117-rotate-signer-before-migrating
format: 2
title: SEFOS claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the claim signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf49d611783b643f9d84fc321125e183c348655f7'
  name: ClaimSefosBuySeatClassic
  project: synedrionai
  code: verified
  code_url: https://etherscan.io/address/0xf49d611783b643f9d84fc321125e183c348655f7#code
  copies: 3
  family: eab665e72e66f7cb2d863ed5fe3bf16e
  upgradeable: 'no'
  admin: '0xb2eb4382cf71d110b35fc86f81406f7bfe2f370a'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the claim signer with setClaimSigner before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: project/contracts/SefosClaimBase.sol
  line: 75
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: claim recovers the signer of the EIP-712 claim with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: project/contracts/SefosClaimBase.sol
  line: 77
  has: require(recoveredSigner == claimSigner, "Invalid signature");
  says: the recovered address must equal the stored claimSigner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: project/contracts/SefosClaimBase.sol
  line: 81
  has: sefos.safeTransfer(msg.sender, amount);
  says: a valid claim sends SEFOS to the caller
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature
  for:
  - what
- id: throw
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 124
  - 126
  has: _throwError(error, errorArg);
  says: recover raises the error tryRecover reports
  for:
  - what
- id: revert
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: InvalidSignature reverts with ECDSAInvalidSignature()
  for:
  - what
- id: setter
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: project/contracts/SefosClaimBase.sol
  line: 104
  has: claimSigner = newClaimSigner;
  says: setClaimSigner replaces the claim signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setterowner
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: project/contracts/SefosClaimBase.sol
  line: 100
  has: function setClaimSigner(address newClaimSigner) external onlyOwner {
  says: only the owner can replace the claim signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: project/contracts/SefosClaimBase.sol
  lines:
  - 109
  - 112
  has: sefos.safeTransfer(to, amount);
  says: the owner can send any amount of SEFOS out with withdrawSefos
  for:
  - whose
- id: owner
  call: '0xf49d611783b643f9d84fc321125e183c348655f7'
  fn: owner()(address)
  is: '0xb2eb4382cf71d110b35fc86f81406f7bfe2f370a'
  says: the owner at the block
  for:
  - action
  - justification
  - whose
- id: ownercode
  code: '0xb2eb4382cf71d110b35fc86f81406f7bfe2f370a'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xb2eb4382cf71d110b35fc86f81406f7bfe2f370a'
  is: 21
  says: the owner has sent 21 transactions
  for:
  - action
  - justification
- id: signer
  call: '0xf49d611783b643f9d84fc321125e183c348655f7'
  fn: claimSigner()(address)
  is: '0x1097a49a045757bf71b9c86a8c588ea96c4e5d2a'
  says: the claim signer is set at the block
  for:
  - what
- id: signercode
  code: '0x1097a49a045757bf71b9c86a8c588ea96c4e5d2a'
  is: empty
  says: the claim signer has no code at the block
  for:
  - what
- id: token
  call: '0xf49d611783b643f9d84fc321125e183c348655f7'
  fn: sefos()(address)
  is: '0xb984cddb5ed31e9e30b033726cd6602e87a6279f'
  says: the token the contract pays out
  for:
  - what
- id: held
  call: '0xb984cddb5ed31e9e30b033726cd6602e87a6279f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf49d611783b643f9d84fc321125e183c348655f7'
  is: 100000000000000000000000
  says: the contract holds 100000000000000000000000 units of SEFOS, 100,000 at 18 decimals
  for:
  - what
  - whose
- id: decimals
  call: '0xb984cddb5ed31e9e30b033726cd6602e87a6279f'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: symbol
  call: '0xb984cddb5ed31e9e30b033726cd6602e87a6279f'
  fn: symbol()(string)
  is: SEFOS
  says: the token's symbol is SEFOS
  for:
  - what
- id: team
  source: '0xf49d611783b643f9d84fc321125e183c348655f7'
  file: project/contracts/SefosClaimBase.sol
  line: 42
  has: EIP712("SynedrionAI SEFOS Claim", "1")
  says: the verified source names SynedrionAI as the claim's signing domain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f49d6117, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClaimSefosBuySeatClassic (SynedrionAI): claim pays SEFOS only when ECDSA.recover returns the
    stored claimSigner 0x1097 (no code, nonce 0); a zero recovery reverts ECDSAInvalidSignature. Live; it holds
    100,000 SEFOS. The owner (EOA, 21 txs) can replace the key with setClaimSigner and withdraw the SEFOS, so the
    owner can already cancel issued vouchers without migrating: a notice, not PQ-15. LOW -> INFORMATIONAL PQ-17,
    liveness. The refuter agreed. No corrections. The row''s 3 copies are not in the dossier; still to be found.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: SefosClaimBase.sol:51-84 confirms signer-gated claims; pinned reads establish funding and a live signer, and setClaimSigner permits owner rotation. No duplicate exists."
  claims: "b095dd104ae0e135e89ebe9fb6ab5b71c042eb0b56898e50f36276edc3d0936d"
related: []
---

## What happens

SynedrionAI's SEFOS claim contract pays SEFOS only for a claim signed by one stored signer key. It holds 100,000 SEFOS and its signer is set, so claims are live. If that signer's account takes real code, every claim reverts until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xf49d611783b643f9d84fc321125e183c348655f7#code) pays only if ECDSA recovers the stored claimSigner; the owner can replace it with setClaimSigner.

## Reviewer notes

### Mechanism

claim (SefosClaimBase.sol 51-84) requires a nonzero amount, an unexpired deadline and an unused claim id, hashes (caller, amount, campaignId, deadline) as EIP-712 typed data, recovers the signer with OpenZeppelin 5.6.1 ECDSA.recover (line 75) and requires it to equal the stored claimSigner (line 77); it then marks the claim and sends SEFOS to the caller (line 81). Under EIP-8151 ecrecover returns zero for a signer whose account has real code; tryRecover turns zero into InvalidSignature (ECDSA.sol 190-192) and recover reverts with ECDSAInvalidSignature() (126, 276-277), so every claim reverts. There is no ERC-1271 path. setClaimSigner (100-107, onlyOwner) replaces the key; the owner 0xb2eb...370a has no code and has sent 21 transactions. The signer 0x1097...5d2a has no code and nonce 0, so it is presumed live. The contract holds 100,000 SEFOS (token 0xb984...279f, 18 decimals); withdrawSefos (109-113, onlyOwner) lets the owner take any amount out, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claim has none (lines 74-77), only ECDSA recovery compared with claimSigner.
- Ruled out: key-state: claimSigner is set to 0x1097a49a045757bf71b9c86a8c588ea96c4e5d2a, an account with no code at the block.
- Ruled out: setter: setClaimSigner is onlyOwner and the owner is an account with no code that has sent 21 transactions, so the key can be replaced.
- Ruled out: path closed: the contract has no pause, holds 100,000 SEFOS and its signer is set, so the signed path is live, not dormant or closed.
- Ruled out: a direct path for claimants: claim needs the signer's signature; the owner can send SEFOS out with withdrawSefos, which is the owner acting, not a claimant claiming.
- Ruled out: breaks by itself: recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names copies of this code, but the dossier lists none; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
