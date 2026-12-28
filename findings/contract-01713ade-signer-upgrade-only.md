---
id: contract-01713ade-signer-upgrade-only
format: 2
title: 'Stakers'' ETH locks if the staking proxy''s fixed signer takes real code'
status: confirmed
severity: HIGH
justification: 'If the signer takes real code, stakers can''t get their ETH or make it vouch; only an upgrade by the live admin helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  code: bytecode
  code_url: https://etherscan.io/address/0x01713ade1c9899a2a56ac188c7254b8eedea557c#code
  proxy_of: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  copies: 1
  upgradeable: 'yes'
  admin: '0xad6c739e5715c01fbbbcb0bbc87739d3c952d998'
value:
  usd: 2599
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Before signer 0x51d4e701 takes real code, admin 0xad6c739e upgrades via c79b1b1a to code with a new signer.
evidence_level: bytecode
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  is: '1440000000000000000'
  says: the proxy holds 1.44 ETH
  for:
  - what
- id: impl
  storage: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000009c6dd9f7edd76685127f321b6bfd3e1401c6028'
  says: the proxy runs implementation 0x09c6dd9f
  for:
  - justification
  - what
- id: admin
  storage: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ad6c739e5715c01fbbbcb0bbc87739d3c952d998'
  says: the proxy's admin is 0xad6c739e
  for:
  - action
  - evidence-3
  - justification
- id: admin-code
  code: '0xad6c739e5715c01fbbbcb0bbc87739d3c952d998'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-3
- id: signer-const
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 7351d4e7014a8c73e3b26a689064cf64cccfd4443c
  says: the implementation pushes signer 0x51d4e701 as a constant
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-str
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation carries the ECDSA invalid-signature error of its recovery
  for:
  - evidence-1
- id: sel-withdraw
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 6399d1d805
  says: the signed withdrawal selector 0x99d1d805 is in the implementation's dispatcher
  for:
  - what
- id: signer-code
  code: '0x51d4e7014a8c73e3b26a689064cf64cccfd4443c'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x51d4e7014a8c73e3b26a689064cf64cccfd4443c'
  is: 11
  says: the signer account has sent 11 transactions
  for:
  - notes
- id: gate-admin
  call: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  data: '0xc79b1b1a00000000000000000000000009c6dd9f7edd76685127f321b6bfd3e1401c6028'
  from: '0xad6c739e5715c01fbbbcb0bbc87739d3c952d998'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000'
  says: the admin passes the 0xc79b1b1a gate and reaches the later check 'a' (same implementation)
  for:
  - notes
- id: signer-cmp
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 7351d4e7014a8c73e3b26a689064cf64cccfd4443c
  says: the signer is a PUSH20 constant in the implementation
  for:
  - notes
- id: signer-empty
  code: '0x51d4e7014a8c73e3b26a689064cf64cccfd4443c'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: direct-gate
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 7351d4e7014a8c73e3b26a689064cf64cccfd4443c3214
  says: the implementation compares tx.origin with the signer (PUSH20 signer ORIGIN EQ), the gate of 5f2f537b
  for:
  - evidence-2
  - what
- id: direct-signer
  call: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  data: '0x5f2f537b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000174876e7ff'
  from: '0x51d4e7014a8c73e3b26a689064cf64cccfd4443c'
  is: 0x
  says: the signer pays 0.01 ETH to an arbitrary address through 5f2f537b with no signature
  for:
  - what
- id: direct-dead
  call: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  data: '0x5f2f537b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000174876e7ff'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000015300000000000000000000000000000000000000000000000000000000000000'
  says: anyone else is stopped at that gate
  for:
  - what
- id: direct-used
  logs: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  topic: '0x14a9beeaab212ea7481b3cc64d889addbe17bbbb62723cdf2881073a58b37979'
  from: 26325438
  to: 26325438
  count: 1
  says: a direct payout event at block 26325438 (tx 0x6095cb8b, sent by the signer to 5f2f537b)
  for:
  - evidence-2
- id: recover-gas
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 840390855afa
  says: the recovery staticcall forwards GAS, not a fixed amount
  for:
  - notes
- id: no-1271
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - notes
- id: upgrade-gate
  bytecode: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  has: 336001600160a01b0382161480610202575032
  says: the 0xc79b1b1a branch passes on CALLER == admin or ORIGIN == admin
  for:
  - action
  - evidence-3
  - justification
- id: upgrade-slot
  bytecode: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  has: 360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  says: the proxy writes the EIP-1967 implementation slot (codecopied constant, SSTORE at 0x51f)
  for:
  - action
  - evidence-3
  - justification
- id: kind-2
  call: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  data: '0xf7ff7d40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the current code answers f7ff7d40() with 2; the upgrade requires the new code to match
  for:
  - action
- id: admin-empty
  code: '0xad6c739e5715c01fbbbcb0bbc87739d3c952d998'
  is: empty
  says: the admin is an EOA
  for:
  - notes
- id: admin-nonce
  nonce: '0xad6c739e5715c01fbbbcb0bbc87739d3c952d998'
  is: 0
  says: the admin has never sent a transaction, so is presumed live
  for:
  - action
