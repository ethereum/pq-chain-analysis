---
id: contract-3f51cbfa-rotate-signer-before-migrating
format: 2
title: Signed task runs stop if the one signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks for good only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8#code
  proxy_of: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  copies: 2
  family: a4bc488ceb8df0078bfa5c20ab6a731f
  upgradeable: 'yes'
  admin: '0x3c5a430443b463241678d33d781dc69b349af7df'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  has: 6001546001600160a01b0390811691160361044757
  says: the recovered address is compared with the address in slot 1, and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: registry-call
  bytecode: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  has: 630debfda360e41b
  says: the run first asks the registry about the caller (selector 0xdebfda30)
  for:
  - what
- id: registry
  call: '0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8'
  fn: executorRegistry()(address)
  is: '0x3dcd7a136f0a49f3efcc5e215793fa1ce5c400bf'
  says: the registry that approves callers is set
  for:
  - what
- id: signer
  call: '0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8'
  fn: signer()(address)
  is: '0x323a36488f92c545c177808f0752494ce6b9ca4c'
  says: the stored signer in slot 1 at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x323a36488f92c545c177808f0752494ce6b9ca4c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: setter
  bytecode: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  has: 60a01b6001541617600155
  says: setSigner writes the new signer into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig-sel
  selector: '0x64f6d0574633921fb00577ae332e2610f6ae320b'
  fn: setSigner(address)
  says: the code has a setSigner(address) function
  for:
  - action
  - evidence-2
- id: owner
  call: '0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8'
  fn: owner()(address)
  is: '0x3c5a430443b463241678d33d781dc69b349af7df'
  says: the owner that may call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x3c5a430443b463241678d33d781dc69b349af7df'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x3c5a430443b463241678d33d781dc69b349af7df'
  min: 109
  says: the owner has sent 109 transactions, so it is a live key
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f51cbfa-r, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: the EIP-8151 replays of both latest signed runs revert with the signer an EOA;
    the change alone breaks the runs, so a rated finding (likely LOW, sender''s tight gas limit) is missing; justification/title:
    ''works until the signer''s account takes real code'' is false per those replays; the card should state the
    runs already fail under the change at their current gas limit; severity: an INFORMATIONAL notice alone understates
    it; the gas breakage needs its own rated card (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified task contract behind a proxy: runs calls for registry-approved callers only with an
    ECDSA signature of one stored signer (slot 1, no ERC-1271 path); the owner, a live account, replaces it with
    setSigner. PQ-17 migration notice, INFORMATIONAL (was LOW), a candidate (bytecode). Correction after the refuter''s
    objection: the justification no longer says runs work until the signer migrates, and ruled_out now names the
    separate rated card contract-3f51cbfa-sender-gas-limits (PQ-18, LOW), which carries the failure under EIP-8151
    alone that the refuter found in the study''s replays.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; the trusted key is one a live party can replace, so a PQ-17 INFORMATIONAL notice"
  claims: "df1e1151067f604ea74cdcc13f45e32689852c637ceeaf7cf0859e7a35d5e31e"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the run needs the slot-1 signer's ecrecover with no ERC-1271 path, and the live owner (nonce 109) replaces it with setSigner"
  claims: "df1e1151067f604ea74cdcc13f45e32689852c637ceeaf7cf0859e7a35d5e31e"
related: []
---

## What happens

This upgradeable contract runs calls for callers a registry approves, each only with an ECDSA signature of one stored signer key. If that key's account takes real code, every run fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x64f6d0574633921fb00577ae332e2610f6ae320b#code) recovers the signature with ecrecover and requires it to equal the stored signer.
- The [signer](https://etherscan.io/address/0x3f51cbfa16d605a271d06fd8b67a7ab070fd8dd8#readProxyContract) is a key without code; only the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 (UUPS) proxy of unverified code at 0x64f6...320b. Selector 0xf88ffe53 first static-calls the registry in slot 0 (0x3dcd...00bf) with selector 0xdebfda30 and the caller, and reverts unless it answers true. It then hashes the task, recovers the signature through the ecrecover precompile with all remaining gas (OpenZeppelin tryRecover shape), and reverts unless the result equals the address in slot 1 (signer(), 0x323a...ca4c). It marks the task id (slot 2 mapping) and an action id (slot 3 mapping) as used, checks the task's chain id, and calls the task's target with msg.value and the task's data. setSigner(address) (0x6c19e783) is owner-only (OpenZeppelin Ownable 5 namespaced slot) and writes slot 1; the owner can also change the registry and upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no 0x1626ba7e selector, and the recovered address is compared with slot 1 only.
- Ruled out: a fixed gas amount for the recovery: the precompile call gets all remaining gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: a renounced or dead owner: owner() is an account without code that has sent 109 transactions.
- Ruled out: an unset or contract signer: signer() is 0x323a...ca4c, an account without code and nonce 23.
- Ruled out: Both replays of the study (txs 0x5c28...5b19 and 0xae7d...4d27, via 0x62c7...47dd) also revert under EIP-8151 alone with no signer code, within their senders' gas limits of about 240,000; every call on the path forwards all gas. That is the separate rated card contract-3f51cbfa-sender-gas-limits (PQ-18, LOW), filed beside this notice; it is not this card's subject.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
