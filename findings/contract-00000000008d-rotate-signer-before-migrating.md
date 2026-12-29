---
id: contract-00000000008d-rotate-signer-before-migrating
format: 2
title: "A vault can't pay out once two of its three signers' accounts have real code"
status: confirmed
severity: CRITICAL
justification: "Payouts and new signers both need two of three signers; nobody else can pay, replace them or upgrade."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000008dc0dd5448646392332af924e2aa14'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000008dc0dd5448646392332af924e2aa14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys before a second signer's account takes real code."
evidence_level: bytecode
checks:
- id: quorum
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the stored quorum of signatures is 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 61646472657373206973206e6f7420617574686f72697a656420746f20626520
  says: signatures are checked against a stored set of authorized addresses
  for:
  - what
- id: ecdsa
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: signatures are recovered with ECDSA
  for:
  - what
- id: rotate
  says: a quorum-signed function sets an address's authorization
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 63ecb12e90
  for:
  - action
  - justification
  - what
- id: code
  code: '0x00000000008dc0dd5448646392332af924e2aa14'
  is: contract
  says: the address holds code
  for:
  - notes
- id: create
  tx: '0xb75a98ddd8840d9e17cd0d51f7252696fb2df82c78e657bcb08849fa1cc4fc52'
  ok: true
  says: the creation transaction, whose constructor input names three signers and a quorum of 2
  for:
  - evidence-1
- id: auth-s1
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0x8eb5ec27e028334dbe987686eb46d04031d07f028cb01145a68010b9b5ff2d02'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer 0x0000000000… is still authorized at the block
  for:
  - evidence-1
  - justification
  - what
- id: code-s1
  code: '0x0000000000d4075cbdbeed08a867ca1bc343c88c'
  is: empty
  says: signer 0x0000000000… has no code
  for:
  - what
- id: auth-s2
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0xc780a856026eb104399822bdab9bca31dbdf053b2910bb5394f6cf4994619fea'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer 0x0000000000… is still authorized at the block
  for:
  - evidence-1
  - justification
  - what
- id: code-s2
  code: '0x00000000008c7861c5e3735fc58993365f81cbcb'
  is: empty
  says: signer 0x0000000000… has no code
  for:
  - what
- id: auth-s3
  storage: '0x00000000008dc0dd5448646392332af924e2aa14'
  slot: '0x9bb984cc4dc4d52613ddc1e1d451f51349f12dbeea7c5ddcfab78ec48fd5a31b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer 0x0000000000… is still authorized at the block
  for:
  - evidence-1
  - justification
  - what
- id: code-s3
  code: '0x00000000000388c2b568972ac8aa9fea5430952e'
  is: empty
  says: signer 0x0000000000… has no code
  for:
  - what
- id: no1271
  bytecode: '0x00000000008dc0dd5448646392332af924e2aa14'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: pay-unsigned
  call: "0x00000000008dc0dd5448646392332af924e2aa14"
  data: "0x01b34cb800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000063000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: not enough signatures for quorum
  says: "a payout of ETH is refused without signatures"
  for: [what, evidence-2, justification, notes]
- id: pay-anyone
  call: "0x00000000008dc0dd5448646392332af924e2aa14"
  data: "0x01b34cb800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000063000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x00000000008dc0dd5448646392332af924e2aa14":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the stored quorum set to zero, the same payout (of 0 ETH) goes through for a stranger: signatures are its only gate"
  for: [what, evidence-2, justification, notes]
- id: signer-unsigned
  call: "0x00000000008dc0dd5448646392332af924e2aa14"
  data: "0xecb12e9000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000063000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: not enough signatures for quorum
  says: "a new signer is refused without signatures"
  for: [what, evidence-3, justification, action, notes]
- id: signer-anyone
  call: "0x00000000008dc0dd5448646392332af924e2aa14"
  data: "0xecb12e9000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000063000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x00000000008dc0dd5448646392332af924e2aa14":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "with the quorum set to zero the same new signer is accepted: the same signatures are its only gate"
  for: [what, evidence-3, justification, action, notes]
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x00000000008dc0dd5448646392332af924e2aa14"]
  is: 0
  says: "the vault holds no ETH"
  for: [notes]
- id: no-upgrade
  selector: "0x00000000008dc0dd5448646392332af924e2aa14"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for: [what, evidence-3, justification, notes, upgradeable]
- id: no-impl
  storage: "0x00000000008dc0dd5448646392332af924e2aa14"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty
  for: [what, evidence-3, justification, notes, upgradeable]
- id: no-proxy-admin
  storage: "0x00000000008dc0dd5448646392332af924e2aa14"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for: [what, evidence-3, justification, notes, upgradeable]
- id: no-beacon
  storage: "0x00000000008dc0dd5448646392332af924e2aa14"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for: [what, evidence-3, justification, notes, upgradeable]
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/3ffbf6d19d27b772e6322f8c17c2b431ddeb24c3/self-replacing-signers/README.md
  says: every function that sends money out or writes storage, and whether it needs signatures
  for: [what, justification, notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "skylenet:T-01a2c0e8-cc0e-7663-9f38-8bbf63076e0a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Quorum slot 2 is 2, three authorized signers have no code, no upgrade or admin exists; pay and signer calls refuse without signatures and pass from a stranger only with quorum zeroed; no ETH held."
  claims: "61c8901a8726f8527b41169c90950a58a64c93ab0e3b14cc7e64817b84396724"
related: []
---

## What happens

This vault pays out only on ECDSA signatures of two of its three signers; anyone can send the payout. If two signers' accounts take real code, payouts stop. Only the same signatures can replace a signer, and nothing upgrades the code, so what it holds then is locked. It holds no ETH now.

## Evidence

- [Its creation](https://etherscan.io/tx/0xb75a98ddd8840d9e17cd0d51f7252696fb2df82c78e657bcb08849fa1cc4fc52) names three signers and a quorum of two; all three still sign for it and have no code.
- [Its code](https://etherscan.io/address/0x00000000008dc0dd5448646392332af924e2aa14#code) refuses a payout without signatures, and checks nothing about who sends it.
- [A new signer](https://etherscan.io/address/0x00000000008dc0dd5448646392332af924e2aa14#code) needs the same signatures, and the code has no upgrade.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and run. Four functions send money or tokens out (0x01b34cb8, 0xbe57e465, 0x862eac1b, 0x38f542fe). Each takes a list of signatures and an unused number, wants at least the stored quorum (slot 2, two at the block), recovers each with ECDSA and all gas, and requires an authorized address (a mapping in slot 1). 0xecb12e90 sets an address's authorization and 0x7008cb6a the quorum, on the same check. An abstract run of every branch (check `search`) finds no other way out and no other writer.

Under EIP-8151 a signer with real code recovers to nothing, so two such signers leave one, below two. Whoever waits for a payout can't make a signer's code vouch, and no gate limits the payout to the signers: unfixed third-party (patterns.md PQ-17; the census on #6053).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"; the census on #6053): CRITICAL. What it holds doesn't change that.
- Ruled out: an ERC-1271 path (the code has no isValidSignature selector).
- Ruled out: a fixed gas amount: the recovery is the ECDSA library's call with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: only a call signed by two of the three signers changes the set; whose money the vault is for isn't established. Moved from `fixed/` to `triage/`.
- 2026-12-29: INFORMATIONAL to CRITICAL, liveness to funds-locked (the census on #6053, 2026-12-29 02:17): anyone may send its payout, only its own signers replace a signer, and nobody can upgrade it. The questions are answered and the old confirmations removed (#6034).
