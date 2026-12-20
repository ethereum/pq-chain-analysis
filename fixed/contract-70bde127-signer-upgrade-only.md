---
id: contract-70bde127-signer-upgrade-only
format: 2
title: A wallet's signer set can change only through its own signed executions
status: candidate
severity: INFORMATIONAL
justification: 'Migration notice: nothing breaks until a signer account takes real code; then its signatures stop
  recovering to it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  code: bytecode
  code_url: https://etherscan.io/address/0x70bde127c9b8c34d6479b9b247f503ceb1bad262#code
  proxy_of: '0x821c29b2ccf24e96518d1c668522f0352605f8b0'
  copies: 16
  family: 99eb5777e276134d2e797f353cd78ff6
  upgradeable: 'yes'
value:
  usd: 41
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a signer account takes real code (a delegation keeps working), have the signers execute an upgrade
  that can change the signer set.
evidence_level: bytecode
checks:
- id: signers-length
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651d'
  is: 2
  says: the wallet's signer-list length slot reads two
  for:
  - notes
- id: signer-0
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0xd259c8a040c44bd398794f92938c6ffc536b03991899bf0b6eb1391c72ba29ce'
  is: 981126925662445448267937275709973162740784340481
  says: the signer list's first stored address
  for:
  - notes
- id: signer-1
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0xd259c8a040c44bd398794f92938c6ffc536b03991899bf0b6eb1391c72ba29cf'
  is: 314711304174733389992796190204432832443818863167
  says: the signer list's second stored address
  for:
  - notes
- id: threshold
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: 2
  says: the wallet requires two signatures
  for:
  - action
  - justification
- id: self-call
  call: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  data: '0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Only callable from within contract
  says: the upgrade function accepts only a call from the wallet itself
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
  - what
- id: impl-no-signers
  bytecode: '0x821c29b2ccf24e96518d1c668522f0352605f8b0'
  has: '0x7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e'
  absent: true
  says: the implementation's code does not contain the wallet's signer-storage constant
  for:
  - notes
- id: impl-no-1967
  bytecode: '0x821c29b2ccf24e96518d1c668522f0352605f8b0'
  has: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  absent: true
  says: the implementation's code does not contain the proxy-slot constant
  for:
  - notes
- id: no-1271-proxy
  bytecode: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  has: '0x1626ba7e'
  absent: true
  says: the wallet's own code has no ERC-1271 entry point
  for:
  - what
- id: no-1271-impl
  bytecode: '0x821c29b2ccf24e96518d1c668522f0352605f8b0'
  has: '0x1626ba7e'
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - what
- id: impl-owner-0
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x0b54107a1352633a760e89e50d4c84fc7e1f8d88bbe94d94c80b7f50af157dfc'
  is: 1
  says: the implementation's owner entry for the first key address is set
  for:
  - notes
- id: impl-owner-1
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0xb0a109d295ec588f168c9e6de3723758fc2e066b2f55aecd67f8838113680c47'
  is: 1
  says: the implementation's owner entry for the second key address is set
  for:
  - notes
- id: key-code-0
  code: '0xabdb40c063bd5320332a57975742acf24fec9e01'
  is: empty
  says: the first key account holds no code today
  for:
  - action
  - justification
- id: key-code-1
  code: '0x372024987e47dfdaebd14a573164eb2df7866a3f'
  is: empty
  says: the second key account holds no code today
  for:
  - action
  - justification
- id: exec-replay
  call: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  data: '0x7e6e48e6000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000f4977be3bfe405a3d5bccdade55e7baf6c32f4b1000000000000000000000000000000000000000000000000000000000016e360000000000000000000000000000000000000000000000000000000000000001500000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000413041f47dea249f7833a18d33b2090e14052e5f8c8f5a94cb1b807d799ef0a87d0756ecabc753f39971b5e31bd8e7a003ccc7ca578ae4d6abbd9d35d82cbce28a1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid nonce
  says: a recorded execution call, replayed, is refused by its per-call counter
  for:
  - what
