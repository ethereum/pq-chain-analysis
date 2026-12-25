---
id: contract-5978c615-fixed-signer
format: 2
title: Custody vault users cannot withdraw if its fixed signer key takes code
status: candidate
severity: CRITICAL
justification: 'Users send withdrawals with the signer''s signature; it cannot vouch there, and the signer is fixed.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  code: decompiled
  code_url: code/0x18cbb504c557338d7044846202cec2f57992feffdd06396451bfcf6693a6a51e.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 737808
  whose: users
  basis: held
activity:
  txs_90d: 354
impact: funds-locked
unfixed: third-party
action: Move the funds to a vault with a replaceable signer before the signer key 0x1620e292… moves its account
  to real code.
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  slot: '0xb'
  is: '0x0000000000000000000000001620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  says: the stored withdrawal signer is 0x1620e292…
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-compare
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 600b60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168373ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared for equality with the address in slot 0x0b
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 0390855afa
  says: the precompile is called with all remaining gas
  for:
  - what
- id: signer-eoa
  code: '0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  is: empty
  says: the signer has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x1620e29295b2a50ae6e008e4c1cb9a0294a77abb'
  is: 0
  says: the signer has never sent a transaction; it only signs
  for:
  - action
- id: owner-imm
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 7f00000000000000000000000096996f233c8449246c1f744d34f3e323bc5d87f3
  says: the owner checked by pause, unpause and the public-key setter is a constant in the code
  for:
  - justification
- id: userid
  bytecode: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  has: 55736572204944206d7573742062652067726561746572207468616e2030
  says: 'deposits carry a user ID ("User ID must be greater than 0"): the vault holds its users'' deposits'
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  is: '381578451809999999858'
  says: the vault holds about 381.58 ETH
  for:
  - what
- id: user-tx
  tx: '0xb1a00dcd88c2e562d8021de5a4f25df6bdc349cbfaa79bab71c1c5080b2459de'
  to: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  ok: true
  says: a real withdrawal sent to this address succeeds today
  for:
  - what
  - notes
- id: user-paid
  logs: '0x5978c6153a06b141cd0935569f600a83eb44aeaa'
  topic: '0x884edad9ce6fa2440d8a54cc123490eb96d2768479d49ff9c7366125a9424364'
  from: 26397469
  to: 26397469
  count: 1
  has: 0000000000000000000000009fc2f8335d828322933c602d444b97740b38fd2b0000000000000000000000000000000000000000000000000429d069189e0000
  says: in that block this address paid 0.3 ETH to 0x9fc2...fd2b, the withdrawal's sender
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5978c615, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified custodial vault (381.58 ETH): withdrawals need the ECDSA signature of one signer stored
    in slot 0x0b, which the runtime reads in two places and never writes, and there is no owner withdrawal: a fixed
    signer, not a rotatable one. Moved to fixed-signer, PQ-17, INFORMATIONAL: the funds lock if that key''s account
    takes real code. Candidate (bytecode). Refuter agreed with no objection (read the disassembly: no write to slot
    0x0b).'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "3261600621f89690b3958404d2d41c955e1e3b95c44c5a02e8babf0997ec8d5a"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 10 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "493c29eae7f3fb5b9ba037ed7550940a17638a3cec9d60fbc1950ad5b991261f"
related: []
---

## What happens

This vault releases ETH and tokens when one signature recovers to the signer address it stores; users send their own withdrawals. If that key's account takes real code, it recovers nothing in their transactions, and no function replaces it, so withdrawals stop. EIP-7702 still works.

## Evidence

- [Runtime code](https://etherscan.io/address/0x5978c6153a06b141cd0935569f600a83eb44aeaa#code) compares the recovered address with storage slot 0x0b, which holds 0x1620e292…

## Reviewer notes

### Mechanism

Unverified code. The withdrawal paths recover a signature with the precompile (STATICCALL forwarding all gas) and require the result to equal the address in slot 0x0b (bytecode at 0xc20: SLOAD 0x0b, mask, EQ). The only two PUSH1 0x0b in the runtime are reads; no function writes slot 0x0b. The owner is an immutable EOA 0x96996f23… (nonce 19) checked by pause, unpause and 0x8b93f545; 0x8b93f545 stores a 64-byte public key in slot 0x0a (only after 180 days with no withdrawal: slot 0x07 is the last withdrawal time), and nothing reads slot 0x0a back except as storage. The stored key hashes to the same signer 0x1620e292…, which has no code and nonce 0 (it only signs; relayers submit). No owner function moves funds. Amended text: a real withdrawal was sent by its own payee (user-tx, user-paid); the signer's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery: every precompile call forwards GAS.
- Ruled out: A caller path for the signer: the signer has nonce 0 and the checks compare a recovered address, not msg.sender.
- Ruled out: The sender-gas-limits finding on this address is a separate notice (findings/5978c615-sender-gas-limits.md).

### Questions

- Confirm on a fork that 0x8b93f545, called by 0x96996f233c8449246c1f744d34f3e323bc5d87f3 after the 180-day wait, leaves slot 0x0b unchanged (the bytecode shows no write to it); if it does change it, the root issue is rotate-signer-before-migrating with a 180-day delay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
