---
id: pre111k-d1432dd5-rotate-signer-before-migrating
format: 2
title: Quote signer must rotate the key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Valid quotes stop verifying once the signer's account takes real code; the admin can replace that
  key before then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  name: Pre111K
  code: verified
  code_url: https://etherscan.io/address/0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Have the admin replace the quote signer key with setQuoteSigner before that account takes real code.
evidence_level: executed
checks:
- id: recover
  source: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  file: src/Pre111K.sol
  line: 50
  has: if (ECDSA.recoverCalldata(digest, signature) != quoteSigner) revert InvalidAuthorization();
  says: the quote signature is recovered with ECDSA and must equal the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  file: src/Pre111K.sol
  line: 16
  has: address public quoteSigner;
  says: the trusted signer is a stored state variable
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  file: src/Pre111K.sol
  lines:
  - 56
  - 61
  has: function setQuoteSigner(address signer) external {
  says: setQuoteSigner replaces the stored key, and only the admin may call it
  for:
  - action
  - justification
- id: cap
  source: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  file: src/Pre111K.sol
  line: 8
  has: uint256 public constant MAX_RELICS = 17;
  says: the sale caps at 17 relics
  for:
  - what
- id: signer-now
  call: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  fn: quoteSigner()(address)
  is: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  says: the stored signer at the block, the address every window recovery returned
  for:
  - notes
- id: sold-state
  call: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  fn: totalReserved()(uint256)
  is: 10
  says: 10 relics were reserved at the block, so the sale is open
  for:
  - what
- id: admin-now
  call: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  fn: admin()(address)
  is: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  says: the admin that may replace the key
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  is: contract
  says: the admin is a live contract wallet, not a dead key
  for:
  - what
- id: safe-version
  call: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  fn: VERSION()(string)
  is: 1.5.0
  says: the admin wallet is a Safe 1.5.0 proxy
  for:
  - action
  - what
- id: safe-owners
  storage: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  slot: '0x3'
  is: 3
  says: the admin wallet counts 3 owners
  for:
  - action
  - what
- id: safe-threshold
  storage: '0x72d0c5623a05033f9ee4495d408bc6c05df8367d'
  slot: '0x4'
  is: 2
  says: the admin wallet's threshold is 2 of its 3 owners
  for:
  - action
  - justification
  - what
- id: signer-code
  code: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: tx-anchor
  tx: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  to: '0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9'
  ok: true
  says: a real reservation reached this contract and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  run: today
  ok: true
  says: the same reservation passes today
  for:
  - evidence-2
- id: replay-signer-code
  replay: '0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer, the same reservation reverts on the stored-key comparison
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1432dd5-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: breaks-by-itself: the anchor reservation also fails replayed under plain EIP-8151, on its own tight
    sender gas limit (dossier kinds include tight) - PQ-18 material for a separate row, not a fault this card claims
    away'
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pre111K (verified source), the rotate-signer row of the same address whose sender-gas-limits
    row batch 1 already carried (findings/pre111k-d1432dd5-rotate-signer-before-migrating.md covers the gas-limit
    issue; this card covers the signer-key issue, a separate row the study placed at ord 5492): the paid-reservation
    path recovers each quote and compares it to one stored, admin-replaceable quoteSigner key, so if that signer''s
    account takes real code every reservation reverts (the replay of tx 0xb9f83c10 reverts under eip8151_signer_code)
    until the admin installs another key; an EIP-7702 delegation keeps recovering. Liveness read at the block: totalReserved
    10 of 17 with no way down, so the signed path is live. PQ-17, INFORMATIONAL (the row was LOW): the migration-notice
    shape. The key holder is unknowable on chain (the signer EOA has never sent a transaction); the action addresses
    the admin - a live 2-of-3 Safe 1.5.0 proxy that can replace the key with setQuoteSigner. The same transaction
    also failing at its sender''s own gas limit under the change is the separate sender-gas-limits row''s point
    (PQ-18 material the refuter notes for its own row), not claimed here. Refuter agreed with no objections (14
    checks re-run); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settle: Pre111K.sol lines 8, 16, 42-61 match recover/stored/rotate; node reads (signer, admin, Safe 2-of-3, both replays, tx anchor) returned as claimed; PQ-17 fits; the other card is the separate PQ-18 gas row."
  claims: "77e8279037fb6dab181de83d8a8368e0b985697cce8e377d32384a19094b38ea"
related: []
---

## What happens

Buyers reserve relics by paying ETH against a quote from one stored signer key. The signer account holds no code today; if it takes real code, every reservation reverts; an EIP-7702 delegation keeps working. 10 of 17 were reserved; the admin, a 2-of-3 Safe, can still replace the key.

## Evidence

- The [verified source](https://etherscan.io/address/0xd1432dd5ec5dba6861bd4c6a56212f54abcbc0b9#code) recovers each quote signature and reverts unless it matches the stored signer key.
- A buyer's [reservation](https://etherscan.io/tx/0xb9f83c1095562e54bd857c32818009f2184e59d6c7c57759f8e5c6875ec52763) went through with this signer's quote.

## Reviewer notes

### Mechanism

reserveRelic (line 42) is the only function that reserves: it checks the 17-relic cap, the caller's per-wallet nonce and a deadline at most 10 minutes ahead, hashes the typed reservation (caller, nonce, deadline and the ETH sent) and recovers the quote signature with ECDSA.recoverCalldata, the ecrecover precompile with all gas. It reverts unless the recovered address equals the stored quoteSigner (line 50); otherwise it bumps the caller's nonce and totalReserved. quoteSigner is a state variable (line 16), written by the constructor and by setQuoteSigner (lines 56-61), which only the immutable admin may call; admin and treasury are immutable and both are a Safe proxy wallet. Under EIP-8151 the precompile returns nothing for an account with real code, so the comparison fails and every reservation reverts until the admin installs another key; an EIP-7702 delegation still recovers. State at block 26,438,999: totalReserved is 10 of 17; quoteSigner is 0x43c829cbb3648cc5eb8ebaa15fb7cfab21ecc2ea (no code, no transactions sent), the address all 10 recoveries in the study's two-week window returned; the admin wallet is a Safe 1.5.0 proxy, owner count 3, threshold 2 (slots 3 and 4). The study's replay of a real 2.23 ETH reservation (sender limit 60,506 gas): today it succeeds with 59,686 gas; with real code at the signer it reverts on this comparison; under the change at the sender's own limit it runs out of gas, which is the separate sender-gas-limits row.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed-gas path: the signature check is the library's ecrecover call with all gas forwarded, and the scan found no gas constant.
- Ruled out: Not the rechecked-signature issue: the quote is checked and consumed in the same call that takes the payment, so no party relies on it across steps.
- Ruled out: No ERC-1271 path: the recovery compares directly against the stored key, and the verified source makes no signature-verdict call to the signer's account.
- Ruled out: The path is live, not closed: totalReserved is 10 of 17 with no way down, and the stored key is set and matches every recovery in the study's two-week window.
- Ruled out: The same real transaction also fails under the change at its sender's own gas limit (the change run hit the 60,506 limit with OutOfGasError); that is the separate sender-gas-limits row for this address.
- Ruled out: Only this address runs this code (the scan's family lists one address), so no copy needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
