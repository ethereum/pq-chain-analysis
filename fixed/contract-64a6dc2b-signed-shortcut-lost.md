---
id: contract-64a6dc2b-signed-shortcut-lost
format: 2
title: Call contract loses signed calls from its fixed key once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's holder takes real code; it keeps a direct call, and a live owner can add
  code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74'
  code: decompiled
  code_url: code/0xc70f3ea4add0090d9f308e53fe2781f084e476bbeee27d4fa7130baa729d5f20.sol
  proxy_of: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  copies: 2
  family: 6ea853c9bde99be6b97c07d80aaf2c71
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before the holder of 0xa72df45a moves that account to real code, send its calls to this contract directly
  instead of as signed messages.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a113d86805a4be07c25b7718cc9c182fa41ab331'
  says: the proxy runs 0xa113d868…
  for:
  - notes
- id: ecdsa
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 606082015282805260015afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-owner
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 61526c8339815191525461034695610fb195610fab939092610fa292610f7e929091610f79916001600160a01b0390811691168114908115610fbd57
  says: the recovered address is compared with the stored owner (slot ns+0)
  for:
  - evidence-1
  - what
- id: cmp-const
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b73a72df45a431b12ef4e37493d2bcf3d19af3d24fa915014
  says: failing that, with the constant 0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa
  for:
  - evidence-1
  - justification
  - what
- id: owner
  storage: '0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74'
  slot: '0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a00'
  is: '0x00000000000000000000000004202d7ec47587562e622a2f4f1fbc7fac588473'
  says: the stored owner is 0x04202d7e…
  for:
  - what
- id: owner-code
  code: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  is: contract
  says: the owner is a contract
  for:
  - what
- id: key-code
  code: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: empty
  says: the constant key has no code
  for:
  - action
  - justification
- id: key-nonce
  nonce: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: 3
  says: the constant key has sent 3 transactions
  for:
  - action
- id: upg-gate
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b506000805160206152ec833981519152546001600160a01b03163314610669
  says: upgradeTo proceeds only when the caller equals slot ns+5
  for:
  - notes
- id: ns5
  storage: '0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74'
  slot: '0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a05'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot ns+5 is zero at this address
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64a6dc2ba8493800e5ee8d7776cf2c1dcbe12a74'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: helper
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 546001600160a01b03163314801561401c5790565b5073a72df45a431b12ef4e37493d2bcf3d19af3d24fa33149056
  says: a helper at 0x3ff8 returns true when the caller is the stored owner or the constant key 0xa72df45a (the
    jump lands on 0x5b at 0x401c)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b6115da3661158d565b906115e6939293613ff8565b156102a057610346936115f893612cdb56
  says: selector 0x8550c6ad (entry 0x15d1) reverts unless that helper passes, then runs the call routine at 0x2cdb
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dtail
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 308203612d0457505090610fab610e7093923493369161192456
  says: that routine passes the call's data and the ETH sent with it (CALLVALUE) on to the same executor 0x0fab
    as the signed path
  for:
  - evidence-2
  - justification
  - what
- id: stail
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b34933691611924565b9061406e56
  says: after the signature check the signed path passes CALLVALUE and the data to 0x0fab, which jumps to the executor
    0x406e
  for:
  - evidence-2
  - justification
  - what
- id: exec
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b9092919283471061409457600081610e7094956020839451920190855af161404f611cec56
  says: the executor at 0x406e checks the balance and makes one CALL with all gas
  for:
  - evidence-2
  - what
- id: notself
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 30851415611cd056
  says: the signed function requires a target other than this contract
  for:
  - notes
- id: sel-direct
  says: the direct-call function is in the dispatcher
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 638550c6ad14
  for:
  - evidence-2
- id: sel-signed
  says: the signed function is in the dispatcher
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 634348352c14
  for:
  - evidence-1
- id: setmod
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b346102a05760803660031901126102a0576004356119e38161037e565b6024356001600160401b0381116102a057611a029036906004016103b7565b60443590611a0f8261037e565b60643592611a1c8461037e565b611a24613ff8565b156102a05761002c9461329e56
  says: selector 0xaa4ee5a6 runs the module writer 0x329e only for the stored owner or the key (helper 0x3ff8)
  for:
  - justification
