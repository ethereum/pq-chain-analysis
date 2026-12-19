---
id: stakevault-06fc6b2b-rotate-signer-before-migrating
format: 2
title: StakeVault's backend signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Stake and claim stop if the backend key moves to real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  name: StakeVault
  code: verified
  code_url: https://etherscan.io/address/0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 786
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the backend signer with setRootSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  file: contracts/StakeVault.sol
  lines:
  - 316
  - 321
  has: return hash.recover(_signature) == rootSigner;
  says: the signature is recovered with ECDSA and compared with the stored rootSigner
  for:
  - evidence-1
  - justification
  - what
- id: stakemod
  source: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  file: contracts/StakeVault.sol
  lines:
  - 168
  - 177
  has: onlyStakeBackendVerified(_signature, amount, interestRate, startTime)
  says: stake requires the backend signature
  for:
  - justification
  - what
- id: claimmod
  source: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  file: contracts/StakeVault.sol
  lines:
  - 212
  - 214
  has: onlyClaimBackendVerified(_signature) onlyEOA
  says: claim requires the backend signature
  for:
  - justification
  - what
- id: setter
  source: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  file: contracts/StakeVault.sol
  lines:
  - 157
  - 162
  has: rootSigner = _newRootSigner;
  says: the default admin can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  slot: '0x3'
  is: '0x0000000000000000000000007ea8cd1231117a9743711bf963fd6379e451515d'
  says: the stored signer is set
  for:
  - action
  - what
- id: signercode
  code: '0x7ea8cd1231117a9743711bf963fd6379e451515d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: admin
  call: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x21dcAdd6D3203fb94b63437b49c26Ca7d71AfC67'
  says: a live account holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0x21dcadd6d3203fb94b63437b49c26ca7d71afc67'
  is: 9
  says: the admin has sent transactions
  for:
  - notes
- id: deposit
  source: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  file: contracts/StakeVault.sol
  line: 195
  has: usdt.safeTransferFrom(msg.sender, address(this), amount);
  says: stakers deposit their own USDT
  for:
  - what
  - whose
- id: payout
  source: '0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3'
  file: contracts/StakeVault.sol
  line: 240
  has: usdt.safeTransfer(msg.sender, totalClaimableAmount);
  says: claim pays stakers in USDT
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06fc6b2b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakeVault (verified): stake and claim accept only an ECDSA signature from the stored root signer
    (line 320), no ERC-1271; the default admin, a live key account, replaces it with setRootSigner. Impact liveness:
    the vault manager can still withdraw without a signature. Holds about 787 USDT of stakers'' money. Re-rated
    from LOW to INFORMATIONAL PQ-17, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake and claim compare a plain ECDSA recovery with the stored rootSigner, which a live single EOA admin can replace with setRootSigner; PQ-17 INFORMATIONAL with liveness impact is right, and every claim is backed by a passing check."
  claims: "98eabc01d51ed782a0185e0d49f71eb44fa15c88b057348611d190ec59b36aaf"
related: []
---

## What happens

Users stake USDT and claim earnings only with a signature from one backend key that the contract stores. If that key's account takes real code, stake and claim revert; an EIP-7702 delegation keeps working. The admin can set a new key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3#code) recovers the signature with ECDSA and compares it with the stored rootSigner.
- [setRootSigner](https://etherscan.io/address/0x06fc6b2b3babf88fe5394ae3d3d259375da7ffd3#code) lets the default admin replace the signer.

## Reviewer notes

### Mechanism

stake and claim run the modifiers onlyStakeBackendVerified and onlyClaimBackendVerified (lines 63-89), which hash this address, the caller and the stake terms, and call isValidSignature (lines 316-321): ECDSA recover compared with rootSigner (storage slot 3, set to 0x7ea8cd1231117a9743711bf963fd6379e451515d at the block, an account with no code). setRootSigner (lines 157-162) lets DEFAULT_ADMIN_ROLE replace it; the one admin at the block is 0x21dcadd6d3203fb94b63437b49c26ca7d71afc67, an account with no code and nine sent transactions. withdraw (lines 293-306), for VAULT_MANAGER_ROLE (held by the same admin account), moves all ETH and USDT out without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature compares only the ECDSA recovery (lines 316-321).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through a staticcall forwarding all gas.
- Ruled out: a direct call by the key holder: stake and claim check the signature over msg.sender, and the signer has no function of its own; the vault manager's withdraw moves funds out without it.
- Ruled out: a proxy or copies: the code is not upgradeable and no proxy, delegate or copy runs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
