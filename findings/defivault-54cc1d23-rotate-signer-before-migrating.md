---
id: defivault-54cc1d23-rotate-signer-before-migrating
format: 2
title: DefiVault backend signer must be rotated before it takes real code
status: candidate
severity: INFORMATIONAL
justification: A stored backend signer is compared with a recovered address; the signer account is read with no
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  name: DefiVault
  code: verified
  code_url: https://etherscan.io/address/0x54cc1d2352576417a04b8e0647a02ab78c644475#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 16
  has: contract DefiVault is AccessControlEnumerable, ReentrancyGuard {
  says: the contract is named DefiVault
  for:
  - name
- id: compare
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  lines:
  - 344
  - 349
  has: return hash.recover(_signature) == rootSigner;
  says: 'whole function: the recovered address is compared with rootSigner'
  for:
  - evidence-1
  - justification
  - what
- id: dep
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 179
  has: onlyDepositBackendVerified(
  says: the deposit modifier calls the signature check
  for:
  - what
- id: claim
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 244
  has: onlyClaimBackendVerified(_signature)
  says: the claim modifier calls the signature check
  for:
  - what
- id: ref
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 296
  has: onlyClaimBackendVerified(_signature)
  says: the referral claim function carries the claim modifier
  for:
  - what
- id: setter
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  lines:
  - 157
  - 162
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setRootSigner is guarded by DEFAULT_ADMIN_ROLE
  for:
  - what
- id: signer-slot
  storage: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  slot: '0x3'
  is: '0x0000000000000000000000009848f203b700a9709de7ffb171aa086046d2ee5a'
  says: the stored signer is 0x9848f203b700a9709de7ffb171aa086046d2ee5a
  for:
  - what
- id: signer-code
  code: '0x9848f203b700a9709de7ffb171aa086046d2ee5a'
  is: empty
  says: the signer account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x9848f203b700a9709de7ffb171aa086046d2ee5a'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: isv-h
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 344
  has: function isValidSignature(
  says: header of isValidSignature
  for:
  - evidence-1
- id: dep-h
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 168
  has: function deposit(
  says: header of deposit
  for:
  - what
- id: claim-h
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 242
  has: function claim(
  says: header of claim
  for:
  - what
- id: ref-h
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 294
  has: function claimReferralReward(
  says: header of claimReferralReward
  for:
  - what
- id: setter-h
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 157
  has: function setRootSigner(
  says: header of setRootSigner
  for:
  - what
- id: dep-sig
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 73
  has: if (!isValidSignature(msgHash, _signature))
  says: the deposit modifier calls isValidSignature
  for:
  - what
- id: claim-sig
  source: '0x54cc1d2352576417a04b8e0647a02ab78c644475'
  file: contracts/DefiVault.sol
  line: 81
  has: if (!isValidSignature(msgHash, _signature))
  says: the claim modifier calls isValidSignature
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
- who: r-0x54cc1d23, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored backend signer is compared with a recovered address; the signer
    account is read with no code. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: isValidSignature (344-349) returns hash.recover(sig)==rootSigner; deposit, claim, claimReferralReward carry the modifiers (lines 73, 81, 179, 244, 296); setRootSigner is onlyRole(DEFAULT_ADMIN_ROLE) (157-162); slot 3 holds 0x9848...ee5a with no code and nonce 0. The card states plainly that whether the signed path can run was not read and keeps it as an open question of a candidate."
  claims: "e25023f7c60c43a2ed46d98519cf0fa5a63271330faf804acf8f9e86b5220ef8"
related: []
---

## What happens

deposit, claim and claimReferralReward carry a modifier that compares a recovered address with the stored signer. Storage slot 3 holds an address with no code and no sent transactions; setRootSigner is guarded by DEFAULT_ADMIN_ROLE. Whether the signed path can run now was not read here.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x54cc1d2352576417a04b8e0647a02ab78c644475#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

compare: the whole function recovers with ECDSA and compares the result with rootSigner. dep, claim, ref: the three signed functions. setter: the replacement function and its guard. signer-slot, signer-code, signer-nonce: the current signer and its state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the whole isValidSignature function (check compare) has no call to a signer contract.

### Questions

- Whether the signed functions can run (deposit and claim guards beyond the signature) was not read in full.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
