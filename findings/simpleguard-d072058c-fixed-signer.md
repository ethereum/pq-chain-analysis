---
id: simpleguard-d072058c-fixed-signer
format: 2
title: SimpleGuard stops approving callers if its fixed key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed compliance key''s account takes real code, callers lose their approvals; they cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  name: SimpleGuard
  code: verified
  code_url: https://etherscan.io/address/0xd072058c5ebfa51df23476a7be1f8588d0c30bc5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e7e51e0cc1edfdce70b0f3be98683cd41dcd609'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the compliance account free of real code, or deploy a new SimpleGuard with a new compliance key first.
evidence_level: source
checks:
- id: recover
  source: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  file: src/SimpleGuard.sol
  line: 44
  has: address _signer = ecrecover(keccak256(_message), _v, _r, _s);
  says: confirmPendingCaller recovers the signer of keccak256(message) with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  file: src/SimpleGuard.sol
  line: 46
  has: if (_signer != compliance) revert NotCompliance();
  says: the recovered signer must equal the stored compliance address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  source: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  file: src/SimpleGuard.sol
  line: 50
  has: complianceCount[_caller]++;
  says: each accepted signature adds one confirmation for the pending caller
  for:
  - what
- id: approve
  source: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  file: src/SimpleGuard.sol
  lines:
  - 52
  - 54
  has: if (complianceCount[_caller] == 3) {
  says: the third confirmation marks the caller approved
  for:
  - what
- id: pending
  source: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  file: src/SimpleGuard.sol
  lines:
  - 27
  - 30
  has: pendingCallers[_caller] = true;
  says: only the owner can mark a caller pending with approvePendingCaller
  for:
  - evidence-3
  - what
- id: ctor
  source: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  file: src/SimpleGuard.sol
  lines:
  - 22
  - 25
  has: compliance = _compliance;
  says: the constructor writes the compliance address at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: public
  source: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  file: src/SimpleGuard.sol
  lines:
  - 33
  - 46
  has: function confirmPendingCaller(address _caller, bytes calldata _signature, bytes calldata _message) external
    {
  says: confirmPendingCaller is external and recovers the signer of keccak256 of the message alone
  for:
  - justification
  - notes
  - what
- id: no-1271
  bytecode: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: compliance
  call: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  fn: compliance()(address)
  is: '0x5f69044cb194bce97489250f11f5c4f8c3e1f5d0'
  says: the stored compliance address at the block is 0x5f69044cb194bce97489250f11f5c4f8c3e1f5d0
  for:
  - action
  - what
- id: stored
  storage: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  slot: '0x1'
  is: '0x0000000000000000000000005f69044cb194bce97489250f11f5c4f8c3e1f5d0'
  says: storage slot 1 holds the compliance address
  for:
  - what
- id: owner
  call: '0xd072058c5ebfa51df23476a7be1f8588d0c30bc5'
  fn: owner()(address)
  is: '0x4e7e51e0cc1edfdce70b0f3be98683cd41dcd609'
  says: the owner at the block is 0x4e7e51e0cc1edfdce70b0f3be98683cd41dcd609
  for:
  - evidence-3
- id: owner-code
  code: '0x4e7e51e0cc1edfdce70b0f3be98683cd41dcd609'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x4e7e51e0cc1edfdce70b0f3be98683cd41dcd609'
  is: 18
  says: the owner account has sent 18 transactions
  for:
  - evidence-3
- id: compliance-code
  code: '0x5f69044cb194bce97489250f11f5c4f8c3e1f5d0'
  is: empty
  says: the compliance account has no code at the block
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d072058c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SimpleGuard 0xd072058c: confirmPendingCaller approves a caller after three ECDSA signatures from
    the compliance key, fixed only in the constructor (no setter, no upgrade); the owner can mark callers pending,
    so the path is live. PQ-17 INFORMATIONAL migration notice, covered by the amended vouch (no unfixed): confirmPendingCaller
    is external over keccak256(message) with no sender binding, so the compliance account can send it itself and
    vouch; the key is nonzero with no code at the block and no ERC-1271 selector exists. Author and refuter agree;
    no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: confirmPendingCaller compares ecrecover to the constructor-fixed compliance key over keccak256(message) with no sender binding, so the key can send it and vouch; covered"
  claims: "3b148672d46113eb4842889365ab7ab6692ec62ca9a1959545cc38e1c2404109"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compliance is set only in the constructor; the caller waiting for approval loses and cannot make the key vouch"
  claims: "0e426696d67505aec2e902f1bc5ce668bd6e020743da20e0cfc73705568c6c96"
related: []
---

## What happens

SimpleGuard approves a caller after three ECDSA signatures from a compliance key fixed at deployment. If that key's account takes real code, confirmations fail: callers waiting for approval lose it, the key does not, and they cannot make it vouch. EIP-7702 delegations still work.

## Evidence

- [verified source](https://etherscan.io/address/0xd072058c5ebfa51df23476a7be1f8588d0c30bc5#code) recovers each confirmation's signer with ECDSA and requires it to equal the stored compliance address.
- [The constructor](https://etherscan.io/address/0xd072058c5ebfa51df23476a7be1f8588d0c30bc5#code) writes the compliance address; no function changes it, and the code never asks that account through ERC-1271.
- The compliance account [0x5f69…f5d0](https://etherscan.io/address/0x5f69044cb194bce97489250f11f5c4f8c3e1f5d0) has no code at the block; the owner, an account with no code that has sent 18 transactions, can mark callers pending.

## Reviewer notes

### Mechanism

SimpleGuard stores owner and compliance, both written only in the constructor (src/SimpleGuard.sol lines 22-25). The owner marks a caller pending with approvePendingCaller (lines 27-31). confirmPendingCaller (lines 33-56) takes a 65-byte signature over keccak256(_message), recovers the signer with ecrecover (line 44), requires it to equal compliance (line 46), marks the signature used (line 48), increments complianceCount[_caller] (line 50), and at 3 sets approvedCallers[_caller] (lines 52-54). canExecute (lines 58-63) consumes the approval and resets the count. The verified source is one 64-line file; compliance is written only at line 24 and owner only at line 23; there is no other function, upgrade path or delegatecall. Under EIP-8151 a recovery returns no address for an account with real code, so a compliance account with real code fails line 46 (compliance is nonzero). confirmPendingCaller is external and its signed digest is keccak256(_message) alone without binding the sender. Amended text: the compliance account could send it and vouch, but the caller who waits for approval loses and cannot make it do so: unfixed third-party. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy), and no function on the path asks the account.
- Ruled out: a failed recovery matching: compliance() is 0x5f69044cb194bce97489250f11f5c4f8c3e1f5d0, nonzero, so the zero address ecrecover returns for an account with real code does not pass line 46 (compliance, match).
- Ruled out: a function that replaces the key or an upgrade: the whole verified source is one 64-line file; compliance is written only in the constructor (ctor), owner only there too, and the tool read no proxy, no DELEGATECALL and no upgrade selector.
- Ruled out: the signed path is live at the block: approvePendingCaller is owner-only and the owner is an account with no code that has sent 18 transactions (owner, owner-code, owner-nonce), so it can mark a caller pending at any time; there is no pause, cap or window.
- Ruled out: a second root issue: the recovered address is compared with the stored compliance address, not the caller or a user, and the call forwards all gas to the precompile, so this is a fixed signer rather than a signed shortcut or a gas limit.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
