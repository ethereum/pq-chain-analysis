---
id: tedpoft-7b89d95d-signed-shortcut-lost
format: 2
title: TEDP holders whose accounts take real code lose permit but keep approve
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36'
  name: TedpOFT
  code: verified
  code_url: https://etherscan.io/address/0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5b72ac1cb423896e372960da7abf1cfb03e74c2d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders with a direct approve call once a holder's account moves to real code, as permit then stops
  working.
evidence_level: source
checks:
- id: permit
  source: '0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 50
  has: function permit(
  says: the token has the permit function of OpenZeppelin's ERC20Permit
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: approve
  source: '0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selpermit
  selector: '0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit selector
  for:
  - what
- id: paused
  call: '0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b89d95d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TedpOFT: OpenZeppelin permit is ECDSA only, beside approve for the caller; not paused. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the owner (recover); approve direct (approve); not paused (paused)"
  claims: "749cdf784f78619abb06d01daa53715e63a86228477d52996af3743b3a635a15"
related: []
---

## What happens

This TEDP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. The token is not paused at the block.

## Evidence

- [permit](https://etherscan.io/address/0x7b89d95dbe3c97c40c898d9adbc7e8f76bd99f36#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the same allowance for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) checks the deadline, uses the owner's nonce, recovers the signer of the EIP-712 digest with ECDSA.recover and reverts unless it equals the owner, then calls _approve. ECDSA.recover calls the ecrecover precompile with all remaining gas (ECDSA.sol line 148). approve (ERC20.sol lines 120-124) calls _approve for msg.sender with no signature. The pause in TedpOFT overrides _update, _debit and _credit only (TedpOFT.sol lines 61-84); _approve (ERC20.sol lines 273-284) does not go through _update, so neither permit nor approve depends on the pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit.sol lines 42-65).
- Ruled out: another recovery: the only ECDSA.recover call in the verified source outside test files is in permit; the bridge messages come from the LayerZero endpoint, not from signatures.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 148), and the dossier lists no replay that fails.
- Ruled out: a rated issue: permit uses its signature in the same call, so no other party holds a signature that is checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
