---
id: glusd-75a16de6-signed-shortcut-lost
format: 2
title: GLUSD holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for a holder that moves to real code; a direct delegate call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  name: GLUSD
  code: verified
  code_url: https://etherscan.io/address/0x75a16de6c79bf2f76142d673c1afa392b6a61b51#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate with a direct delegate call, not a signature, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  file: GLUSD.sol
  line: 209
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  file: GLUSD.sol
  lines:
  - 210
  - 213
  has: return _delegate(signatory, delegatee);
  says: after the non-zero, nonce and expiry checks, the recovered signer's votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  file: GLUSD.sol
  lines:
  - 192
  - 194
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens are in circulation at the block
  for:
  - evidence-2
  - what
- id: minter
  call: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  fn: minter()(address)
  args: []
  is: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
  says: the minter at the block
  for:
  - what
- id: mint
  source: '0x75a16de6c79bf2f76142d673c1afa392b6a61b51'
  file: GLUSD.sol
  lines:
  - 393
  - 395
  has: function mint(address toAccount, uint256 amount) external minterOnly
  says: the minter can mint new tokens
  for:
  - what
- id: minter-eoa
  nonce: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
  min: 54
  says: the minter account has sent transactions, so its key is live
  for:
  - what
- id: minter-code
  code: '0xa8f7e6d63c30b5a244d2d8180f4f5d13aaf31e25'
  is: empty
  says: the minter account has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-75a16de6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GLUSD: delegateBySig accepts only the holder''s ECDSA signature (no ERC-1271); delegate stays
    open. Supply 0, but the minter (no code, 54 transactions) can mint. LOW to INFORMATIONAL PQ-19. Refuter agrees;
    no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "f1841693b57a22f40c1066ecb70f02e05105a8a693397a6931cd726948b83e8e"
related: []
---

## What happens

GLUSD is a voting token: a holder can delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. No tokens are in circulation; the minter can still mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x75a16de6c79bf2f76142d673c1afa392b6a61b51#code) delegates for the address ecrecover returns; delegate does the same for the caller.
- totalSupply() of the [token](https://etherscan.io/address/0x75a16de6c79bf2f76142d673c1afa392b6a61b51#readContract) is 0.

## Reviewer notes

### Mechanism

delegateBySig (lines 205-214) builds the EIP-712 digest, recovers the signatory with ecrecover, requires it non-zero, its nonce to match and the expiry not passed, then calls _delegate(signatory, delegatee). There is no pause flag, role or other guard on the path. delegate (lines 192-194) calls _delegate(msg.sender, delegatee), the same act without a signature. Under EIP-8151 a holder whose account takes real code recovers to nothing on the signed path and can still call delegate. Supply is 0 at the block; mint (lines 393-395) is open to the minter, an account without code that has sent 54 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: delegateBySig only requires the recovered address to be non-zero (line 210), and the code holds no 0x1626ba7e selector.
- Ruled out: a rated issue: nothing here is a signature another party holds and acts on, and no fixed gas is given to the recovery; the direct delegate keeps the same act open.
- Ruled out: a proxy or upgrade: the tool read no proxy slots and no upgrade function; admin can only set admin, minter and stake modifier (lines 365-386).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
