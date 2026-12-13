---
id: contract-04202d7e-signed-shortcut-lost
format: 2
title: A key that takes real code loses this account's signed calls; direct calls stay
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code, and the same call stays open by a direct call:
  nothing locks.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  code: bytecode
  code_url: https://etherscan.io/address/0x04202d7ec47587562e622a2f4f1fbc7fac588473#code
  proxy_of: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  copies: 15
  family: 6ea853c9bde99be6b97c07d80aaf2c71
  upgradeable: 'yes'
  admin: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 55
impact: liveness
action: Tell the owner keys to send their calls directly, not as signed messages, before moving those accounts to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a113d86805a4be07c25b7718cc9c182fa41ab331'
  says: the proxy runs implementation 0xa113d868
  for:
  - notes
- id: owner
  storage: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  slot: '0xf364fa666b2e082663ca7dd04c16a2c736d1990df80fd97015fe242a48f33a00'
  is: '0x000000000000000000000000df11c64096bd36973eed083f36913fe521cab38e'
  says: the stored owner is 0xdf11c640
  for:
  - whose
- id: owner-view
  call: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  data: '0x63118a51'
  is: '0x000000000000000000000000df11c64096bd36973eed083f36913fe521cab38e'
  says: the contract's own owner() answers 0xdf11c640
  for:
  - notes
- id: owner-code
  code: '0xdf11c64096bd36973eed083f36913fe521cab38e'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xdf11c64096bd36973eed083f36913fe521cab38e'
  is: 19
  says: 'the owner key has sent 19 transactions: a live key'
  for:
  - notes
- id: key-code
  code: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: empty
  says: the fixed key has no code at the block
  for:
  - notes
- id: key-nonce
  nonce: '0xa72df45a431b12ef4e37493d2bcf3d19af3d24fa'
  is: 3
  says: 'the fixed key has sent 3 transactions: a live key'
  for:
  - notes
- id: ecdsa
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 606082015282805260015afa
  says: the signed path calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-owner
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 61526c8339815191525461034695610fb195610fab939092610fa292610f7e929091610f79916001600160a01b0390811691168114908115610fbd57
  says: the recovered address is compared with the stored owner, read with SLOAD from the slot the code loads at
    0x526c
  for:
  - evidence-1
  - what
- id: cmp-const
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b73a72df45a431b12ef4e37493d2bcf3d19af3d24fa915014
  says: failing that, with the constant 0xa72df45a
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 546001600160a01b03163314801561401c5790565b5073a72df45a431b12ef4e37493d2bcf3d19af3d24fa33149056
  says: the helper at 0x3ff8 returns true when the caller is the stored owner or 0xa72df45a
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b6115da3661158d565b906115e6939293613ff8565b156102a057610346936115f893612cdb56
  says: 0x8550c6ad reverts unless that helper passes, then runs the routine at 0x2cdb
  for:
  - evidence-2
  - what
- id: exec
  bytecode: '0xa113d86805a4be07c25b7718cc9c182fa41ab331'
  has: 5b9092919283471061409457600081610e7094956020839451920190855af161404f611cec56
  says: the executor checks the balance and makes one CALL with the data and value it was given
  for:
  - what
  - whose
- id: direct-call
  call: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  data: '0x8550c6ad00000000000000000000000004202d7ec47587562e622a2f4f1fbc7fac588473000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000004313ce56700000000000000000000000000000000000000000000000000000000'
  from: '0xdf11c64096bd36973eed083f36913fe521cab38e'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000006'
  says: the owner makes this contract call USDC's decimals() and the contract returns 6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-denied
  call: '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  data: '0x8550c6ad00000000000000000000000004202d7ec47587562e622a2f4f1fbc7fac588473000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000004313ce56700000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: a caller that is neither the owner nor the fixed key is refused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04202d7ec47587562e622a2f4f1fbc7fac588473'
  is: '0'
  says: this address holds no ETH
  for:
  - notes
- id: replay-today
  replay: '0xcc8005732f8e4ec4353ef3eda240e2417a5bd8df59de930894e7cda40f02017a'
  run: today
  ok: true
  says: the real transaction's signed call to this address succeeds today
  for:
  - evidence-3
- id: replay-code
  replay: '0xcc8005732f8e4ec4353ef3eda240e2417a5bd8df59de930894e7cda40f02017a'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the same call reverts
  for:
  - evidence-3
  - justification
  - what
