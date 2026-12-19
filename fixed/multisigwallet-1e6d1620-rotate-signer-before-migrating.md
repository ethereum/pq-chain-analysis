---
id: multisigwallet-1e6d1620-rotate-signer-before-migrating
format: 2
title: Wallet owners must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until owners move to real code; the owners can still swap owner keys by a signed call to the
  wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  name: MultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0x1e6d16200f6f11ccae434d212ba602f0af745b22#code
  copies: 5
  family: 0f803eb70520928020d77cc5aad9979b
  upgradeable: 'no'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace an owner with addSigner and removeSigner before that owner's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  file: contracts/MultiSigWallet.sol
  line: 192
  has: address recovered = recover(_hash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  file: contracts/MultiSigWallet.sol
  lines:
  - 198
  - 207
  has: if (validSignatures < signaturesRequired) {
  says: only recovered stored owners count, and the count must reach signaturesRequired
  for:
  - evidence-1
  - justification
  - what
- id: inc
  source: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  file: contracts/MultiSigWallet.sol
  line: 187
  has: nonce++;
  says: every executed call increments the nonce
  for:
  - what
- id: add
  source: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  file: contracts/MultiSigWallet.sol
  lines:
  - 106
  - 117
  has: onlySelf
  says: addSigner adds an owner, only through a call the wallet makes to itself
  for:
  - action
  - justification
- id: remove
  source: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  file: contracts/MultiSigWallet.sol
  lines:
  - 127
  - 137
  has: _removeOwner(oldSigner);
  says: removeSigner removes an owner, only through a call the wallet makes to itself
  for:
  - action
  - justification
- id: req
  call: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  fn: signaturesRequired()(uint256)
  is: '2'
  says: two owner signatures are required
  for:
  - what
- id: nonce0
  call: '0x1e6d16200f6f11ccae434d212ba602f0af745b22'
  fn: nonce()(uint256)
  is: '0'
  says: the wallet has executed no call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e6d1620, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 2-of-4 MultiSigWallet (verified): executeTransaction needs ECDSA signatures from two owners,
    no ERC-1271; owners are replaced by a signed call to the wallet itself. One owner, 0x1246…, already has code
    and cannot sign; three keys remain. Impact funds-locked: executeTransaction is the only exit, so owners who
    migrate unprepared below two signers lock the funds. Re-rated from LOW to INFORMATIONAL PQ-17, as the author
    found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by its checks: ECDSA recovery, owner-only counting toward a threshold of 2, onlySelf addSigner/removeSigner as the rotation path, nonce 0; INFORMATIONAL PQ-17 migration notice with funds-locked impact (wallet holds ETH) follows the rules."
  claims: "11e623747ba89072e03dfac3a3ad3448490ce5161948685665fd009c9950e0f5"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This multisig wallet runs a call only when at least two of its owners sign it with ECDSA. An owner whose account takes real code no longer counts; an EIP-7702 delegation keeps working. It has never run a call.

## Evidence

- [executeTransaction](https://etherscan.io/address/0x1e6d16200f6f11ccae434d212ba602f0af745b22#code) recovers each signature with ECDSA and counts those of stored owners.

## Reviewer notes

### Mechanism

executeTransaction (MultiSigWallet.sol 179-225) is callable by an owner; it recovers each signature over the wallet's hash with ECDSA (line 192, recover at 251), counts recovered addresses in isOwner (198-199) and requires signaturesRequired of them (206). addSigner and removeSigner (106-145) are onlySelf, so they run only through executeTransaction with the owners' signatures. At the block signaturesRequired is 2 and the wallet has 4 owners; owner 0x34aa... holds an EIP-7702 delegation, owner 0x1246... already has real code and cannot sign; the other two have no code. The wallet's nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: executeTransaction has none (lines 191-204).
- Ruled out: a fixed gas for the recovery: it uses OpenZeppelin ECDSA, which calls the precompile with all gas.
- Ruled out: a direct call by an owner without signatures: executeTransaction requires signaturesRequired valid signatures even from an owner (line 206).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
