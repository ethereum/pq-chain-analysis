---
id: contract-fd1e02b4-fixed-gas-recovery
format: 2
title: Wallet gives signature recovery a fixed 3,072 gas; nothing leaves after EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  code: decompiled
  code_url: code/0x46550840f29528f1c203e196cc1082e1c1423c7cddb471748db9517c485ca81d.sol
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 2327
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign a transfer of the 1.29 ETH and token balance to a new wallet before EIP-8151 activates; this code has
  no upgrade path.
evidence_level: executed
checks:
- id: gas
  bytecode: '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - justification
  - what
- id: selfonly
  bytecode: '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - justification
- id: nodelegate
  code: '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: o1
  storage: '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  slot: '0x000000000000000000000000a168e54dee232e553517a5d0a7dfedda064e0963'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xa168e54d… is a stored key
  for:
  - action
  - what
  - whose
- id: o2
  storage: '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  slot: '0x000000000000000000000000ecca2883b1ab175e22d48d8de14eb7feeb46600d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xecca2883… is a stored key
  for:
  - action
  - what
  - whose
- id: c1
  code: '0xa168e54dee232e553517a5d0a7dfedda064e0963'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: c2
  code: '0xecca2883b1ab175e22d48d8de14eb7feeb46600d'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfd1e02b42694e845fbf28741e5ce9881507d9551'
  is: '1289507279268591471'
  says: the wallet holds 1.29 ETH
  for:
  - action
  - what
  - whose
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-2
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-2
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  run: today
  ok: true
  says: the transfer passes under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  run: eip8151
  ok: false
  says: the same transfer fails under EIP-8151 with no signer migrated
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-fd1e02b4, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified 1,041-byte wallet (17,653 copies): its STATICCALL to the ecrecover precompile forwards
    a constant 0x0c00 (3,072) gas, below the new price, so every signature fails under EIP-8151 with nobody migrating;
    no proxy, no DELEGATECALL, and its key-change functions go through the same check. A copy''s real transfer replays
    ok today and fails under EIP-8151. PQ-14, CRITICAL: gas fixed in code, no update path. The card is this address''s
    own (1.29 ETH); copies need their own rows. Refuter agreed with no objection.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 60206000608060006001610c00fa15156100d057fe STATICCALL 0x01 with 3,072 gas and hit INVALID on failure; key changes are self-only (selfonly bytes); no DELEGATECALL or proxy slot."
  claims: "2fc5553a6c52ed7dfdcf8a1d8e65f59bb9adfdceb3e9fe80b3d86b0681679524"
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: An owner or relayer submitting a payout can warm both signing addresses in the access list. Each 3,072-gas call then covers 3,000 gas; a cold failure aborts the payout."
related: []
---

## What happens

This wallet sends ETH or tokens only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every signature check fails and its 1.29 ETH can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0xfd1e02b42694e845fbf28741e5ce9881507d9551#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

Runtime (1,041 bytes, unverified). The subroutine at 0xa2 writes (hash, v+27, r, s) to memory and runs STATICCALL(gas 0x0c00, address 0x01, in 0x00..0x80, out 0x00..0x20), then ISZERO ISZERO JUMPI, else INVALID (0xfe): if the precompile fails, the whole call reverts. 0x9d55b53f (send ETH) and 0xf063042d (send tokens) both call it twice: the first recovered address must have a non-zero value at the storage slot equal to the address, the second must hold 3; both owners hold 3. Then a CALL forwarding all gas pays out. The other functions 0x7065cb48, 0x173825d9 and 0x7fb372b0 change keys and require msg.sender == address(this), so they run only through a signed call; 0x2f54bf6e and 0xc19d93fb are views; the fallback is STOP. The runtime has no DELEGATECALL, SELFDESTRUCT or proxy slot, so the 3,072 gas stays. Under EIP-8151 a successful recovery costs 3,200 (warm) or 6,100 (cold), above 3,072, for every signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: an update path: the dispatcher lists seven functions, key changes need the wallet itself as caller, and no DELEGATECALL or SELFDESTRUCT opcode is in the runtime.
- Ruled out: a migration notice: the failure needs nobody to migrate; the replay fails under EIP-8151 with no signer code.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address (1.29 ETH, no call in the 90 days to the block, last signed transfer at block 10,737,888).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