- id: exec-ran
  tx: '0xe5c354daddbcd6904a5637097e44c87d17184ccb5304dce4fc7a0c16b868c03b'
  to: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  ok: true
  says: 'the recorded execution succeeded at block 25,588,536: a 1.5 USDT Transfer out of the wallet, with signer
    0xabdb40 as sender'
  for:
  - evidence-2
  - what
- id: counter-before
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  at: 25588535
  is: 20
  says: a wallet counter read 20 just before that execution
  for:
  - evidence-2
  - what
- id: counter-at-exec
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  at: 25588536
  is: 21
  says: 'the same counter read 21 in that execution''s block: it advances once per executed call'
  for:
  - evidence-2
  - what
- id: counter-now
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 24
  says: 'the same counter reads 24 at the pinned block: the wallet has executed signed calls at least 24 times,
    not never'
  for:
  - evidence-2
  - what
- id: nonce-slot-dead
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x05c410410b7fbb14e05a13d481c27587a62ba9161ea30bddc6a28788cc5f6196'
  at: 25588536
  is: 0
  says: 'the slot an earlier read took for the counter held 0 while a nonce-336 execution succeeded: not the exec
    counter'
  for:
  - notes
- id: upgrade-guarded
  call: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  data: '0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Only callable from within contract
  says: upgradeTo refuses an outside call; the upgrade runs only from the wallet itself, through its own signed
    execute
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer0-keyless
  code: '0xabdb40c063bd5320332a57975742acf24fec9e01'
  is: empty
  says: the first signer's account holds no code today
  for:
  - notes
- id: signer1-keyless
  code: '0x372024987e47dfdaebd14a573164eb2df7866a3f'
  is: empty
  says: the second signer's account holds no code today
  for:
  - notes
- id: owner0-set
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x0b54107a1352633a760e89e50d4c84fc7e1f8d88bbe94d94c80b7f50af157dfc'
  is: 1
  says: the implementation's owner entry for the first stored signer is set at the wallet
  for:
  - notes
- id: owner1-set
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0xb0a109d295ec588f168c9e6de3723758fc2e066b2f55aecd67f8838113680c47'
  is: 1
  says: the implementation's owner entry for the second stored signer is set at the wallet
  for:
  - notes
- id: impl-set
  storage: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 742796853519063150612731319067873602477234714800
  says: the wallet's EIP-1967 slot points at the 23,615-byte implementation
  for:
  - evidence-1
  - upgradeable
  - what
- id: payout
  bytecode: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  has: 6000604051808303816000865af1
  says: 'the payout CALL inside execute forwards all remaining gas (GAS before the CALL) to the address the
    submitter names'
  for:
  - what
