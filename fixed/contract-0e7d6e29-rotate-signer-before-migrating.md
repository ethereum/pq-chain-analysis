---
id: contract-0e7d6e29-rotate-signer-before-migrating
format: 2
title: Attester key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: The attester key stops counting once its account takes real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  code: bytecode
  code_url: https://etherscan.io/address/0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdbbd1574e98805ffe65259f0046cc84c3a23f335'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setAttester with a new key before the attester's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  has: 60015461164c906001600160a01b03166105ff565b6001600160a01b039091160361055657
  says: the recovered address is compared with the value in storage slot 1 and the call reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: set
  bytecode: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  has: 5b5f546001600160a01b03163303610565576001600160a01b0316801561055657600154816001600160a01b
  says: setAttester reverts unless the caller is the owner in slot 0 and the new key is not zero, then replaces
    slot 1
  for:
  - action
  - justification
- id: no1271
  bytecode: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: attester
  call: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  fn: attester()(address)
  is: '0xdbbd1574e98805ffe65259f0046cc84c3a23f335'
  says: the attester key the contract trusts
  for:
  - action
  - what
- id: owner
  call: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  fn: owner()(address)
  is: '0xdbbd1574e98805ffe65259f0046cc84c3a23f335'
  says: the owner that can replace the attester is the same account
  for:
  - action
  - justification
  - what
- id: eoa
  code: '0xdbbd1574e98805ffe65259f0046cc84c3a23f335'
  is: empty
  says: the attester and owner account has no code at the block
  for:
  - what
- id: use
  tx: '0xb9110619c86787f4d57deb9e44b3c5485df3c26da7216ff8e8e8b914dbfdf877'
  to: '0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab'
  ok: true
  says: a signed call to the contract succeeded at block 26,098,542
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0e7d6e29, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: weakness, not a wrong fact: the card never says what an attested credential is for (credential registry
    with an asset registry), so a reader cannot judge the consequence of refusal'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Attester key must be rotated before its account moves to real code. The contract checks each signed
    attestation against one stored attester key, recovered with ECDSA. That key is an account with no code, and
    it is also the owner. If it takes real code, its signatures are refused; an EIP-7702 delegation keeps working.
    Call setAttester with a new key before the attester''s account moves to real code. INFORMATIONAL PQ-17 (candidate),
    kept from the old entry. Refuter agree.'
related: []
---

## What happens

The contract checks each signed attestation against one stored attester key, recovered with ECDSA. That key is an account with no code, and it is also the owner. If it takes real code, its signatures are refused; an EIP-7702 delegation keeps working.

## Evidence

- [The bytecode](https://etherscan.io/address/0x0e7d6e2955dd9494d8bd134a3126bf4964ab2aab#code) recovers the signer with ECDSA and reverts unless it equals the stored attester.
- [A call with an attester signature](https://etherscan.io/tx/0xb9110619c86787f4d57deb9e44b3c5485df3c26da7216ff8e8e8b914dbfdf877) succeeded in October 2026, so the path is in use.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly of the runtime code. The code has one ecrecover call site (PUSH1 1, GAS, STATICCALL), reached from the signed function (selector 0xda82ba24 in the real calls). After the 65-byte signature is split, the recovered address is compared with storage slot 1 (attester); a mismatch reverts. A failed recovery returns 0 from a zeroed buffer, so it also mismatches. setAttester(address) (0x9daf85ab) reverts unless msg.sender equals slot 0 (owner) and the new key is not zero, then writes slot 1. At the block both slots hold 0xdbbd1574e98805ffe65259f0046cc84c3a23f335, an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attester with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the code, and the one recovery site has no code-size branch.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS opcode), so this is not a gas finding; the latest real call (block 26,098,542) did not revert.
- Ruled out: an owner that cannot act: the owner is the same account as the attester, has no code and has sent transactions (nonce 10); setAttester checks msg.sender, not a signature, so a call from that account's new code would also work.
- Ruled out: revoke checks the caller, not a signature, and is not affected.
- Ruled out: other copies of the code: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
