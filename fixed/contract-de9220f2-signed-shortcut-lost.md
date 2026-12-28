---
id: contract-de9220f2-signed-shortcut-lost
format: 2
title: A signature here stops counting once its signer's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Signed check fails for a signer with code; the empty-signature path stays and the batch is closed, so a notice.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code
  proxy_of: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  copies: 1
  family: "0x30610c1ba27e75e23052c8b64f31044efa8984b75bd37ad42c74f066101d13c7"
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell signers to use the empty-signature path before their account takes code.
evidence_level: onchain
checks:
- id: calls-ecrecover
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  has: "60015afa"
  says: the implementation code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [evidence-1]
- id: signed-valid
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  data: "0x3da35bc0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001744d3f59b305d3849246d84c676072bcf4a4d57000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004184a2dadce58694f387daeb6de5a1a89a8799f9d8dd3fb54472853af1c0f1832354d57d5a0906f3f1b241a2277f7effd3b09215eb190e7246536313807da1f5401c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the check function returns true for a signature by the key named as signer
  for: [what, evidence-1, justification]
- id: signed-other-signer
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  data: "0x3da35bc0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004184a2dadce58694f387daeb6de5a1a89a8799f9d8dd3fb54472853af1c0f1832354d57d5a0906f3f1b241a2277f7effd3b09215eb190e7246536313807da1f5401c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the same signature with another signer named returns false
  for: [evidence-1]
- id: empty-signature-same
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  data: "0x3da35bc0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001744d3f59b305d3849246d84c676072bcf4a4d57000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000001744d3f59b305d3849246d84c676072bcf4a4d5700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: with no signature, the check returns true when the signer is the call's last address
  for: [what, evidence-2, action, justification]
- id: empty-signature-other
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  data: "0x3da35bc0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001744d3f59b305d3849246d84c676072bcf4a4d5700000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: with no signature, it returns false when the signer is not the call's last address
  for: [evidence-2]
- id: batch-closed
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  data: "0xd0384526000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "setup not ended"
  says: the batch entry reverts with setup not ended
  for: [what, evidence-3]
- id: slot-5-empty
  storage: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  slot: "0x5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the slot holding the batch contract address and the setup-ended flag is empty
  for: [notes]
- id: end-setup-by-setup-only
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  data: "0x6e98b0ff"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "not setup"
  says: endSetup from any other address reverts with not setup
  for: [notes]
- id: setup-contract-can-wire
  call: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  data: "0x1a4b6b4800000000000000000000000000000000000000000000000000000000000c000300000000000000000000000000000000000000000000000000000000000c000400000000000000000000000000000000000000000000000000000000000c0005"
  from: "0x14f63914aac39eefc8184ecc62a2431cdc676b8a"
  is: "0x"
  says: wire called from the setup contract's address does not revert
  for: [notes]
- id: caller-pushed
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  has: "5b611a46611a4133838961484e565b612fa056"
  says: "the batch passes the caller (CALLER, 0x33) as the last address of the check, and requires the result"
  for: [what, notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "fixed: a signer's own direct call stays: with an empty signature the batch accepts the signer as its caller. A signer whose wallet vouches in the transaction that uses the signature keeps the signed way too."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed check fails for a signer with code; with no signature the batch takes the signer as its caller, so the direct way stays. Every check re-ran."
  claims: "3f9f652e2c0efb853ae864fb15bed10ce92ec45f026ff484a243b4b4825eb32a"
related: []
---

## What happens

This contract compares the address a signature recovers to with the signer the call names. With no signature it compares that signer with the last address of the call, which its batch sets to the caller. A signer whose account takes code loses only the signed way. The batch is shut until setup ends.

## Evidence

- The [code](https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code) calls the ecrecover precompile; a valid signature by the named signer passes, another named signer fails.
- With no signature, the check passes only when the signer is the call's last address ([contract](https://etherscan.io/address/0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64#code)).
- The batch entry reverts with "setup not ended" ([contract](https://etherscan.io/address/0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64#code)).

## Reviewer notes

### Mechanism

Unverified proxy over an unverified implementation; the card for its BLS beacon is contract-826dd08a-drand-bls-work-log. Two public functions (3da35bc0 and 5479696c) are stateless checks that end in one recovery routine; 3da35bc0 was run: it compares the recovered address with the signer given in the call data, never with storage, and with an empty signature compares that signer with its last address instead. Neither writes state. The state-changing batch d0384526 (uint64, bytes) reaches the same routine with CALLER as its last address: traced in the disassembly from pc 0x1a33 through 0x484e and 0x2458, the word it requires at 0x2fa0 is, for an empty signature, the equality of the signer named in the item and CALLER. It stops first at "setup not ended".

### Checks

- Header facts: the family counts 1 address at block 26,590,000; it holds nothing.
- Guards read on a local fork of that block: batch needs the setup-ended flag (slot 5, bit 160) and a batch contract (slot 5, low 160 bits); endSetup (and, as read on the fork, wire, which sets slots 3, 4, 5) answers only to the immutable setup address 0x14f6...6b8a, a proxy whose implementation has an endSetup selector and no wire selector. endSetup first reverts "not wired". With stubs for slot 5 the batch continued to its item checks (hour, item kind, stamp), so the signed branch is reachable once setup ends; no live key is shown to end it.
- The signer in a valid-signature call is a throwaway key; the digest was read from the fork's trace.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: #1841: the recovered address is compared with the signer named in the call, not a stored key (kept PQ-19); the batch is closed behind setup; one question left on the batch's use of the sender.
- 2026-12-13: #1974 (parithosh:01a257b2-46d3): no call into the contract appears in the study's traces since deployment. The setup address 0x14f63914, the only one that can wire and end setup, is an EIP-1967 proxy whose admin slot holds 0x4841eb2b, this contract's own admin; whether that admin can upgrade it and open the batch is not read. Still a candidate.
- 2026-12-27: question answered in the disassembly: the batch compares the signer with its caller when there is no signature, so the direct way is the signer's own call. Not run whole, since setup has not ended. Confirmed; the amended text covers it.
