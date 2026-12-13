---
id: yamdelegator-0aacfbec-signed-shortcut-lost
format: 2
title: YAM holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  name: YAMDelegator
  code: verified
  code_url: https://etherscan.io/address/0x27c5736b49b89d4765d03734a0a51c461f09672d#code
  proxy_of: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  copies: 2
  family: 663fb034ea3bca772c4f7d08ebdb4e1d
  upgradeable: 'yes'
  admin: '0x26881eacc00bcccd7c4ebe14bd7840dd989bf982'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 121
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  slot: '0x12'
  is: '0x00000000000000000000000027c5736b49b89d4765d03734a0a51c461f09672d'
  says: the proxy's implementation slot holds YAMDelegate3's address
  for:
  - proxy_of
- id: impl
  call: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  fn: implementation()(address)
  is: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  says: the token delegates to YAMDelegate3
  for:
  - proxy_of
  - what
- id: gov
  call: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  fn: gov()(address)
  is: '0x26881eacc00bcccd7c4ebe14bd7840dd989bf982'
  says: the gov that may replace the implementation
  for:
  - admin
  - upgradeable
- id: gov-live
  nonce: '0x26881eacc00bcccd7c4ebe14bd7840dd989bf982'
  is: 62
  says: the gov account has sent 62 transactions
  for:
  - notes
- id: gov-eoa
  code: '0x26881eacc00bcccd7c4ebe14bd7840dd989bf982'
  is: empty
  says: the gov is an account without code
  for:
  - notes
- id: set-impl
  source: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  file: YAMDelegator.sol
  lines:
  - 444
  - 452
  has: 'require(msg.sender == gov, "YAMDelegator::_setImplementation: Caller must be gov");'
  says: the gov can replace the implementation
  for:
  - admin
  - upgradeable
- id: symbol
  call: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  fn: symbol()(string)
  is: YAM
  says: the token is YAM
  for:
  - what
- id: supply
  call: '0x0aacfbec6a24756c20d41914f2caba817c0d8521'
  fn: totalSupply()(uint256)
  is: '15167214182237595539474407'
  says: 'the token has a supply at this address: it is in use'
  for:
  - notes
- id: permit-guard
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  lines:
  - 1236
  - 1247
  has: require(now <= deadline, "YAM/permit-expired");
  says: permit's first guard is the deadline; there is no pause
  for:
  - what
- id: permit-recover
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  line: 1268
  has: require(owner == ecrecover(digest, v, r, s), "YAM/invalid-permit");
  says: permit requires the ECDSA-recovered signer to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  line: 1269
  has: _allowedFragments[owner][spender] = value;
  says: permit sets the holder's own allowance
  for:
  - evidence-1
  - what
  - whose
- id: bysig-recover
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  line: 452
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-guards
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  lines:
  - 453
  - 455
  has: 'require(now <= expiry, "YAM::delegateBySig: signature expired");'
  says: delegateBySig is guarded only by a non-zero signer, its nonce and the expiry
  for:
  - what
- id: bysig-acts
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  line: 456
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
  - whose
- id: approve-body
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  lines:
  - 1188
  - 1192
  has: _allowedFragments[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-body
  source: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  file: YAMDelegate3.sol
  lines:
  - 412
  - 413
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x27c5736b49b89d4765d03734a0a51c461f09672d'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0aacfbec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The YAM token proxy 0x0aacfbec runs YAMDelegate3, whose permit (lines
    1247-1268) and delegateBySig (lines 453-455) accept only an ECDSA signature of the holder, with no ERC-1271
    path, while approve and delegate work directly: PQ-19, INFORMATIONAL. Both signed paths are live (no pause).
    The author stated proxy_of (YAMDelegate3, from slot 0x12 and implementation()), upgradeable and the gov admin,
    each backed by a check, since the scaffold read none. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (YAMDelegate3.sol:1268) and delegateBySig (:452) need ecrecover, approve/delegate act for msg.sender; slot 0x12, gov() and gov's empty code, nonce 62 re-read"
  claims: "15650baa8760a4671a3bde553d33c5f581b61b6ac821180b4340537f899288b9"
related: []
---

## What happens

The YAM token lets a holder approve a spender or delegate its votes with an ECDSA signature, or by calling approve and delegate directly. Both signed paths are open at the block. A holder whose account takes real code loses them; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x27c5736b49b89d4765d03734a0a51c461f09672d#code) requires the ECDSA-recovered signer to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x27c5736b49b89d4765d03734a0a51c461f09672d#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0x27c5736b49b89d4765d03734a0a51c461f09672d#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is a YAMDelegator: every token function delegatecalls the implementation stored in its own slot 0x12 (implementation(), YAMDelegate3 at 0x27c5...672d). permit (YAMDelegate3.sol, line 1236) checks the deadline (line 1247), recovers the signer with ecrecover and requires it to equal owner (line 1268), then sets owner's allowance (line 1269). delegateBySig (line 425) recovers the signatory (line 452), checks it is non-zero, its nonce and the expiry (lines 453-455), and delegates the signatory's votes (line 456). approve (line 1192) and delegate (line 413) act for msg.sender with no signature. No pause flag or phase guards either signed path: the only guards are the deadline, expiry and nonce, so both are live at the block. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's permit reverts and its delegateBySig reverts on the zero signatory; an EIP-7702 delegation still recovers. The gov, an account without code that has sent 62 transactions, can replace the implementation through _setImplementation (YAMDelegator.sol, line 445), so the team could add an ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit and delegateBySig have no such branch.
- Ruled out: another signed function: no function in YAMDelegate3.sol calls ecrecover except permit (line 1268) and delegateBySig (line 452).
- Ruled out: a closed path: the source has no pause flag; permit is guarded only by deadline and nonce, delegateBySig only by nonce and expiry.
- Ruled out: an unused address: totalSupply() is 15,167,214,182,237,595,539,474,407 base units here, and the address was called in 121 transactions in the 90 days to the block; the other copy of the code is its own row.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all gas forwarded, so the higher price breaks nothing by itself; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