- id: rescue-gate
  bytecode: '0x09c6dd9f7edd76685127f321b6bfd3e1401c6028'
  has: 7781779f6e98d44a58d50e9453afaf5485d8ab606001600160a01b03163214
  says: b8940d60 is gated on tx.origin == 0x7781779f
  for:
  - what
- id: rescue-call
  call: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  data: '0xb8940d600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7781779f6e98d44a58d50e9453afaf5485d8ab60'
  is: 0x
  says: 0x7781779f's sweep (whole balance to tx.origin) runs with no signature
  for:
  - what
- id: rescue-eoa
  nonce: '0x7781779f6e98d44a58d50e9453afaf5485d8ab60'
  is: 1
  says: the sweep key is a used EOA
  for:
  - what
- id: stake-1
  logs: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  topic: '0xebedb8b3c678666e7f36970bc8f57abf6d8fa2e828c0da91ea5b75bf68ed101a'
  from: 26146730
  to: 26146730
  has: 7e968c6b23825d643102a90e6107e9acb5657312
  says: 0x7e968c6b staked 1 ETH via stake()
  for:
  - what
  - whose
- id: stake-2
  logs: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  topic: '0xebedb8b3c678666e7f36970bc8f57abf6d8fa2e828c0da91ea5b75bf68ed101a'
  from: 26323970
  to: 26324003
  has: 5b20f291b55e3f16bc98449d6f34da8ef4a99740
  says: 0x5b20f291 staked 0.08 ETH via stake()
  for:
  - whose
- id: direct-tx
  tx: '0x6095cb8b1eb3b724c42c4d99229be6430f4f3d16422cbdcb5d3bea3bee462814'
  to: '0x01713ade1c9899a2a56ac188c7254b8eedea557c'
  ok: true
  says: the signer's direct payout transaction to the proxy succeeded
  for:
  - evidence-2
- id: "who-sends"
  tx: "0x19054b83970b7eb57c9a1e0fb1d56affb105dbd91c940a99442663dd0d8558d3"
  to: "0x01713ade1c9899a2a56ac188c7254b8eedea557c"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01713ade-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified proxy holding 1.44 ETH of depositors'' stakes (row added from its implementation 0x09c6dd9f):
    signed withdrawals and the signer''s own no-signature payout (tx.origin) both need the constant signer 0x51d4e701''s
    account to stay free of code; only the proxy admin 0xad6c739e can replace it, by an upgrade; 0x7781779f can
    sweep the balance with no signature, so nothing locks (liveness). Moved to signer-upgrade-only, INFORMATIONAL
    PQ-17 (candidate). The first refuter''s objections were applied; a second round agreed.'
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer constant 0x51d4e701; signed withdraw 0x99d1d805 or tx.origin-gated 0x5f2f537b; other key 0xb8940d60 sweeps to itself; admin 0xad6c739e nonce 0 can upgrade via 0xc79b1b1a; HIGH."
  claims: "f597c6fbba534adb613cb05b4dcb57224c380672b0a05590d83552285e62887f"
related: []
---

## What happens

This proxy holds 1.44 ETH of stakes and pays out on a signature of a signer fixed in the code, or by that signer's own call. If its account takes real code, both stop, and stakers can't make it vouch. Another key can sweep the balance, but only to itself; an upgrade by the admin restores payouts.

## Evidence

- The [implementation](https://etherscan.io/address/0x09c6dd9f7edd76685127f321b6bfd3e1401c6028#code) holds signer 0x51d4e701 as a constant beside its ECDSA check.
- The signer paid out directly with no signature in [tx 0x6095cb8b](https://etherscan.io/tx/0x6095cb8b1eb3b724c42c4d99229be6430f4f3d16422cbdcb5d3bea3bee462814) at block 26,325,438.
- The [proxy](https://etherscan.io/address/0x01713ade1c9899a2a56ac188c7254b8eedea557c#code) lets admin 0xad6c739e, an account without code, rewrite its implementation slot.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompile. Proxy 0x01713ade keeps its implementation (0x09c6dd9f) and admin (0xad6c739e, no code, nonce 0) in the EIP-1967 slots. Users stake ETH through stake(). Selector 0x99d1d805 recovers an ECDSA signature with all gas, requires it to equal PUSH20 0x51d4e701 ('s2') and pays msg.sender. Selector 0x5f2f537b pays any amount to any address with no recovery when tx.origin is that signer; a call from another address reverts 'S'. Both need the signer's key, so both stop once its account has real code. Selector 0xb8940d60 sends the whole balance to tx.origin when tx.origin is 0x7781779f (an account without code, nonce 1), with no signature: a way out for that key, not for the stakers. Proxy selector 0xc79b1b1a passes when CALLER or ORIGIN is the admin, requires the new code to differ, to have code and to answer f7ff7d40() with 2 like the current code, then writes the implementation slot. Who loses: the stakers. The sweep, 0xb8940d60, pays tx.origin, its own key, so it returns nothing to a staker. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH: others' funds would lock for good, and an upgrade by the live admin prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a setter for the signer: it is a PUSH20 constant in the implementation's code, not a storage value.
- Ruled out: a fixed gas budget for the recovery: the staticcall forwards GAS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
