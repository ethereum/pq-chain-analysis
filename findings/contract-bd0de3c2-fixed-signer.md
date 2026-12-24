---
id: contract-bd0de3c2-fixed-signer
format: 2
title: Deposits stop if the signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the deposit and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  code: bytecode
  code_url: https://etherscan.io/address/0xbd0de3c284d6a218c4e8015f7a53e740317d0507#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  has: 600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the address stored in slot 4
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  has: 5b6000600187878787604051600081526020016040526040516134ac9493929190614c16565b6020604051602081039080840390855afa
  says: the recovery staticcalls precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: key
  storage: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  slot: '0x4'
  is: '0x976ea74026e726554db657fa54763abd0c3a0aa9'
  says: slot 4 holds the key the code compares against
  for:
  - evidence-1
  - what
- id: key-code
  code: '0x976ea74026e726554db657fa54763abd0c3a0aa9'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the key's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: tx
  tx: '0x290bd890aa6605dcc1ab0d519b9934776b8a85f7fea4d434be626b9078dbdf7d'
  to: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  ok: true
  says: a deposit into this contract succeeded
  for:
  - evidence-2
  - what
- id: no-setter
  bytecode: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  has: 600460006101000a
  absent: true
  says: no write to slot 4 in the compiler's usual address-store form
  for:
  - justification
  - what
- id: setter-shape
  bytecode: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  has: 600360006101000a
  says: the same form does appear for slot 3, the protocol wallet that updateProtocolWallet sets
  for:
  - justification
  - what
- id: paused
  call: '0xbd0de3c284d6a218c4e8015f7a53e740317d0507'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: "who-sends"
  tx: "0x9d5b70f885d82d29793045f1d6743e0eabb35b4d88e91de983bd9698e24504b1"
  to: "0xbd0de3c284d6a218c4e8015f7a53e740317d0507"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bd0de3c2, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: card must state the contract is dormant (28 signed deposits, last block 20,864,115,
    none in 90 days, $0.63 held); title: ''Presale'' not backed by any check (unverified code, no name); action/whose
    left empty: should say the signer must not move its account to real code; owner EOA 0x1cf9 cannot replace the
    key (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified deposit contract (depositCoin/depositUSDC/depositUSDT call one check that recovers with
    ecrecover, all gas forwarded, and compares with the key in slot 4; slot 4 is an EIP-7702-delegated account that
    recovered in 28 traced calls Sept-Oct 2024; no function writes slot 4 in the runtime, owner a live plain account
    with only ownership/pause/rescue powers; holds about 0.63 USD): moved from rotate-signer-before-migrating to
    fixed-signer, INFORMATIONAL PQ-17, candidate (unverified). Refuter disagreed on four points. (1) Title said
    ''Presale'', which no check backs: I changed it to ''Deposits stop if the signing key''s account takes real
    code''. (2) Action empty: the rule is to address the action to whoever holds the key and leave it empty when
    the holder is unknown; nothing shows who holds slot 4''s key, so it stays empty. (3) whose empty: no check shows
    whose funds. (4) Dormancy not stated: header shows 0 transactions in 90 days, and the evidence bullet dates
    the last signed deposit transaction (Oct 2024). Open on the card: confirm from the constructor that only it
    wrote slot 4.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositors hold the key's signature and lose the deposit; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "e3e73396ac0d0d55c7d96eb523e29746500b88b69abc01d855e895ddd5c5e8a2"
related: []
---

## What happens

Its deposit functions accept a signature only if it recovers to one stored key. That key's account holds an EIP-7702 delegation, which keeps working; real code there would stop every deposit. Depositors cannot make it vouch. No function can set the key; the contract is not paused.

## Evidence

- [The code](https://etherscan.io/address/0xbd0de3c284d6a218c4e8015f7a53e740317d0507#code) compares the recovered address with the key stored in slot 4.
- A signed deposit succeeded in [this transaction](https://etherscan.io/tx/0x290bd890aa6605dcc1ab0d519b9934776b8a85f7fea4d434be626b9078dbdf7d).

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. The function at 0x1e6f hashes the message (0x0dbe, 0x1c43), recovers with ECDSA (0x22f8 -> staticcall to precompile 1 with all gas at 0x34bd) and compares with SLOAD(slot 4) at 0x1ea1-0x1ef1. depositCoin, depositUSDC and depositUSDT call it (six call sites); the *To variants revert. Slot 4 holds 0x976e..0aa9 (EIP-7702 delegation at the block; it recovered in 28 traced calls Sept-Oct 2024). Writes found: owner/pause (slot 0), reentrancy flag (1), protocolWallet (3, updateProtocolWallet), stage and balance state; none to slot 4, so only the constructor set it. The old row's setter (owner handover) changes the owner, not this key. Amended text: depositors send the key's signature and lose the deposit when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the compare at 0x1ea1 is a plain EQ with the stored address; no ERC-1271 call is made.
- Ruled out: gas: the recovery forwards all gas (GAS before STATICCALL), so no fixed-gas fault.
- Ruled out: owner path: owner functions are setStage, updateProtocolWallet, updateTotalSold, rescueFunds, pause, unpause, transferOwnership, renounceOwnership; none deposits without a signature.
- Ruled out: dossier: no calls to this address in the 90 days to the block (a lead, not re-checked).

### Questions

- No verified source exists: confirm from the constructor or source that nothing but the constructor wrote slot 4 (I found no write in the runtime bytecode).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
