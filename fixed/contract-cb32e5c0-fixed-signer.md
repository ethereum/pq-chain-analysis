---
id: contract-cb32e5c0-fixed-signer
format: 2
title: Bot contract's signatures fail if its fixed key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the key's account takes real code; the key is a constant and the contract has no upgrade
  path.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb32e5c048acf480c591b08004731191ff4d1b9b#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving key 0xad71…9b21 to real code, deploy a replacement contract with a new signing key and move
  activity there.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  has: 60208460808360015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21845114
  says: isValidSignature calls precompile 1 with all gas and compares the recovered address with the constant key
    0xad71…9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reach
  call: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: 'a 65-byte signature reaches the key comparison: with no recovery output the hash, set to the key, is compared'
  data: '0x1626ba7e000000000000000000000000ad7149152a65e6ec97add7b1b1f917dcafcf9b2100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-1
  - what
- id: reach-control
  call: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature for another hash is refused, so the answer depends on the comparison with the key
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: no-proxy
  storage: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - what
- id: gate-exec
  bytecode: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  has: 6100b03373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461028756
  says: the delegatecall entry runs only when the caller is the key
  for:
  - action
  - whose
- id: gate-destroy
  bytecode: '0xcb32e5c048acf480c591b08004731191ff4d1b9b'
  has: 6100623373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114610287565b33ff
  says: the selfdestruct entry runs only for the key and pays the caller
  for:
  - whose
- id: key-7702
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - evidence-2
  - what
- id: key-nonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: 16957
  says: the key's account has sent 16,957 transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-cb32e5c0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-1271 contract: isValidSignature (all-gas ecrecover, no ERC-1271 fallback) accepts
    only the key fixed in code 0xad71...9b21 (an EIP-7702 delegated account); the recovery is reachable (read-only
    calls show the comparison runs). No storage, no proxy: moved from signer-upgrade-only to fixed-signer, PQ-17,
    re-rated MEDIUM to INFORMATIONAL (a migration notice). Refuter agreed; no correction by the reader. Candidate
    (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC-1271 contract: isValidSignature (all-gas ecrecover, no ERC-1271 fallback) accepts only the key fixed in code 0xad71...9b21 (an EIP-7702 delegated account); the recovery is reachable ..."
  claims: "4998606bea37587593a4f87bf31efab53fa3cac8f8a764ea134646a0620250be"
related: []
---

## What happens

This contract confirms ERC-1271 signatures only when they recover to one operator key written into its code. If that key's account takes real code, no signature passes and the key cannot be replaced; the key's current EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xcb32e5c048acf480c591b08004731191ff4d1b9b#code) of isValidSignature recovers the signer and returns the magic value only if it equals the constant 0xad71…9b21.
- The [key's account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, and has sent 16,957 transactions.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e (0x01eb): reads mload(0x40), which is 0 because nothing has written memory, so it works at memory 0. If the signature length is 65 it stores v at 0x20, copies r,s to 0x40, rejects high s, stores the hash at 0, and STATICCALLs precompile 1 with all gas (0x0247), output to 0. It then compares mload(0) with the PUSH20 constant 0xad71…9b21 and returns 0x1626ba7e on a match, else 0. The comparison uses an inline constant, never storage. Other entries: 0x83197ef0 selfdestructs and 0xc89e4361 delegatecalls an arbitrary target, both only for CALLER == the key; 0xfa461e33 (a swap callback) and 0x1944799f require tx.origin == the key. Under EIP-8151 the precompile returns nothing once the key has real code, so mload(0) keeps the hash and no real hash matches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unreachable recovery (as in a sibling contract): memory is empty on entry so mload(0x40) is 0 and the buffers line up; a read-only call that reaches the comparison returns the magic value, while the same call with hash 0 returns 0.
- Ruled out: fixed gas: the recovery forwards all gas (GAS STATICCALL at 0x0246), so the new price breaks nothing by itself.
- Ruled out: an ERC-1271 or code-size path for a key with code: the only signer check is the ecrecover comparison with the constant.
- Ruled out: an upgrade or key setter: the EIP-1967 slot is empty, no upgradeTo, no SSTORE opcode in the disassembly; the key's delegatecall entry cannot rewrite code, and selfdestruct after Cancun does not clear code.
- Ruled out: the tx.origin gates on the swap callback and 0x1944799f are not a loss by themselves and are not filed here.
- Ruled out: the row's old root issue (upgrade-only): the address is not a proxy; the key is fixed in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