- id: replay-delegated
  replay: '0xcc8005732f8e4ec4353ef3eda240e2417a5bd8df59de930894e7cda40f02017a'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at the signer keeps working
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04202d7e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Account 0x04202d7e: the row''s issue is wrong. Its signed path recovers with ecrecover and accepts
    the stored owner 0xdf11c640 or the fixed key 0xa72df45a, but the owner can make the same call directly through
    0x8550c6ad, so the finding is signed-shortcut-lost (PQ-19), not signer-upgrade-only. Filed as contract-04202d7e-signed-shortcut-lost
    (candidate, unverified implementation). The replay shows the signed call working today and reverting once the
    signer''s account has code. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed path recovers with ecrecover and accepts the stored owner or the fixed key 0xa72df45a, while the direct function 0x8550c6ad admits the owner and runs the same call; the replay shows the signed call working today and reverting with code at the signer."
  claims: "d5089dac398fe320c9f9ebee633a28e0ce350c81138fc60a493a4916d554a99e"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: the proxy runs implementation 0xa113d868, whose signed path recovers with ecrecover and compares the answer with the stored owner or the fixed key 0xa72df45a, while the direct 0x8550c6ad lets the owner or that key run the same call (a live owner call through it returned USDC's 6 decimals) and refuses any other caller; both keys are live and codeless, and nothing locks."
  claims: "d5089dac398fe320c9f9ebee633a28e0ce350c81138fc60a493a4916d554a99e"
related: []
---

## What happens

This account executes a call for its owner or for a fixed key, on an ECDSA signature. The owner can make the same call directly, without a signature. An owner whose account takes real code loses the signed path and keeps the direct one, so nothing locks.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa113d86805a4be07c25b7718cc9c182fa41ab331#code): the signed path recovers the signer and accepts the stored owner or the fixed key.
- [Bytecode](https://etherscan.io/address/0xa113d86805a4be07c25b7718cc9c182fa41ab331#code): a direct function admits the owner as the caller and runs the call it is given.
- [Transaction](https://etherscan.io/tx/0xcc8005732f8e4ec4353ef3eda240e2417a5bd8df59de930894e7cda40f02017a): a real signed call to this account works today and reverts once the signer's account has code.

## Reviewer notes

### Mechanism

The proxy 0x04202d7e delegates to implementation 0xa113d868 (unverified). Signed path 0x4348352c (entry 0x0e73): it requires a target other than this contract, hashes the call with the nonce at slot ns+0x0a, recovers the signer with ecrecover (a STATICCALL to 0x01 at 0x4783, result read at 0x0f32) and compares it with SLOAD(ns+0) (0x0f31) or, failing that (0x0fbd), with the constant 0xa72df45a; on a match it stores nonce+1 (0x0f7e) and hands msg.value and the data to the executor 0x406e, which checks the balance and makes one CALL. 0x04964aeb is a second signed path with the same two comparisons. Direct path 0x8550c6ad(account, target, data) (entry 0x15d1): the helper 0x3ff8 returns true when CALLER equals SLOAD(ns+0) or 0xa72df45a; then 0x2cdb, when its first argument is this contract, hands the data to the same executor 0x406e, which calls the second argument with it (a call from the owner returns USDC's decimals, 6), and otherwise forwards the same call to the first argument. State at the block: owner 0xdf11c640 (no code, nonce 19), fixed key 0xa72df45a (no code, nonce 3), balance 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: signer-upgrade-only: the fixed key can only be replaced by an upgrade, but the owner's key is a storage value and the owner keeps the same call by a direct call, so its holder is not locked out; choosing between patterns puts a holder that keeps the act by a direct call at PQ-19.
- Ruled out: A lock of the account's funds: this address holds no ETH at the block, and the owner needs no signature for a direct call.
- Ruled out: The family replay: its inner call in the Multicall3 batch targets this address with 0x04964aeb, one of this contract's own signed paths, so the revert under code at the signer is this contract's check and not another step's.
- Ruled out: The EIP-1967 admin slot holds 0xa72df45a, but the proxy's own code compares the caller with 0x32f1c01f and never reads that slot; the admin plays no part in this card.
- Ruled out: Other addresses running this code (15 more) are their own rows; this card states this address's state alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