- id: mapslot
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b63ffffffff60e01b166000527ff364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a0960205260406000209056
  says: the module map is keyed by a 4-byte selector at slot ns+0x09
  for:
  - notes
- id: mapwrite
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b80546001600160a01b0319166001600160a01b0390921691909117905556
  says: the writer's loop stores an address into that map (SSTORE at 0x331c)
  for:
  - notes
- id: route
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b60008051602061538c833981519152546001600160a01b03908116919061432c836132e884611e52565b54168061435f57
  says: the fallback router at 0x4302 reads the module for the called selector from that map
  for:
  - justification
- id: deleg
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b600080610e7093602081519101845af461
  says: and DELEGATECALLs it (0x4365), so a module runs with this contract's storage
  for:
  - justification
- id: owner-owner
  storage: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  slot: '0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a00'
  is: '0x000000000000000000000000df11c64096bd36973eed083f36913fe521cab38e'
  says: the owner contract's own stored owner is 0xdf11c640
  for:
  - justification
- id: owner-impl
  storage: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a113d86805a4be07c25b7718cc9c182fa41ab331'
  says: the owner contract runs the same code, so its owner can make it call out through 0x8550c6ad
  for:
  - notes
- id: eoa-code
  code: '0xdf11c64096bd36973eed083f36913fe521cab38e'
  is: empty
  says: 0xdf11c640 is a plain account
  for:
  - notes
- id: eoa-nonce
  nonce: '0xdf11c64096bd36973eed083f36913fe521cab38e'
  is: 19
  says: '0xdf11c640 has sent 19 transactions: a live key'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64a6dc2b-q, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: the study lead (2026-12-01): one more focused pass. Unverified proxy: the fixed key 0xa72df45a can make by
    direct call 0x8550c6ad the same executor call (0x406e) as the signed 0x4348352c, so a key with real code loses
    only the signed path; the owner contract or the key can install modules (0xaa4ee5a6) that run as this contract
    and could replace the key. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

This contract makes a call for whoever signs it, if the signer is its owner contract or the fixed key 0xa72df45a. Once that key's account takes real code, its signatures stop counting; it can still make the same call directly. Nothing locks.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa113d86805a4be07c25b7718cc9c182fa41ab331#code): the signed function accepts the stored owner or a constant key.
- [Bytecode](https://etherscan.io/address/0xa113d86805a4be07c25b7718cc9c182fa41ab331#code): a direct function open to the same two callers reaches the same call executor.

## Reviewer notes

### Mechanism

The proxy runs 0xa113d868 (unverified). Selector 0x4348352c (entry 0x0e73) requires a target other than this contract, hashes the call with a nonce (slot ns+0x0a), recovers the signer with ECDSA and accepts it if it equals the stored owner (slot ns+0, 0x04202d7e, a contract) or, failing that (jump to 0x0fbd), the constant 0xa72df45a. It then bumps the nonce and jumps (0x0fa2: CALLVALUE, data copy at 0x1924, 0x0fab) to the executor 0x406e, which makes one CALL with the ETH sent. Selector 0x8550c6ad (entry 0x15d1) calls the helper 0x3ff8: CALLER == stored owner, else (jump to 0x401c, a JUMPDEST) CALLER == 0xa72df45a; on failure it reverts, otherwise its routine 0x2cdb passes CALLVALUE and the data through 0x1924 and 0x0fab to the same executor 0x406e. So the key reaches by a direct call the same CALL the signed path makes; neither spends more than the ETH sent with the call. The key is a constant in the code: only new code replaces it. upgradeTo (0x3659cfe6) requires the caller to equal slot ns+5, which is zero here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a lock (PQ-17): the key reaches the same executor by direct call through 0x8550c6ad, so no act needs its signature.
- Ruled out: a fixed signer with no update path: the key is a constant in the code, but the owner 0x04202d7e (same code, itself run by the live account 0xdf11c640) or the key can call 0xaa4ee5a6 to map a selector to a module, which the fallback router (0x4302, 0x4365) DELEGATECALLs with this contract's storage. upgradeTo is closed here (slot ns+5 zero).
- Ruled out: the family replay 0xcc800573…: it recovers 0xdf11c640, the owner of the other copy 0x04202d7e, not a signer of this address; not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
