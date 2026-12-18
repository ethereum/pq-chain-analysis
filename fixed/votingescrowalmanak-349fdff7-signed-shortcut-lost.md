---
id: votingescrowalmanak-349fdff7-signed-shortcut-lost
format: 2
title: 'ALMANAK vote escrow: signed delegation stops for holders with real code'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  name: VotingEscrowALMANAK
  code: verified
  code_url: https://etherscan.io/address/0x349fdff7768ed8d99107a911ee9d4a77d19dfff4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedcbd26e15c2575c8adede6712461172d4d14adb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 107
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code, and that a direct delegate
  call keeps working.
evidence_level: source
checks:
- id: bysig-fn
  selector: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: delegate(address)
  says: the runtime code has a direct delegate
  for:
  - what
- id: bysig-recover
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 421
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero-address
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0))
  says: a recovery that yields no address is an invalid signature
  for:
  - what
- id: throws
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: an invalid recovery reverts the call
  for:
  - what
- id: expiry
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 419
  has: if (block.timestamp > expiry) revert VotesExpiredSignature(expiry);
  says: the expiry is the caller's own argument
  for:
  - what
- id: nonce
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 432
  has: _useCheckedNonce(signer, nonce);
  says: the signer's current nonce is consumed
  for:
  - evidence-1
  - what
- id: lock-guard
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 435
  has: if (locked[signer].amount == 0) revert NoLockFound();
  says: the signer needs a lock
  for:
  - evidence-1
  - what
- id: bysig-write
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 446
  has: '_delegates[signer] = newDelegate == signer ? address(0) : newDelegate;'
  says: a valid signature sets the signer's delegate
  for:
  - what
- id: direct-fn
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 378
  has: function delegate(address delegatee) external nonReentrant {
  says: delegate is the direct call of the same act
  for:
  - evidence-2
  - what
- id: direct-guard
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 382
  has: if (locked[account].amount == 0) revert NoLockFound();
  says: the direct call has the same lock guard
  for:
  - evidence-2
  - what
- id: direct-write
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 393
  has: '_delegates[account] = newDelegate == account ? address(0) : newDelegate;'
  says: the direct call sets the caller's delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 838
  has: if (_delegators[newDelegate].length() >= MAX_DELEGATORS)
  says: a new delegatee is refused only at 256 delegators, for both paths
  for:
  - what
- id: supply
  call: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: supply()(uint256)
  is: '4420445456516699994202443'
  says: locked amounts exist at the block
  for:
  - evidence-3
  - what
- id: holder-locked
  call: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: locked(address)(int128,uint256)
  args:
  - '0x75e4d3ceec1eda8d6ca93f28d529bad0b5623c92'
  is:
  - '1008578605678450481039726'
  - '1798675200'
  says: this account holds a lock that has not ended
  for:
  - evidence-3
  - what
- id: holder-nonce
  call: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: nonces(address)(uint256)
  args:
  - '0x75e4d3ceec1eda8d6ca93f28d529bad0b5623c92'
  is: '0'
  says: this account has used no signed delegation
  for:
  - what
- id: holder-delegate
  call: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x75e4d3ceec1eda8d6ca93f28d529bad0b5623c92'
  is: 0x
  says: the direct call passes every guard for a locked account
  for:
  - evidence-3
  - justification
  - what
- id: no-lock-delegate
  call: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0xf90e998d'
  says: an account without a lock cannot delegate
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-permit
  selector: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code has no permit
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  file: contracts/VotingEscrowALMANAK.sol
  line: 244
  has: token.safeTransfer(msg.sender, value);
  says: the locked tokens are paid to the account that locked them
  for:
  - whose
- id: tx-use
  tx: '0x88010a689a92ea1323441e7aa36a20699202e1beee404fe53b8e8329a5ac2f9e'
  to: '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  ok: true
  says: a real transaction called the escrow at block 26,406,286
  for:
  - evidence-3
- id: balance
  call: '0xdefa1d21c5f1cbeac00eeb54b44c7d86467cc3a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x349fdff7768ed8d99107a911ee9d4a77d19dfff4'
  is: '4420445456516699994202443'
  says: the escrow holds the locked ALMANAK
  for:
  - evidence-3
  - whose
- id: holder-code
  code: '0x75e4d3ceec1eda8d6ca93f28d529bad0b5623c92'
  is: delegation
  says: the locked account's code is an EIP-7702 delegation, which the change still recovers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-349fdff7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VotingEscrowALMANAK lets a holder delegate votes by ECDSA signature (delegateBySig) or by a direct
    delegate call that does the same write under the same lock guard; no ERC-1271 path. A holder loses only the
    signed way, and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration notice,
    PQ-19). Live at the block (supply 4.42e24, a locked witness whose direct delegate passes every guard; a signature
    with an unused nonce passes recovery and stops only at the lock guard). Refuter agreed; no corrections. Checked
    with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ECDSA against the signer and needs a lock; delegate does the same write for the caller with no signature; live: supply 4.42e24, a locked witness whose delegate passes"
  claims: "684ee4008ace95d5d0076b5767e051e180951e6a6abcf4190937c461115b0ac2"
