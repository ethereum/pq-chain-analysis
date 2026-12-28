---
id: contract-f3f27d32-fixed-signer
format: 2
title: 'USDT locks in a payment contract if its fixed signer takes real code'
status: candidate
severity: CRITICAL
justification: 'If the signer takes real code, nothing takes the money out; its payees can''t make it vouch and no function replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3f27d327d67d4a262d127e4ee596082acaac66b'
  code: decompiled
  code_url: code/0x21581883169455ea7f70edbc369b3a3ae5d34aff0e06d24b55eb5ebd7a63b77f.sol
  copies: 4
  family: 29559a4881979141e9c0bbfdadd523c3
  upgradeable: 'no'
value:
  usd: 298
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Withdraw the money before the signer''s account takes real code, and use a contract whose signer can be replaced.'
evidence_level: bytecode
checks:
- id: signer
  call: '0xf3f27d327d67d4a262d127e4ee596082acaac66b'
  fn: signer()(address)
  is: '0x8b85a3af99fe99757bfcf568cbbe1f444767426c'
  says: the trusted signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot0
  storage: '0xf3f27d327d67d4a262d127e4ee596082acaac66b'
  slot: '0x0'
  is: '0x0000000000000000000000008b85a3af99fe99757bfcf568cbbe1f444767426c'
  says: the signer sits in slot 0
  for:
  - evidence-1
  - what
- id: ecr
  says: the signature check function is in the runtime
  bytecode: '0xf3f27d327d67d4a262d127e4ee596082acaac66b'
  has: 63258ae582
  for:
  - what
- id: sigcode
  code: '0x8b85a3af99fe99757bfcf568cbbe1f444767426c'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-1
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3f27d327d67d4a262d127e4ee596082acaac66b'
  is: '297889272'
  says: the contract holds 297.889272 USDT
  for:
  - action
  - what
- id: "who-sends"
  tx: "0xa8fc5dbe6bceedfa6dfe88f4a43821be27a106ff2b58de1eea48d2c5e9c60f76"
  to: "0xf3f27d327d67d4a262d127e4ee596082acaac66b"
  ok: true
  says: "a caller, not the signer, sent a signed withdraw and was paid"
  for:
  - what
  - justification
  - notes
- id: "usdt-held"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf3f27d327d67d4a262d127e4ee596082acaac66b"]
  is: "297889272"
  says: "the contract holds 297.889272 USDT"
  for:
  - whose
  - notes
  - what
- id: "no-admin"
  call: "0xf3f27d327d67d4a262d127e4ee596082acaac66b"
  fn: "contractAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the contract names no admin"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f3f27d32, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract (297.9 USDT): the only call sending out held USDT runs after the recovered
    signature matches the signer in slot 0, and slot 0 is never rewritten (the one storage write is per-caller nonces
    at slot 1, read by the refuter in the disassembly). Re-rated HIGH to INFORMATIONAL, PQ-17. Candidate: whose
    USDT it is stays a question. Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: 0x8dff17c5 is the only payout: it checks the signer''s signature over a request bound to the caller
    and transfers the token to CALLER (bytecode 0xb01-0xb31), then bumps the caller''s nonce (slot 1, the only
    SSTORE). Every one of the 10 calls since deployment came from the deployer 0x0c99...ce52, and the 297.9 USDT
    arrived by a plain transfer from an exchange wallet, credited to nobody; the deployer tried to withdraw it
    itself. The operator sends its own payout and calls the migrated signer''s wallet first, so it vouches. The USDT
    cannot leave by this path even today: eth_call of the deployer''s USDT calls passes the signature and reverts
    with empty data at the transfer''s return (USDT returns nothing), so migration locks nothing more.'
related: []
---

## What happens

This payment contract holds 297.9 USDT and pays its callers only on an ECDSA signature from one stored signer. No function replaces that signer, and no owner can take the money out. If the signer's account takes real code, the USDT stays locked and the callers can't make it vouch.

## Evidence

- [Bytecode](https://etherscan.io/address/0xf3f27d327d67d4a262d127e4ee596082acaac66b#code): signer() returns slot 0, an account with no code at the block.

## Reviewer notes

### Mechanism

Unverified. Decompiled 0x258ae582 recovers with ecrecover and compares with slot 0 (signer(), 0x238ac933). Slot 0 = 0x8b85a3af99fe99757bfcf568cbbe1f444767426c (no code, nonce 0). A byte scan of the runtime finds one SSTORE (likely the nonces map, 0x7ecebe00), no DELEGATECALL, no SELFDESTRUCT; a token transfer(a9059cbb) to CALLER follows the signed path. contractAdmin() = 0. Who loses: the callers withdraw pays. The contract has no owner function: contractAdmin() is zero, and the only calls that move tokens are pay, which forwards the payer's own tokens, and the signed withdraw. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: others' funds would lock for good, and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an admin rescue: contractAdmin() is zero (call at the block).

### Questions

- Can any function rewrite slot 0? A byte scan of the runtime found one SSTORE (likely the nonces map); a disassembly read should confirm it is not slot 0.
- Which function moves the held USDT out (0x7ade1d5e or 0x8dff17c5) and does it gate on signer()? The decompiler cannot read either; a disassembly read or a replay is needed.
- Whose USDT is it (users' balances or the operator's float)? Needs the logs of transfers into this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
