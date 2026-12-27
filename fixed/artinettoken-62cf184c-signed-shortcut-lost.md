---
id: artinettoken-62cf184c-signed-shortcut-lost
format: 2
title: ARNT holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62cf184c1c87a4653f459f9be5095dd967782772'
  name: ArtinetToken
  code: verified
  code_url: https://etherscan.io/address/0x62cf184c1c87a4653f459f9be5095dd967782772#code
  copies: 2
  family: e49ff3094f5613ccd99cec05b90a7e55
  upgradeable: 'no'
  admin: '0x2fcc9b76329c46b415d013b72499fe368dc27975'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve directly once their accounts take real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x62cf184c1c87a4653f459f9be5095dd967782772'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x62cf184c1c87a4653f459f9be5095dd967782772'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the holder, then sets the holder's allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x62cf184c1c87a4653f459f9be5095dd967782772'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: approve
  source: '0x62cf184c1c87a4653f459f9be5095dd967782772'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 129
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: supply
  call: '0x62cf184c1c87a4653f459f9be5095dd967782772'
  fn: totalSupply()(uint256)
  is: '100007090000000000000000000'
  says: the token has about 100,007,090 ARNT in circulation at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-62cf184c, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ArtinetToken: permit is ECDSA-only, approve stays open. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered signer to equal the holder; approve needs no signature: only the signed approval is lost. PQ-19, INFORMATIONAL."
  claims: "48468e80e7833ad9c513665a5fc2f42fd511a3e354763d8e76839710b0593601"
related: []
---

## What happens

The Artinet Token (ARNT) lets a holder grant an allowance by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer sign a permit; approve keeps working, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x62cf184c1c87a4653f459f9be5095dd967782772#code) recovers the signer with ECDSA and requires it to equal the holder; approve needs no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 44-67) hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (which calls ecrecover, ECDSA.sol line 148), reverts unless the signer equals the named owner, and then sets the allowance. There is no ERC-1271 branch. approve (ERC20.sol lines 127-131) sets the same allowance for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder while approve still works; an EIP-7702 delegation still recovers. Under the amended text a wallet that vouches for the signature in the same transaction makes permit work again. The token holds no ETH or priced tokens, and has a supply of about 100,007,090 ARNT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit lines 44-67).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: a proxy or upgrade path: the scaffold found no proxy slots and no delegatecall; ArtinetToken adds only an owner-only mint (lines 20-22), which does not touch permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
