---
id: usdz-6cf921ba-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder moving to real code loses permit but keeps approve; no supply exists yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  name: USDz
  code: verified
  code_url: https://etherscan.io/address/0x6cf921baef7b92019dc8995ff51d1f602f669957#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd2a4ed23726320bf6a9cdc3eee0d6068091c1dc3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to approve spenders by calling approve, not permit, once their account takes real code.
evidence_level: onchain
checks:
- id: name
  call: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  fn: name()(string)
  is: Izun USD
  says: the token's name is Izun USD
  for:
  - what
- id: supply
  call: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is zero at the block
  for:
  - evidence-3
  - justification
  - what
- id: recover
  source: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers its signer with ECDSA and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  file: ERC20Permit.sol
  line: 51
  has: if (block.timestamp > deadline) {
  says: permit refuses an expired deadline
  for:
  - notes
- id: nonce
  source: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  file: ERC20Permit.sol
  line: 55
  has: _useNonce(owner)
  says: permit uses and increments the owner's nonce
  for:
  - notes
- id: ecrecover
  source: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  file: ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery is the ecrecover precompile
  for:
  - what
- id: approve-src
  source: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  file: ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a plain public function that sets the caller's allowance
  for:
  - action
  - evidence-2
  - what
- id: mint
  source: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  file: USDz.sol
  line: 48
  has: function mint(address account, uint256 amount) external onlyRole(MINTER_ROLE) {
  says: only an account with the minter role can mint
  for:
  - notes
- id: valid
  call: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  data: '0xd505accf0000000000000000000000007c200470fcb74c2b3ac3fb234855f4a90fed9742000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001b469624a34320d3e37540f78a201a34d30cf692e3dbb312a47ea5c2601881422d3c943190b88b57a94dc9770a5facad8ac14a290c02400dc35335808bc225c49c'
  is: 0x
  says: permit succeeds today for a valid signature by the owner's key (a throwaway key, nonce 0, far deadline)
  for:
  - notes
- id: wrong
  call: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  data: '0xd505accf0000000000000000000000007c200470fcb74c2b3ac3fb234855f4a90fed9742000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bfde1493de10e7f47630066270bcbf5ac0104cff805ce191c484fa5683bf53feb41b2d677301e5215d92d64078cf2d8e983f19b1b46213e5de8d971ffed0d07b5'
  reverts_with: '0x4b800e46'
  says: the same permit signed by a different key is refused with the invalid-signer error
  for:
  - evidence-1
- id: stubowner
  call: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000057b0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001ba3d5c266eb84510541c7dfed4de62c0e36fc3763082609556c3bcd823bd26b7265c03064ba4c09b2749bf3116f6cd61f5a7f4ea0d2fa040ca9f17b407277a831'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'an owner whose code answers the ERC-1271 magic value is still refused when the signature is by another
    key: permit never asks the account'
  for:
  - evidence-1
  - justification
  - what
- id: approve-stub
  call: '0x6cf921baef7b92019dc8995ff51d1f602f669957'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x00000000000000000000000000000000000057b0'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: true
  says: an account with code can call approve itself and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cf921ba, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled under the gate''s rule on confirmed cards (#2224): the draft keeps the same text and
    checks; value.whose stays empty because no check shows whose money is at stake, so the card carries that as
    a question and is a candidate; the author''s, refuter''s and reviewer''s earlier verdicts on the claims stand
    (a new reviewer verdict is recorded for the candidate).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover only (ERC20Permit.sol:59, ECDSA.sol:190); ERC-1271 stub owner refused, approve works from code, supply 0 (dormant), as stated"
  claims: "65ca238fdc058283949ce2a49b681df36f546a7ea39a9bbb46b2bb3db2208d84"
related: []
---

## What happens

Izun USD lets a holder approve a spender by signed permit or by calling approve. Permit trusts ecrecover alone; it never asks an account's own code (ERC-1271). A holder whose account takes real code loses permit, not approve. No supply exists yet.

## Evidence

- [permit](https://etherscan.io/address/0x6cf921baef7b92019dc8995ff51d1f602f669957#code) recovers its signer with ECDSA and reverts unless it is the owner; an owner with code that answers ERC-1271 is refused the same way.
- [approve](https://etherscan.io/address/0x6cf921baef7b92019dc8995ff51d1f602f669957#code) sets an allowance for the caller and works from an account with real code.
- [totalSupply](https://etherscan.io/address/0x6cf921baef7b92019dc8995ff51d1f602f669957#readContract) is zero at the block: no holder exists yet.

## Reviewer notes

### Mechanism

Permit checks the deadline (deadline) and a nonce (nonce), recovers the signer with ecrecover (recover, ecrecover) and reverts unless it equals the owner. A valid signature passes today (valid); a wrong signer is refused (wrong), and so is an owner whose code answers ERC-1271 (stubowner), so account code is never asked. Approve works from an account with code (approve-src, approve-stub). Mint needs a minter role (mint). Supply is zero (supply): the path is live for a valid signature but no holder exists, so it is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: the stub owner answering the magic value is refused (stubowner).
- Ruled out: Funds at risk today: total supply is zero (supply).
- Ruled out: A pause or sale switch on permit: the source guards are the deadline and the nonce (deadline, nonce).

### Questions

- Whose money is at stake is not established: no check shows who holds the token or relies on the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
