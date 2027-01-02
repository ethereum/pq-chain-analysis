---
id: contract-f3f27d32-fixed-signer
format: 2
title: 'USDT locks in a payment contract if its fixed signer takes real code'
status: confirmed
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
  family: '29559a4881979141e9c0bbfdadd523c3'
  upgradeable: 'no'
value:
  usd: 298
  whose: operator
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
- id: usdt-in
  tx: "0x9f32248c437bd3e313c1d5a603b0553c49a237d0bd8bee981f8401bfc2acad4d"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "the USDT came in one plain transfer"
  for: [whose, notes]
- id: refused
  call: "0xf3f27d327d67d4a262d127e4ee596082acaac66b"
  data: "0x8dff17c5000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f4b00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000083533343132613134000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001133643339353134343134666630646466300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b3d504d1d1631c532bcc5543046ba41fafaf60e2235b1402e99aceddf6ade9530d4cf35e36af9a8ee23bb9ab73172442e14f9b6765cb0f5d3758fca287c1fae41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x0c993cf9706507bb600282b6ee84a68900a5ce52"
  reverts_with: "Invalid signature"
  says: "with the right nonce and a fresh time, a withdrawal of 1 USDT is still refused when the signature isn't the signer's"
  for: [what, justification, notes]
- id: nonce-write
  bytecode: "0xf3f27d327d67d4a262d127e4ee596082acaac66b"
  has: "5b6001805f3373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f828254610c5d9190611813565b925050819055"
  says: "the one storage write: the caller's own nonce, raised after a withdrawal"
  for: [justification, notes]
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
- who: "skylenet:T-01a2c0e8-cc0e-7663-9f38-8bbf63076e0a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer slot 0 has no code and no setter or admin; a bad signature is refused, a caller was paid by a signed withdraw, and the vault holds 297.9 USDT."
  claims: "24a2d9f379862ab2bf6c1c3a56476128a7932d69354999237c0c3019aacf51b8"
related: []
---

## What happens

This payment contract holds 297.9 USDT and pays its callers only on an ECDSA signature from one stored signer. No function replaces that signer, and no owner can take the money out. If the signer's account takes real code, the USDT stays locked and the callers can't make it vouch.

## Evidence

- [Bytecode](https://etherscan.io/address/0xf3f27d327d67d4a262d127e4ee596082acaac66b#code): signer() returns slot 0, an account with no code at the block.

## Reviewer notes

### Mechanism

Unverified, read from the disassembled runtime. withdraw (0x8dff17c5) takes a token, an amount, a nonce, a time and a signature. It requires nonces[caller] to equal the nonce, the time to be at most 600 seconds old, and the signature over the caller and those values to recover, through ecrecover with all remaining gas, to signer() in slot 0 (0x8b85a3af, no code, nonce 0). It then transfers the token to the caller and raises nonces[caller], the only SSTORE in the code, so nothing can rewrite slot 0. contractAdmin() is zero and there is no owner function. Payees can't make the signer vouch and no function replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: no update path.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an admin rescue: contractAdmin() is zero (call at the block).
- No other way out: the runtime has four CALLs. Three are in pay (0x7ade1d5e), which takes the payer's tokens and sends all of them on; the fourth is withdraw's transfer. There is no DELEGATECALL and no SELFDESTRUCT.
- Whose money: the 297.9 USDT came in one plain transfer (`usdt-in`), and the contract records no balance for anyone, so by its books nobody is owed it: `whose` is operator.
- Rated by who it is built to pay, as ethertipgateway-ac1b45f9: a payee with a signed payout loses it, and the money locks for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the runtime was disassembled: the one write is the caller's nonce, and only the signed withdraw moves the held USDT. `whose` corrected from users to operator (#6034).
- 2026-12-29: a line on who called it is dropped: no check showed it (#6034).
