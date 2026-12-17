---
id: caller-00529bcc-signed-shortcut-lost
format: 2
title: Caller's signed calls stop working for signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a signer that moves its account to real code; the direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  name: Caller
  code: verified
  code_url: https://etherscan.io/address/0x00529bcc11f0284ca2af26878dce6592bb42d3ca#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell signers to use callBatched or callAs instead of callSigned before their accounts take real code.
evidence_level: source
checks:
- id: signed
  source: '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  file: src/Caller.sol
  lines:
  - 219
  - 220
  has: require(signer == sender, "Invalid signature");
  says: callSigned accepts the call only when the recovered signer is the named sender
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with ecrecover and asks no ERC-1271
  for:
  - evidence-1
  - what
- id: batched
  source: '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  file: src/Caller.sol
  lines:
  - 251
  - 254
  has: returnData[i] = _call(sender, call.target, call.data, call.value);
  says: callBatched makes the same calls for the direct caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: callas
  source: '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  file: src/Caller.sol
  lines:
  - 186
  - 189
  has: require(isAuthorized(sender, authorized), "Not authorized");
  says: callAs makes the call for a sender when the caller is one the sender authorized
  for:
  - action
  - evidence-2
  - what
- id: authorize
  source: '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  file: src/Caller.sol
  lines:
  - 136
  - 139
  has: require(_getAuthorizedSet(sender).add(user), "Address already is authorized");
  says: a sender authorizes another address itself by a direct call
  for:
  - action
  - evidence-2
- id: forwarder
  call: '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x00529bcc11f0284ca2af26878dce6592bb42d3ca'
  is: true
  says: the contract trusts itself as forwarder, so its own functions run for the sender it appends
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
- who: r-00529bcc, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Caller (ERC-2771 forwarder): callSigned recovers the user''s ECDSA signature with no ERC-1271 or
    code-size branch, while callBatched, callAs and authorize stay open by direct call: PQ-19, INFORMATIONAL. No
    owner, pause or upgrade; it is its own trusted forwarder at the block. Candidate: which contracts trust it and
    whether callSigned was used need logs. Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: callSigned needs ECDSA.recover==sender (Caller.sol:219-220, ecrecover only, ECDSA.sol:152); callBatched/callAs reach the same _call directly (251-254, 186-189)"
  claims: "63f09d3c202ba327f115bdaaaaed0885f8f539dce7cb732caab5ce31974c182e"
related: []
---

## What happens

Caller makes a call on a user's behalf when the user signs it with ECDSA, calls directly, or authorizes another address. A user whose account takes real code loses the signed path and keeps the direct ones; an EIP-7702 delegation keeps working.

## Evidence

- [callSigned](https://etherscan.io/address/0x00529bcc11f0284ca2af26878dce6592bb42d3ca#code) recovers the signature with ECDSA and requires the signer to be the named sender.
- [callBatched](https://etherscan.io/address/0x00529bcc11f0284ca2af26878dce6592bb42d3ca#code) acts for the direct caller and callAs for an address the sender authorized, with no signature.

## Reviewer notes

### Mechanism

callSigned (Caller.sol, lines 203-223) checks the deadline, takes and increments nonce[sender], hashes a CallSigned EIP-712 message and recovers it with OpenZeppelin ECDSA.recover (r, vs), which calls ecrecover forwarding all gas (ECDSA.sol line 152). It requires the recovered address to equal sender, then calls the target with sender appended as the ERC-2771 sender. The same _call is reached by callBatched (lines 245-256), with the direct caller as sender, and by callAs (lines 181-190), when the caller is in the sender's authorized set, which the sender fills itself through authorize (lines 136-140). The contract is its own trusted forwarder (isTrustedForwarder(self) is true at the block), so authorize, callAs and callSigned can also be reached through callBatched. No ERC-1271 path. No owner, no pause and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for senders with code: callSigned has none (lines 203-223) and the library recovers with ecrecover only.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all gas, so nothing here breaks under EIP-8151 with nobody migrating.
- Ruled out: a proxy: the tool found no proxy slots, no DELEGATECALL and no upgrade selector; the dossier lists no copies of this code.

### Questions

- Which contracts accept this Caller as their ERC-2771 trusted forwarder, and has any user called callSigned here? Only logs (CalledSigned, CalledAs) show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
