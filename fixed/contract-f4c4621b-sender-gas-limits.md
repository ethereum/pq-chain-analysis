---
id: contract-f4c4621b-sender-gas-limits
format: 2
title: Transactions to this contract can run out of gas once EIP-8151 activates
status: candidate
severity: LOW
justification: A real transaction used 200,834 of its 203,595 gas; under the change it runs out at the same limit.
  The sender sets it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  code: bytecode
  code_url: https://etherscan.io/address/0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94310e76fd1dab94098af7a6899a0029cafd8692'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Re-estimate gas limits for this contract before EIP-8151 activates.
evidence_level: bytecode
checks:
- id: run-today
  replay: '0xb135fb8aa7249076114c8aa88c4f7c144954cff58b7803026aff4cb805de9eec'
  run: today
  ok: true
  says: the real transaction succeeds today
  for:
  - action
  - evidence-1
  - justification
  - what
- id: run-change
  replay: '0xb135fb8aa7249076114c8aa88c4f7c144954cff58b7803026aff4cb805de9eec'
  run: eip8151
  ok: false
  says: the same transaction runs out of gas with the change
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code-here
  code: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  is: contract
  bytes: 23770
  says: the address runs its own code
  for:
  - what
- id: mint-fn
  selector: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  fn: mint(address,(address,address,uint256,uint16,uint16,uint16,uint16,uint16,uint256,uint256,bytes))
  says: the code has the signed mint function the real transaction called
  for:
  - what
  - notes
- id: real-tx
  tx: '0xb135fb8aa7249076114c8aa88c4f7c144954cff58b7803026aff4cb805de9eec'
  to: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  ok: true
  says: the real mint is a direct call its sender sent, and it succeeded
  for:
  - justification
  - what
- id: slot-14
  storage: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  slot: '0x0e'
  is: '0x000000000000000007087e7637cb290d06673059e0ad4d53b32ebfa348fa2710'
  says: one slot packs the 1,800 s signature window, the stored signer and the supply cap of 10,000
  for:
  - what
  - notes
- id: signer
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  fn: getSigner()(address)
  from: '0x94310e76fd1dab94098af7a6899a0029cafd8692'
  is: '0x7e7637cb290d06673059e0ad4d53b32ebfa348fa'
  says: the stored signer is still the key that signed the real mint
  for:
  - what
  - notes
- id: minted
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  fn: getCounterValue()(uint256)
  is: 461
  says: the mint counter is at 461, below the cap of 10,000
  for:
  - what
  - notes
- id: wallet-count
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  fn: stageMintingTracker(address,uint16)(uint16)
  args:
  - '0x9cf1ae83d7138a179d277a12263bb66f4542b233'
  - 100
  is: 221
  says: the real minter holds 221 mints in stage 100, under the signed limit of 901
  for:
  - notes
- id: old-sig
  call: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  data: '0xdabbdac40000000000000000000000006d3acae715fd579f92d6bd3e0c91b6580ecaa28e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000009cf1ae83d7138a179d277a12263bb66f4542b2330000000000000000000000007e7637cb290d06673059e0ad4d53b32ebfa348fa0000000000000000000000000000000000000000000000000000000000000aeb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000038500000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006af05e7a000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000419c521613aed358e72e9f1416d0ef2e649d389bfbf5c846776b09ef79bcb8e14f62bd3fb224fe743162b122adfd0715811e1255e991c8be53d2483ec8a2aef73c1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9cf1ae83d7138a179d277a12263bb66f4542b233'
  reverts_with: 'SIGNATURE_EXPIRED'
  says: the real mint sent again at the block reverts because its signature has expired
  for:
  - what
  - notes
- id: last-mint
  logs: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  topic: '0x3174120a43a511ebe7918168a900261f113b114b0d602b6a1857e4f1963825b3'
  from: 26421632
  to: 26421632
  min: 1
  says: a signed mint went through at block 26,421,632
  for:
  - notes
- id: gas-forward
  bytecode: '0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a'
  has: '5afa'
  says: the code passes all remaining gas to a static call (GAS then STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-gas-0xf4c462, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: A real transaction to this contract has almost no gas headroom: the published replay reproduces its
    receipt today and runs out of gas under EIP-8151 at the same limit, because a signature check costs more. PQ-18,
    LOW: the sender sets the gas limit and can raise it. Correction by the reader before the refuter: the action
    now starts with a verb. The refuter (run by the reader after sub-agent timeouts) agreed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published replay reproduces the real transaction's receipt today and runs out of gas under EIP-8151 at the same sender-set limit, because the signature check costs more; the sender can raise the limit, so PQ-18 LOW. The address runs its own code."
  claims: "d28b7dff12bc0bb21dfab3de75b1685c7a7316366f995cf6a0fbc48b67e283c1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Replays: the real mint succeeds today and fails under EIP-8151 at its sender's 203,595 limit (2,761 gas spare); path live: signer set, 461/10,000 minted, and an override-time call mints."
  claims: "938dd1257d1c33c35fa4687c05b20c40f1ef1644e275e8002b5a79b24af0e8c0"
related: []
---

## What happens

This NFT mints only with a fresh signature from its stored signer. The path is live: that signer is still set and 461 of 10,000 passes are minted. A real mint used 200,834 of its 203,595 gas; with the change it runs out of gas at that limit, which its sender set.

## Evidence

- A [real transaction](https://etherscan.io/tx/0xb135fb8aa7249076114c8aa88c4f7c144954cff58b7803026aff4cb805de9eec) used 200,834 of its 203,595 gas and succeeds today.
- The same transaction, replayed with the change, [runs out of gas](https://etherscan.io/address/0xf4c4621b88b52f3f5eaa71986a003f0f98a16d7a#code) at that limit.

## Reviewer notes

### Mechanism

The study replayed the real transaction 0xb135fb8aa7249076114c8aa88c4f7c144954cff58b7803026aff4cb805de9eec: with today's prices it succeeds and uses 200,834 gas of its 203,595 limit; with EIP-8151 active the same transaction at the same limit runs out of gas. The contract's code is unchanged; the extra gas per recovery is what the limit lacks.
The transaction called mint(address,tuple) (selector 0xdabbdac4). Read from the bytecode, the path requires tx.origin to be the caller, msg.value at least the signed price times the signed quantity (both 0 and 1 here), the signed timestamp plus the stored window (1,800 s) not before the block, the recovered address equal to the stored signer, the caller's per-stage and overall mint counts plus the quantity within signed limits (901 and 10,000 here), and the mint counter plus the quantity within the signed stage end (1,000) and the stored cap (10,000). The owner can change the signer and the cap. No pause flag guards it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Path state at the block: live. The stored signer is the key that signed the real mint, 461 of 10,000 are minted, the real minter's stage count is 221 of a signed 901, and a mint went through at block 26,421,632. The real mint sent again reverts with SIGNATURE_EXPIRED: each mint needs a fresh signature.
- Gas: the code passes all remaining gas to its static calls; the limit that runs out is the transaction's own.
- Ruled out: A gas amount fixed in the code: the scan records no constant gas for the recovery; the limit that fails is the sender's.
- Ruled out: A signature the contract checks again later: the transaction is a single call that spends its signatures.
- Ruled out: A fund loss: the transaction only fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-15: second reading on #2828 (parithosh:01a25a43-beea): path state and its guards added; the sentence that the sender fixes it with more gas is replaced by the fact that the limit is the sender's, and moved to Questions.

### Questions

- No published replay runs this transaction with more gas: does it succeed with a higher limit?
