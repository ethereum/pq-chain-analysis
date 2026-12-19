---
id: contract-5ea5c23b-wallets-fixed-signers
format: 2
title: BitGo-style wallet stops paying out if all three signers move to real code
status: candidate
severity: INFORMATIONAL
justification: A migrated signer still approves by calling directly; payouts stop only once all three signers have
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  code: bytecode
  code_url: https://etherscan.io/address/0x5ea5c23b4c332333b6a7ca39858d2299d6701eef#code
  copies: 2
  family: 2cc5041f619eb6247d9d1e811ea7972c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have a signer move any funds this wallet receives to one with changeable signers before all three signer
  accounts take real code.
evidence_level: bytecode
checks:
- id: sel-send
  selector: '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  fn: sendMultiSig(address,uint256,bytes,uint256,uint256,bytes)
  says: the wallet has sendMultiSig
  for:
  - evidence-1
  - justification
  - what
- id: sel-token
  selector: '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  fn: sendMultiSigToken(address,uint256,address,uint256,uint256,bytes)
  says: the wallet has sendMultiSigToken
  for:
  - evidence-1
  - what
- id: sel-issigner
  selector: '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  fn: isSigner(address)
  says: the wallet checks addresses against its signer list
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: nsigners
  storage: '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array has three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x6e903a26b7e6c97d9531f84ccca61d8daa726061'
  says: the first signer
  for:
  - action
  - what
- id: c0
  code: '0x6e903a26b7e6c97d9531f84ccca61d8daa726061'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-1
  - what
- id: c1
  code: '0xe4f7e820959190b3366a533ece59a7e37c3363a7'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-1
  - what
- id: c2
  code: '0xbbf30e9be99a255ad68715d3257baf0f0fd7d397'
  is: empty
  says: signer 3 has no code
  for:
  - action
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ea5c23b4c332333b6a7ca39858d2299d6701eef'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-5ea5c23b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo WalletSimple-style wallet (unverified): a payout needs one signer to call and a second
    signer''s ECDSA signature, so payouts stop only once all three stored signers move their accounts to real code;
    no function replaces a signer, no ERC-1271 path, recovery gets all gas. Re-rated from HIGH to INFORMATIONAL
    (PQ-17). Holds 0 ETH, safe mode off, signers plain accounts that have sent transactions. The refuter agreed.
    Stays a candidate with its question (the payout path read from selectors, to confirm against a decompile).'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WalletSimple selectors, no 1271, 3-entry signer array and codeless signers per brief checks back a PQ-17 notice for a fixed signer set; no other card for this address"
  claims: "13b6c4cf01ac39a1ee31b2af822849b7e86324ca22e89310b5bff65402503452"
related: []
---

## What happens

This wallet pays out when one of its three signers calls it and a second signer's ECDSA signature approves; it holds no ETH today. A signer whose account takes real code can still call directly; payouts stop only once all three take real code. An EIP-7702 delegation keeps working.

## Evidence

- The [wallet's code](https://etherscan.io/address/0x5ea5c23b4c332333b6a7ca39858d2299d6701eef#code) has sendMultiSig and sendMultiSigToken and no ERC-1271 call; its three signers are plain accounts.

## Reviewer notes

### Mechanism

Unverified code; its dispatcher holds the BitGo WalletSimple selectors: sendMultiSig, sendMultiSigToken, isSigner, signers, flushForwarderTokens, getNextSequenceId, createForwarder, safeMode, activateSafeMode, and nothing else, so no function replaces the signers. Storage slot 0 is the signers array, length 3. In WalletSimple a payout needs msg.sender to be a signer and a second, different signer recovered by ecrecover; the recovery call forwards all remaining gas (GAS before CALL), so no fixed gas amount. Under EIP-8151 a signer with real code is no longer recovered but can still be the caller, so a pair remains until all three take real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: every CALL in the code is preceded by GAS, so the recovery gets all remaining gas.
- Ruled out: a signer already with code: all three signers have no code at the block and have sent transactions (nonces 130, 6, 17).
- Ruled out: the other address running this code: this card covers this address only.

### Questions

- The code is unverified; that the payout path matches BitGo's WalletSimple source (caller must be a signer, second signer recovered and different) is read from its selectors, not its source. A reviewer should confirm against a decompilation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
