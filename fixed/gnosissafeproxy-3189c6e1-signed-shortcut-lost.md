---
id: gnosissafeproxy-3189c6e1-signed-shortcut-lost
format: 2
title: Safe owner loses off-chain signing if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Off-chain owner signatures stop counting once the owner's account has real code; on-chain approval
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5'
  name: GnosisSafeProxy
  code: verified
  code_url: https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code
  proxy_of: '0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving the owner account to real code, approve Safe transactions on chain with approveHash or by
  sending them yourself.
evidence_level: source
checks:
- id: slot0
  storage: '0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5'
  slot: 0
  is: '0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5'
  says: the proxy's slot 0 holds master copy 0x0f32883d
  for:
  - proxy_of
  - what
- id: fallback
  source: '0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5'
  file: GnosisSafeProxy.sol
  line: 36
  has: delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the master copy in slot 0
  for:
  - proxy_of
  - what
- id: version
  call: '0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Safe runs version 1.3.0
  for:
  - what
- id: owners
  call: '0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5'
  fn: getOwners()(address[])
  is:
  - '0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b'
  says: the Safe has one owner
  for:
  - what
- id: threshold
  call: '0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner signature is enough
  for:
  - what
- id: nonce
  call: '0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5'
  fn: nonce()(uint256)
  is: 0
  says: the Safe has executed no transaction
  for:
  - what
- id: owner-eoa
  code: '0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ecrecover
  source: '0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ECDSA signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5'
  file: contracts/GnosisSafe.sol
  line: 301
  has: owners[currentOwner] != address(0)
  says: the recovered address must be a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: an owner that sends the transaction or approved its hash counts without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approvehash
  source: '0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5'
  file: contracts/GnosisSafe.sol
  lines:
  - 333
  - 335
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner approves a hash on chain with approveHash
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3189c6e1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, INFORMATIONAL: the Safe''s one owner can still act on chain with
    approveHash or by sending the transaction itself; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at the block: ecrecover/owner match (GnosisSafe.sol:299,301), v=1 approveHash path (291,333-335), one EOA owner, threshold 1; no other card for this address."
  claims: "1c5e8a956dcf068d2ec9057318d06d9835db75f86e4724eb24767ddef34d524e"
related: []
---

## What happens

This Safe 1.3.0 wallet has one owner, an ordinary account, and a threshold of one; it has executed no transaction yet. It accepts the owner's ECDSA signature, which stops counting if that account takes real code; an EIP-7702 delegation keeps working, and the owner can still approve on chain.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code) recovers the signer with ecrecover and requires it to be a stored owner.
- [The same function](https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code) accepts an owner that sent the transaction itself or approved its hash with approveHash.

## Reviewer notes

### Mechanism

The proxy delegates every call to the master copy stored in slot 0 (GnosisSafeProxy.sol line 36), here 0x0f32883d, verified Safe 1.3.0 source. execTransaction calls checkSignatures, and checkNSignatures (GnosisSafe.sol lines 240-305) reads each 65-byte signature: v=0 asks a contract owner through the legacy isValidSignature(bytes,bytes) (line 285); v=1 accepts an owner that is msg.sender or that approved the hash with approveHash (lines 291, 333-335); v>30 and v=27/28 recover with ecrecover (lines 295, 299) and require a stored owner (line 301). Under EIP-8151 an owner whose account has real code no longer recovers, so its ECDSA signature fails GS026; the v=1 path still works for it. swapOwner (OwnerManager.sol line 94) is authorized, so the Safe itself can replace the owner through an executed transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A rated break with nobody migrating: the owner is an account without code at the block, and checkNSignatures forwards all gas to ecrecover, so nothing fails until the owner moves to real code.
- Ruled out: A lock: the v=1 branch (line 291) lets the owner send execTransaction itself or pre-approve with approveHash (lines 333-335), so the Safe does not refuse an owner with real code.
- Ruled out: An unset Safe: getOwners returns one owner and getThreshold returns 1 at the block, read through the proxy.
- Ruled out: The quantum exposure of the owner's ECDSA key is a separate wallet-owner-keys question, not this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
