---
id: contract-5bf038c1-rotate-signer-before-migrating
format: 2
title: Offchain resolver refuses its gateway signer if that account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  name: "RwaIdOffchainResolver"
  code: verified
  code_url: https://etherscan.io/address/0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: bytecode
checks:
- id: rwp
  selector: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  fn: resolveWithProof(bytes,bytes)
  says: the resolver has a resolveWithProof function, the offchain-answer check
  for:
  - what
- id: recover
  bytecode: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to precompile 0x01 (ecrecover) forwarding all gas; there is no ERC-1271 call in this code
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  has: 526003602052604090205490915060ff166107a7
  says: the recovered address is looked up in mapping slot 3 and the call reverts if the entry is false
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  fn: setSigner(address,bool)
  says: setSigner(address,bool) exists, the function that enables or disables a signer
  for:
  - evidence-2
  - justification
  - what
- id: gate
  bytecode: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  has: 5b6103bd6107b456
  says: the setSigner entry jumps to the owner check (slot 0 against the caller) before it writes
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  fn: owner()(address)
  is: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
  says: the owner at the block
  for:
  - evidence-2
  - justification
  - what
- id: safe-version
  call: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe, version 1.4.1
  for:
  - what
- id: safe-threshold
  call: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 confirmations (it has 3 owners)
  for:
  - evidence-2
  - what
- id: safe-acted
  tx: '0x64b5f556713af4e0bd26d63e8c6fa708c34cc3ec5f53612ffbaff270cbc5ba65'
  to: '0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab'
  ok: true
  says: the Safe executed a transaction in block 26,188,055 that called acceptOwnership on this resolver
  for:
  - what
- id: enabled
  call: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  fn: signers(address)(bool)
  args:
  - '0xdf8e6a113f98586608c3d7a4eab68a35a97602af'
  is: true
  says: 0xdf8e…02af is an enabled signer at the block
  for:
  - what
- id: signer-code
  code: '0xdf8e6a113f98586608c3d7a4eab68a35a97602af'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: enabled-log
  logs: '0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0'
  topic: '0xfcaa24b1276bfa7dbf77797c0a984b9df924acbeaabd48cd2f1b0eca379b78fa'
  from: 26187000
  to: 26188100
  count: 1
  has: df8e6a113f98586608c3d7a4eab68a35a97602af
  says: 'one SignerUpdated event in blocks 26,187,000 to 26,188,100: 0xdf8e…02af enabled in block 26,187,634'
  for:
  - evidence-3
- id: enabled-tx
  tx: '0x18f797dc6ab7a19aa3b612f3f6121e12344bda3eeced6bebd94508a0a003614f'
  ok: true
  says: the transaction that emitted the SignerUpdated event succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5bf038c1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the owner Safe can call setSigner(new, true) and disable the old signer
    before it takes code; the card should say so; what-2: only ''one enabled signer found'' is established; later
    setSigner calls past block 26,188,055 rest on the study''s call table (no log scan allowed), not on a check'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Offchain resolver refuses its gateway signer if that account moves to real code. The resolver accepts
    an offchain answer only if ECDSA recovery of its signature gives a signer its owner enabled. The one enabled
    signer found has no code; if it takes real code, its answers are refused until the owner replaces it. An EIP-7702
    delegation keeps working. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections
    kept as the reader''s notes, none a failing part: action: left empty, but the owner Safe can call setSigner(new,
    true) and disable the old signer before it takes code; the card should say so; what-2: only ''one enabled signer
    found'' is established; later setSigner calls past block 26,188,055 rest on the study''s call table (no log
    scan allowed), not on a check.'
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner-enabled signer's all-gas ECDSA check with no ERC-1271, the Safe-gated setter and the signer's enablement event and transaction are checked at the block"
  claims: "19b8cb16837aa30d76f2da16a245d9fe94e38644db9529fab106ebef9f3d2828"
related: []
---

## What happens

The resolver accepts an offchain answer only if ECDSA recovery of its signature gives a signer its owner enabled. The one enabled signer found has no code; if it takes real code, its answers are refused until the owner replaces it. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x5bf038c11a81e84795f1078a30a6ecf64fd5e5e0#code) recovers each signature with ecrecover and reverts "Invalid signer" unless the address is enabled.
- The [owner](https://etherscan.io/address/0xa28743bd38c9c951910d8fa9812c48ab5cdf75ab) is a 2-of-3 Safe; only it can call setSigner to enable or disable a signer.
- [This transaction](https://etherscan.io/tx/0x18f797dc6ab7a19aa3b612f3f6121e12344bda3eeced6bebd94508a0a003614f) enabled the signer 0xdf8e…02af, the address the owner can replace.

## Reviewer notes

### Mechanism

The code was read from its bytecode (4,857 bytes). resolveWithProof(bytes,bytes) hashes the response, recovers the signer with a staticcall to the ecrecover precompile that forwards all gas (OpenZeppelin ECDSA tryRecover with the high-s bound), then reads mapping slot 3, signers[recovered], and reverts "Invalid signer" when it is false. setSigner(address,bool) first runs the owner check (slot 0 compared with the caller; error 0x118cdaa7) and flips the mapping entry. Owner is Ownable2Step; the Safe accepted ownership in block 26,188,055.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the bytecode.
- Ruled out: fixed gas: the recovery call forwards GAS (all remaining gas), so there is no fixed-gas fault.
- Ruled out: no owner path: the owner is a live 2-of-3 Safe (it acted in block 26,188,055), pendingOwner is zero; the contract is not a proxy and has no upgrade path.
- Ruled out: signer changes after block 26,188,100 were not scanned (logs can be read only in 2,000-block windows); the card names the one signer found and does not claim it is the only one.
- Ruled out: no replay is cited: the study's window shows no recovery by this address.

### Questions

- Who holds the signer key 0xdf8e6a113f98586608c3d7a4eab68a35a97602af: the owner's team or the gateway operator at gateway.rwa-id.com? The action stays empty until this is known.
- Does any ENS name use this resolver, and who relies on it? Only event logs on the ENS registry show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
