---
id: contract-86734d2f-rotate-signer-before-migrating
format: 2
title: Release signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Releases stop if the verifier's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  name: "UniversalLockBoxL1"
  code: verified
  code_url: https://etherscan.io/address/0x86734d2fc365231b8502254e08ae635ae949da0a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc537f5856084ffbb1447059f84efd7d6102e1918'
value:
  usd: 14976
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Set a new verifier with setVerifier, from the owner account, before the verifier's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  has: 6020604051602081039080840390855afa15801561110b57
  says: the signature check calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: compare
  bytecode: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  has: 6003549091506001600160a01b0316610c42828787611023565b6001600160a01b031614610c695760405163
  says: the recovered address is compared with the address stored in slot 3 and a mismatch reverts
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: verifier
  call: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  fn: verifier()(address)
  is: '0xf6c67a60c4f52031273427db4a5de3bfae3bcb76'
  says: the stored verifier is this address
  for:
  - evidence-2
  - justification
  - what
- id: verifier-slot
  storage: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  slot: '0x3'
  is: '0x000000000000000000000000f6c67a60c4f52031273427db4a5de3bfae3bcb76'
  says: slot 3 holds the verifier and a zero pause flag
  for:
  - notes
- id: verifier-code
  code: '0xf6c67a60c4f52031273427db4a5de3bfae3bcb76'
  is: empty
  says: the verifier is an account without code
  for:
  - notes
- id: verifier-nonce
  nonce: '0xf6c67a60c4f52031273427db4a5de3bfae3bcb76'
  is: 0
  says: the verifier has never sent a transaction
  for:
  - notes
- id: release
  selector: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  fn: release(bytes32,address,address,uint256,bytes)
  says: the contract has a release function that takes a signature
  for:
  - evidence-1
  - what
- id: relayer-guard
  bytecode: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  has: 6002546001600160a01b031633146109e25760405163c64891a5
  says: release reverts NotRelayer unless the caller is the address stored in slot 2
  for:
  - what
- id: tx
  tx: '0x90c48cb964794964cf1e797f8d57e6f43e334c255806e3716d5181d14499d817'
  to: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  ok: true
  says: the relayer's release call with a 65-byte signature succeeded
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  fn: setVerifier(address)
  says: the contract has a setVerifier function
  for:
  - action
  - justification
  - what
- id: setter-body
  bytecode: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  has: 6000546001600160a01b03163314610463576040516330cd747160e01b815260040160405180910390fd5b6001600160a01b03811661048a5760405163d92e233d60e01b815260040160405180910390fd5b6003546040516001600160a01b038084169216907fab81081e8fd2866d32d2dd90fdfa53fa9e0aa3d7eed73c684b6dcc4e2c0369fd90600090a3600380546001600160a01b0319166001600160a01b0392909216919091179055
  says: setVerifier is for the owner in slot 0 only and writes the new address to slot 3
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x86734d2fc365231b8502254e08ae635ae949da0a'
  fn: owner()(address)
  is: '0xc537F5856084ffbB1447059F84eFd7D6102e1918'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xc537f5856084ffbb1447059f84efd7d6102e1918'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xc537f5856084ffbb1447059f84efd7d6102e1918'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86734d2f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified release contract (bytecode): a release is paid when signed by the stored verifier key,
    recovered with ECDSA only; the owner replaces the verifier with setVerifier; whose left unestablished; direct
    owner withdrawal not found (author read only the dispatcher''s selectors and two handlers, so PQ-19 is not excluded
    by a check). Candidate INFORMATIONAL PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks pass: ecrecover vs slot-3 verifier, no ERC-1271 selectors, setVerifier owner-only, verifier is codeless, release tx succeeded."
  claims: "6d3d076724ca1778c3306d9d8a3a82d7d4722d4f16771deaf791d6936b6510e5"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release path's owner-bound ECDSA check with its relayer guard, a real release transaction, the code-less verifier and the owner-only setVerifier are checked"
  claims: "b922f4fc40a90202d6ef91eceeaccf0d30e7692e60479f885c821055dc076db6"
related: []
---

## What happens

The contract pays out deposited tokens when its relayer submits a release signed by the stored verifier key. It only recovers the signer with ECDSA, so a verifier account that takes real code stops counting; an EIP-7702 delegation keeps working. The owner can set a new verifier.

## Evidence

- [A release](https://etherscan.io/tx/0x90c48cb964794964cf1e797f8d57e6f43e334c255806e3716d5181d14499d817) went through on 2026-11-04, signed by the verifier.
- [The code](https://etherscan.io/address/0x86734d2fc365231b8502254e08ae635ae949da0a#code) has a signature check that recovers with ecrecover and compares with the stored verifier.

## Reviewer notes

### Mechanism

The code was read from bytecode (heimdall decompile for the layout, then the bytes). release(bytes32,address,address,uint256,bytes), selector 0xc294ae80, reverts NotRelayer unless the caller is the address in slot 2, then recovers the signer of the 65-byte signature with ecrecover (the standard ECDSA routine: length 65, v and s range checks, GAS forwarded to precompile 1) and compares it with the address in slot 3, reverting InvalidVerifierSignature if different. The bytecode holds neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) and has one STATICCALL, the recovery, so a verifier that has code is never asked. setVerifier(address) (0x5437988d) requires the caller to be the owner in slot 0, rejects zero and writes slot 3. Verifier 0xf6c67a60... has no code and nonce 0 at the block (it has never sent a transaction, so presumed live); owner 0xc537f585... has no code and nonce 7, so it can act. Not paused (slot 3 bit 160 is 0). Activity: 22 transactions in 90 days, last release 2026-11-04 (block 26,338,801).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: no isValidSignature selector in the bytecode, and the only STATICCALL is the recovery (disassembly).
- Ruled out: key-state: the verifier is set (slot 3) and is an account without code at the block.
- Ruled out: setter: setVerifier needs the caller to equal the owner, which is an account without code with 7 transactions sent.
- Ruled out: direct-path: the dispatcher has no owner-side release or rescue function; the dispatcher's selectors are deposit, release, owner setters (verifier, relayer, pause, token configuration, ownership transfer) and views.
- Ruled out: gas: the recovery gets all remaining gas (GAS opcode), not a fixed amount, so no fixed-gas fault.
- Ruled out: unused: 22 calls in the last 90 days, the latest release 2026-11-04; the contract holds WETH and one other token; no copies run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
