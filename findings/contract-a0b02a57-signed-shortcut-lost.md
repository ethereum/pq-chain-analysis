---
id: contract-a0b02a57-signed-shortcut-lost
format: 2
title: UBDAO token holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve and delegate
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  code: bytecode
  code_url: https://etherscan.io/address/0xa0b02a57c9ab205f1172d602571edf68554ffdb8#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: code
  code: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  is: contract
  bytes: 10589
  says: the address holds its own runtime code
  for:
  - notes
- id: name
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: name()(string)
  is: UBDAO Governance Token
  says: the token calls itself UBDAO Governance Token
  for:
  - what
- id: supply
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1e27 units
  for:
  - evidence-3
- id: holder-bal
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab9d5da81dc181302693c3cc4c2382c4637ff6d8'
  is: '1000000000000000000000000000'
  says: one account holds the whole supply
  for:
  - evidence-3
- id: holder-delegates
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: delegates(address)(address)
  args:
  - '0xab9d5da81dc181302693c3cc4c2382c4637ff6d8'
  is: '0xab9d5da81dc181302693c3cc4c2382c4637ff6d8'
  says: that holder delegated its votes to itself
  for:
  - evidence-3
- id: self-bal
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  is: '0'
  says: the contract holds none of its own token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: delegate-tx
  tx: '0x57c65dd669ec11fa8f4e7836fb55b4e201da4725b807faa5f75c01e4a5050db4'
  to: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  ok: true
  says: the holder's direct delegate call to the token succeeded
  for:
  - evidence-3
- id: reinit
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot run again
  fn: initialize(string,string,uint256,address)()
  args:
  - x
  - y
  - 1
  - '0x0000000000000000000000000000000000000002'
  for:
  - notes
- id: permit-typehash
  bytecode: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code carries the EIP-2612 permit typehash
  for:
  - evidence-1
  - what
- id: deleg-typehash
  bytecode: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the code carries the vote Delegation typehash
  for:
  - evidence-2
  - what
- id: ecrecover
  bytecode: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: no-1271
  selector: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  selector: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - action
  - what
- id: no-owner
  selector: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-paused
  selector: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: paused()
  absent: true
  says: the code has no paused flag
  for:
  - what
- id: no-pause
  selector: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: permit-ok
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0x57375f0e3e2c103fee7e312eb57e2867f4f069cd25124af1be6756d89f8d9f81'
  - '0x546c5db3b944dedace8ae178733b088fb332d374f238b2b59c2530f9fcd55380'
  is: 0x
  says: a valid permit signature for its owner is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0x57375f0e3e2c103fee7e312eb57e2867f4f069cd25124af1be6756d89f8d9f81'
  - '0x546c5db3b944dedace8ae178733b088fb332d374f238b2b59c2530f9fcd55380'
  reverts_with: '0x4b800e460000000000000000000000002a916bb342074fc4519c67ae1c66cdace26df8850000000000000000000000000000000000000000000000000000000000000003'
  says: the same signature under another owner reverts, naming the recovered address and that owner
  for:
  - evidence-1
  - justification
  - what
- id: dbs-ok
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 2000000000
  - 27
  - '0xfe849eee6bfd95153884447eb4cbe70882f473e6abde22bfe80b43b79546c847'
  - '0x5a68c15c669eca2d8387b125b8560c4c59495b19d0c348f363af873cf82cc6f5'
  is: 0x
  says: a valid delegation signature at nonce 0 is accepted at the block
  for:
  - evidence-2
  - what
- id: dbs-bad
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0xfe849eee6bfd95153884447eb4cbe70882f473e6abde22bfe80b43b79546c847'
  - '0x5a68c15c669eca2d8387b125b8560c4c59495b19d0c348f363af873cf82cc6f5'
  reverts_with: '0x752d88c0000000000000000000000000c5760202e2b05e5e4cfec2f0d2ec9585173da3a40000000000000000000000000000000000000000000000000000000000000000'
  says: the signature over another nonce recovers another account and reverts on its nonce
  for:
  - evidence-2
- id: approve-ok
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: an account sets its own allowance by a direct call
  for:
  - action
  - justification
  - what
- id: delegate-ok
  call: '0xa0b02a57c9ab205f1172d602571edf68554ffdb8'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: an account delegates its own votes by a direct call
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
- who: r-a0b02a57, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified UBDAO Governance Token (vUB), judged from bytecode: permit and delegateBySig check only
    ECDSA, no ERC-1271; a holder whose account takes real code loses both and keeps approve and delegate. INFORMATIONAL
    PQ-19 candidate; live (no owner, pause, role or upgrade can close either path). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig accept test-key signatures at the block, no 1271/owner/pause selector, approve and delegate succeed directly; tx 0x57c6 is the holder's delegate(self)"
  claims: "1dd71211440c8fbcee94f462d29b58fbd8a5b1680b09a4bce38204d67afb3a5d"
related: []
---

## What happens

UBDAO Governance Token lets a holder approve or delegate votes by ECDSA signature (permit, delegateBySig) or by direct call (approve, delegate). Both signed paths are live, with no owner or pause; a holder whose account takes real code loses them, and an EIP-7702 delegation keeps them.

## Evidence

- [permit](https://etherscan.io/address/0xa0b02a57c9ab205f1172d602571edf68554ffdb8#code) accepts a signature from the holder named in the call; the same signature under another owner reverts.
- [delegateBySig](https://etherscan.io/address/0xa0b02a57c9ab205f1172d602571edf68554ffdb8#code) accepts a signature at the signer's nonce and moves its votes; a direct delegate call does the same.
- The token is in use: its one holder, with the whole supply, [delegated its votes](https://etherscan.io/tx/0x57c65dd669ec11fa8f4e7836fb55b4e201da4725b807faa5f75c01e4a5050db4) by a direct call.

## Reviewer notes

### Mechanism

Unverified OpenZeppelin v5-style ERC-20 with ERC20Permit and ERC20Votes (namespaced storage), deployed without a proxy and initialized once (initialize, selector 0xbd3a13f6; a second call reverts InvalidInitialization). permit (0xd505accf) checks the deadline, builds the EIP-712 digest from the standard permit typehash, the domain separator and nonces[owner], recovers with the code's one STATICCALL to 0x01 given all gas, and reverts ERC2612InvalidSigner(recovered, owner) on a mismatch. delegateBySig (0xc3cda520) checks expiry, recovers the signer from the Delegation typehash digest, consumes its nonce (InvalidAccountNonce otherwise) and moves its votes. Neither isValidSignature selector is in the code, so a holder whose account takes real code has no signed route. approve (0x095ea7b3) and delegate (0x5c19a95c) do the same acts unsigned for the caller. The code has no owner, pause or paused selector, so nothing closes or reopens the signed paths. Signatures in the checks are by the test key 1 (0x7e5f...5bdf), deadline 2,000,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and the one STATICCALL is to the 0x01 precompile with all gas, so no fixed gas amount either.
- Ruled out: a proxy: the DELEGATECALL and CREATE2 bytes in a disassembly sit in the constant data after the code's last INVALID (OpenZeppelin storage-slot hashes), not in executed code; the address holds its own 10,589 bytes.
- Ruled out: a re-initialization: initialize reverts with InvalidInitialization (0xf92ee8a9) at the block.
- Ruled out: holdings: the address holds no ETH and none of its own token; Etherscan's token, NFT and ERC-1155 transfer lists for the address up to the block are empty (a lead only), so the card makes no claim about holdings beyond value 0.
- Ruled out: the signed path closed: a permit and a delegateBySig signed by an account with no code, at nonce 0, are accepted at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