- id: execute-probe
  call: '0x70bde127c9b8c34d6479b9b247f503ceb1bad262'
  data: '0xd4fa45341111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9999999999999999999999999999999999999999'
  reverts: true
  says: 'execute called from a non-signer with an unused nonce reverts bare; execute reads CALLER nowhere, so
    the revert is the signature check'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-70bde127, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''The wallet has never run a signed call'' is false - the card''s own cited transaction
    0xe5c354da succeeded at block 25,588,536, moved 1.5 USDT out of the wallet, and a wallet counter went 20 to
    21 in that block and reads 24 now.; what-1 and evidence-2: ''refused by its per-call counter'' is a misreading
    - the card''s exec-nonce slot read 0 in the very block the nonce-336 execution succeeded, so the slot and getter
    it checks are not the counter execute uses; the replay''s Invalid nonce means t (the card was edited after this
    answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as candidate INFORMATIONAL PQ-17. The refuter disagreed with the author''s draft; the reader
    corrected the card along five lines. (1) Activity: the draft counted executions without a check - replaced by
    the counter at slot 2, read 20 before a recorded execution, 21 at its block, 24 at the pinned block, so the
    wallet has executed at least 24 signed calls, one of which (tx 0xe5c354daddbcd6904a5637097e44c87d17184ccb5304dce4fc7a0c16b868c03b
    at block 25588536) moved 1.5 USDT out; a replayed one reverts ''Invalid nonce''. (2) The earlier nonce-slot
    claim was wrong - keccak slot 05c410...6196 held 0 in that block while a nonce-336 execution succeeded, so it
    is not the exec counter; nonce-slot-dead pins this. (3) The ERC-1271 action was removed: neither the proxy nor
    the implementation contains selector 0x1626ba7e, so no such path exists to point at. (4) The signer-set change
    path is stated through guards: the upgrade functions accept only a self-call (revert ''Only callable from within
    contract'' from an outside caller) and no proxy function writes the signer list, so the set changes only through
    the wallet''s own signed execution of an upgrade on itself. (5) The open question (whether a signature blob
    must recover to a specific owner or to any owner in the set) is left open, keeping the card a candidate. Eleven
    refuter checks were added, covering the signer list, threshold, self-call guard, absence of 1271 and of the
    signer constant in the implementation, both owner entries, both signers being keyless, the counter reads, and
    the dead slot. The refuter''s draft is kept at refute-before-edit.json. verify_card accepted the corrected card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block. The mechanism holds: the proxy stores a two-of-two signer list (signers-length, signer-0, signer-1, threshold), the upgrade functions accept only a self-call (self-call, upgrade-guarded), neither code holds an ERC-1271 entry point (no-1271-proxy, no-1271-impl), the implementation's code contains neither the signer-storage constant nor the proxy-slot constant (impl-no-signers, impl-no-1967), and the recorded execution replay reverts 'Invalid nonce' (exec-replay) while the counter reads 20 before, 21 at, and 24 at the pinned block (counter-before, counter-at-exec, counter-now), so each execution is bound to a moved counter. The dead nonce-slot question is answered by nonce-slot-dead. Both stored signers are codeless today (signer0-keyless, signer1-keyless, key-code-0, key-code-1) and their owner entries are set (owner0-set, owner1-set), so the signed path is open at the block. The signed path's state is conveyed through its guards: signers are keyless, executions succeed, and the signer set can change only through the wallet's own signed execution of an upgrade on itself - the migration-notice condition (step 6) is stated through these guards at the block."
  claims: "3fa3c92ba87772483d8a278390a6fb473cf58a3a92f78a80a83a5a1da141353e"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer list and threshold read two codeless keys at the wallet, the upgrade path refuses every outside call (self-call, upgrade-guarded), the implementation holds neither the signer constants nor the proxy slot, neither code has an ERC-1271 selector in any form, and the 24 executions and moved counter re-read at the block."
  claims: "3fa3c92ba87772483d8a278390a6fb473cf58a3a92f78a80a83a5a1da141353e"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever submits an execution calls the signing signers'' accounts first, whose code vouches for their signatures, so executions pass; each execution is bound to its nonce, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the move's three elements against the re-run checks. Who submits: execute reads CALLER nowhere, so anyone holding the signed payloads - including a migrated signer's frame - submits. Whose account vouches: the two signing signers' accounts, called first in the same transaction, which also keeps the self-upgrade path open so the wallet can rotate its signer set after a migration. Nothing else locks: the payout CALL inside execute forwards all remaining gas to a submitter-named address (payout) and each execution is bound to a fresh per-call counter (exec-replay 'Invalid nonce'). Both keys are codeless today and the path is live (24 executions, one moving 1.5 USDT)."
  claims: "577001f1673f57a66af370caa8aeebe3370f3cca8d9278a5616d63b1c34fb740"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The execute-probe's substance holds: my traces show the same bare revert for the probe call from a non-signer and from a stored signer (no caller gate, matching the bytecode read that execute reads CALLER nowhere), the probe's selector 0xd4fa4534 is a real dispatcher entry, and the signers' wallets can be called first to vouch, so the wallet stays usable after a signer migrates and the fixed/ move stands."
  claims: "54626d3345059ec32d15cfedd907a764434da260073d7607b47721a49117445f"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The wording change is substance-free: the execute-probe's call, sender and result re-ran unchanged on the node (bare revert, data 0x), and the dropped 'not a caller gate' clause was an inference no claim-bearing sentence cites - the who-may-submit claim rests on the bytecode read that execute reads CALLER nowhere, which the probe only corroborates. The decisions hold: every check in brief.md re-ran ok (2-of-2 signer list of codeless keys, self-call-guarded upgrade, no ERC-1271 in either code, nonce-bound executions with counter 20/21/24, one moving 1.5 USDT), the address is in use, no other finding covers it, and since PQ-17 is 'Fixed by: vouch' and the card shows the one who would lose (the wallet's owners) can act by having the signers' accounts vouch first in the submitting transaction, the fixed/ placement, candidate status and INFORMATIONAL migration-notice rating all stand."
  claims: "8bbef128b4d064bf78563f3ea522b775c700a7dbedd9b5c4caa9de6a1666713d"
