---
id: keep-0e1b6bdc-signed-shortcut-lost
format: 2
title: Keep holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  name: Keep
  code: verified
  code_url: https://etherscan.io/address/0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before moving an account to real code, approve and delegate by direct call (setApprovalForAll, delegate),
  not by signature.
evidence_level: source
checks:
- id: clone-target
  bytecode: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  has: 735f03ead9e0b81a9cfa982f5288b184ee678e391d5af4
  says: the clone delegatecalls the Keep implementation 0x5f03ead9e0b81a9cfa982f5288b184ee678e391d with all gas
  for:
  - what
- id: permit-match
  source: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  file: Keep.sol
  line: 416
  has: if (recoveredAddress != owner) revert InvalidSig();
  says: permit requires the ecrecover result to equal the owner and has no other path
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  file: Keep.sol
  line: 418
  has: isApprovedForAll[recoveredAddress][operator] = approved;
  says: permit sets an approval over the signer's own tokens
  for:
  - evidence-1
  - what
  - whose
- id: dbs-recover
  source: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  file: Keep.sol
  line: 567
  has: _delegate(recoveredAddress, delegatee, id);
  says: delegateBySig delegates for the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  file: Keep.sol
  line: 245
  has: isApprovedForAll[msg.sender][operator] = approved;
  says: setApprovalForAll sets the same approval for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  file: Keep.sol
  line: 522
  has: _delegate(msg.sender, delegatee, id);
  says: delegate delegates for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: live-quorum
  call: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  fn: quorum()(uint120)
  is: '2'
  says: the Keep is initialized with a quorum of 2
  for:
  - evidence-3
  - what
- id: live-nonce
  call: '0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730'
  fn: nonce()(uint120)
  is: '11'
  says: the Keep has executed 11 operations
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e1b6bdc-s, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Keep, a multisig clone: permit and delegateBySig are ecrecover-only, setApprovalForAll and delegate
    stay open. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig use ecrecover only; setApprovalForAll and delegate do both acts by a direct call: PQ-19, INFORMATIONAL."
  claims: "7065fdc24af5634725582e42e514c3dd10c65857b58b37b9148bde339dccb7f6"
related: []
---

## What happens

This Keep multisig lets its token holders approve an operator by signed permit and delegate votes by signed delegateBySig, both checked with ECDSA only. A holder whose account takes real code loses both; setApprovalForAll and delegate by direct call still work; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730#code) act only for the address ecrecover returns, with no ERC-1271 path.
- [setApprovalForAll and delegate](https://etherscan.io/address/0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730#code) do the same for the caller, with no signature.
- [The Keep](https://etherscan.io/address/0x0e1b6bdc6367728a41486b1d3ac13f29bdf2c730#readContract) is in use: its quorum is 2 and its nonce 11.

## Reviewer notes

### Mechanism

The address is a 132-byte clone that delegatecalls the Keep implementation 0x5f03ead9e0b81a9cfa982f5288b184ee678e391d, whose verified source is Keep.sol. permit (lines 376-422) recovers the signer of a Permit message with ecrecover, requires it to equal owner (line 416) and sets isApprovedForAll for it (line 418). delegateBySig (lines 525-568) recovers the signer of a Delegation message with ecrecover, checks its nonce and calls _delegate for the recovered address (line 567). Neither asks the owner through ERC-1271. Under EIP-8151 an account with real code no longer recovers, so both revert InvalidSig for it. setApprovalForAll (line 245) and delegate (line 522) do the same for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The multisig's own execute path: _recoverSig falls back to ERC-1271 isValidSignature when the recovered address differs from the signer (lines 1182-1225), so a signer with real code can still sign through its wallet; and the recovery staticcall forwards gas() (line 1163-1164), so no gas amount is fixed.
- Ruled out: A locked or rechecked signature: permit and delegateBySig act at once for the signer; no other party holds a signature that the contract checks later.
- Ruled out: A 2,300-gas exit: neither path moves ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
