---
id: contract-03f5522f-signed-shortcut-lost
format: 2
title: Test.co holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Only signed delegation stops for a holder with real code; the holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  code: bytecode
  code_url: https://etherscan.io/address/0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd7f869c31379bcf41fd62822bc46724effc6761d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call delegate from their own address, or delegate by signature before moving the account
  to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  is: contract
  bytes: 15090
  says: the address runs 15,090 bytes of code
  for:
  - evidence-1
- id: sel-sig
  selector: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: sel-direct
  selector: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  fn: delegate(address)
  says: the code has delegate(address)
  for:
  - action
  - justification
  - what
- id: typehash
  call: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  fn: DELEGATION_TYPEHASH()(bytes32)
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the delegation digest uses the Compound Delegation(delegatee,nonce,expiry) type hash
  for:
  - what
- id: recover
  bytecode: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  has: 60019261024280840193601f198301929081900390910190855afa158015611dbc57
  says: delegateBySig staticcalls address 1 (ecrecover) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  bytecode: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  has: 6001600160a01b038116611e0e57
  says: a zero recovered address reverts; the recovered address goes on to the nonce check
  for:
  - what
- id: sig-delegate
  bytecode: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  has: 5b611eb5818b6131df56
  says: after the checks delegateBySig calls _delegate (0x31df) with the recovered signer
  for:
  - justification
  - what
- id: direct-delegate
  bytecode: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  has: 5b61133933826131df56
  says: delegate(address) calls the same _delegate with CALLER, no signature
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: lasttx
  tx: '0xb152304bb28857d9a052afb8f69faa18ed0d5e92b1a21c6759f6321fde9c36cf'
  ok: true
  says: the latest transaction in the 90-day window succeeded
  for:
  - evidence-2
- id: lastlog
  logs: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25914072
  to: 25914072
  count: 2
  says: that transaction emitted two Transfer events from this token
  for:
  - evidence-2
- id: expiry
  bytecode: '0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f'
  has: 54534c413a3a64656c656761746542795369673a207369676e61747572652065787069726564
  says: 'the code carries the revert ''TSLA::delegateBySig: signature expired'''
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03f5522f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Test.co token (unverified): delegateBySig checks only ECDSA; delegate() stays open directly.
    Migration notice: INFORMATIONAL (PQ-19), from LOW. Refuter agreed. Candidate: bytecode only.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c741b1007e1a5ce918d5e591f945bf7d64bb757d6634e2d6ac4d58dc3b0ab182"
related: []
---

## What happens

This token's delegateBySig recovers a signer with ECDSA and delegates that signer's votes; it is open, gated only by nonce and expiry. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and calling delegate directly still works.

## Evidence

- The [contract code](https://etherscan.io/address/0x03f5522f5cfd40a759487aa9cbc1253b39f35a9f#code) is not verified; its delegateBySig calls the ECDSA precompile and has no ERC-1271 call.
- Its last call in the 90 days before the block, [a transfer](https://etherscan.io/tx/0xb152304bb28857d9a052afb8f69faa18ed0d5e92b1a21c6759f6321fde9c36cf), succeeded.

## Reviewer notes

### Mechanism

Unverified bytecode (hash 0x97238c3a…5bcf, as in the dossier), a Compound-style vote-delegation token whose strings name it TSLA and whose name() is Test.co. delegateBySig (0xc3cda520) builds the EIP-712 digest with DELEGATION_TYPEHASH, calls the precompile at address 1 forwarding all gas (offset 0x1d91-0x1db2), reverts with 'invalid signature' on a zero result, increments nonces[signatory] and requires it equal the given nonce (0x1e0e-0x1e35), checks expiry, then jumps to _delegate(signatory, delegatee) at 0x1eab. delegate(address) (0x5c19a95c) jumps to 0x132f, which calls the same _delegate (0x31df) with CALLER. No ERC-1271 selector is in the code. The gas is forwarded, so nothing breaks by itself under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the bytes 1626ba7e are absent from the runtime code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x1daa), so no rated gas finding.
- Ruled out: a lost right: delegate(address) delegates msg.sender's votes with no signature (0x132f calls _delegate with CALLER).
- Ruled out: funds at stake here: the address holds 0 ETH at the block; delegation moves votes, not tokens.

### Questions

- When was delegateBySig last used? DelegateChanged logs of this address over its whole life are needed; only the latest 90-day transfer was read.
- Does any governance contract read this token's votes (getPriorVotes)? If none does, the lost shortcut affects nothing in practice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