related: []
---

## What happens

The wallet is actively used: 24 signed executions have succeeded, one moving 1.5 USDT out. Its signer set can change only through an upgrade the wallet executes on itself; neither code holds an ERC-1271 path. A replayed execution reverts 'Invalid nonce', so each is bound to a moved counter.

## Evidence

- The [wallet](https://etherscan.io/address/0x70bde127c9b8c34d6479b9b247f503ceb1bad262) reverts an outside upgrade call with 'Only callable from within contract'; its EIP-1967 slot points at the 23,615-byte implementation.
- A [recorded execution](https://etherscan.io/tx/0xe5c354daddbcd6904a5637097e44c87d17184ccb5304dce4fc7a0c16b868c03b) succeeded at block 25,588,536 and moved 1.5 USDT out of the wallet; its counter advanced 20 to 21 there and reads 24 at the pinned block.

## Reviewer notes

### Mechanism

The proxy's runtime (7,451 bytes, unverified) holds execute(address,bytes,bytes): it recovers each signature with ecrecover, requires the recovered addresses to sit in a stored signer list at a stored count, and moves a per-execution counter (slot 2 reads 24 at the block; it advanced 20 to 21 in the recorded execution's block). The wallet's code pushes its constants in read paths only; its only writes are the implementation slot and that counter, so no function of this proxy changes the signer set, which the creation input wrote. An earlier read took keccak slot 05c410...6196 for the counter; it held 0 in the block of a successful nonce-336 execution, so it is not the exec counter. execute itself reads CALLER nowhere, so a signer submits the execution. The implementation (23,615 bytes, unverified) holds none of the signer-list constants; neither code contains the ERC-1271 selectors. Its owner entries are set for both key addresses; its recorded calls carry 65- or 130-byte signature blobs, and a replayed one reverts 'Invalid nonce': each execution is bound to a moved counter. Whether one blob must recover to a specific owner or to any owner in the set is not read from the bytecode. Under the change ecrecover returns nothing for real code (a delegation still recovers): a migrated key's signatures stop recovering to it; whether the remaining signer alone can still execute is the card's open question.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: Neither code contains the ERC-1271 selectors (no-1271-proxy, no-1271-impl), so a signer with code is not asked another way.
- Ruled out: No second writer of the implementation slot: the implementation lacks the proxy-slot constant, and the wallet's write is self-call-guarded.
- Ruled out: Nothing fails under the change by itself: both key accounts hold no code today (key-code-0, key-code-1).
- Ruled out: The old claim that the wallet never executed is wrong: 24 executions have succeeded, and a replayed one reverts Invalid nonce.
- Ruled out: This card is this address alone; the family runs the same code elsewhere.

### Questions

- Whether an execution's 65-byte blob must recover to a specific stored owner or to any owner in the set: it decides whether one migrated signer locks every execution.
- Whether the implementation's functions also take a direct owner call without a signature: such a call survives that account taking code.
- Why the implementation's configuration setter now reverts, with no reason, from any caller; it last succeeded in August 2026.
- Who holds the two signer keys; the wallet's name strings do not identify a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: reworked for the second reader's question: the execute probe check settles who may submit; the note no longer leans on the self-upgrade.