related: []
---

## What happens

This vote escrow lets a holder delegate voting power by ECDSA signature or by a direct call. The signed path is live: locks exist, and the expiry and nonce gates pass for a locked account. A holder whose account takes real code loses only the signed path; the direct call still works.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x349fdff7768ed8d99107a911ee9d4a77d19dfff4#code) recovers the signer with ECDSA, takes the signer's nonce and needs an active lock; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x349fdff7768ed8d99107a911ee9d4a77d19dfff4#code) sets the caller's own delegate and moves the same votes, with no signature.
- [A locker](https://etherscan.io/tx/0x88010a689a92ea1323441e7aa36a20699202e1beee404fe53b8e8329a5ac2f9e) added to its lock, the escrow holds the locked ALMANAK, and that account's delegate call passes every guard.

## Reviewer notes

### Mechanism

delegateBySig (VotingEscrowALMANAK.sol, lines 411-452) is the contract's only signed function: the source calls ECDSA.recover once, at line 421. Its guards, in order: an expiry the caller supplies (line 419); the EIP-712 recovery, which calls the ecrecover precompile (ECDSA.sol line 148) and reverts when the precompile yields no address (lines 149-151, 172-173); the signer's current nonce (line 432); an active lock on the signer (line 435); a new delegatee is refused only at 256 delegators (line 838), and delegating to oneself skips that. It then writes _delegates[signer] (line 446) and moves the votes (line 449). delegate (lines 378-399) runs the same body for msg.sender, with the same lock guard (line 382) and the same write (line 393). State at block 26,438,999: supply is non-zero, so locks exist; the locker 0x75e4d3ceec1eda8d6ca93f28d529bad0b5623c92 holds 1,008,578.605678450481039726 until 1798675200 with nonce 0, and delegate(0x...01) from it succeeds while an address without a lock reverts NoLockFound. The locker's own account holds an EIP-7702 delegation (0xef0100d2e2...), which the change still recovers; only real code would stop its signatures. No pause, phase or other cap gates the path, so it is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with real code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch.
- Ruled out: a dormant or closed path: no pause, phase or cap in the source; supply is non-zero at the block and a locked account's direct delegate call passes.
- Ruled out: a fixed gas amount (the 3,000-gas trap): the contract has no assembly and no staticcall of its own; it recovers through Solidity's ecrecover builtin, which gives the precompile the call's gas.
- Ruled out: an EIP-7702 delegation counted as real code: it is not; the change still recovers an account whose code is a delegation indicator, and a locker here has one.
- Ruled out: a different root issue: the recovered address is the account itself, not a stored key or a constant, and the same act stays open by a direct call.
- Ruled out: a second signed function or a permit: the source calls ECDSA.recover once and the runtime code has no permit selector.
- Ruled out: another copy of this code in use: the scan lists no proxy and no other direct copy of this code, and the row's copy count is 1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
