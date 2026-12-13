---
id: contract-6628ca85-rotate-signer-before-migrating
format: 2
title: Payments stop if the stored order key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the order key's account moves to real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6628ca85d822fb41ac745cb86bccb5dcbd90be05'
  code: bytecode
  code_url: https://etherscan.io/address/0x6628ca85d822fb41ac745cb86bccb5dcbd90be05#code
  proxy_of: '0x00940be0718a3a213eed446d928810bb270dbe14'
  copies: 2
  family: 84eb89c68abfaa53ab2001fed3cda50f
  upgradeable: 'yes'
  admin: '0xe27d44573275852a6080f4f0386607c19d99cd0e'
value:
  usd: 2773
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the order key with setAuthAddr, and any withdrawal signer with setSigner, before that key's account
  moves to real code.
evidence_level: bytecode
checks:
- id: rec-auth
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 610e7b81836111b7565b6066546001600160a01b03908116911614
  says: the payment path calls the recovery routine and compares its result with storage slot 0x66
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery routine calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: pay-hash
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 5f610e6f8a8a8a8a8a8a338b8b60405160200161085699989796959493929190611ab056
  says: the signed payment hash includes the caller's address
  for:
  - what
- id: pay-token
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 5b606754611033906001600160a01b03888116913391168861133456
  says: for a token payment, the caller's tokens are pulled with transferFrom to the address in slot 0x67
  for:
  - what
- id: pay-eth
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 6067546040515f916001600160a01b03169087908381818185875af1
  says: for an ETH payment, the value is sent on to the address in slot 0x67
  for:
  - what
- id: auth
  storage: '0x6628ca85d822fb41ac745cb86bccb5dcbd90be05'
  slot: '0x66'
  is: '0x00000000000000000000000090780ba6ec3726d494c4569ca453d809019a89b6'
  says: the stored order key is 0x90780ba6ec3726d494c4569ca453d809019a89b6
  for:
  - evidence-1
  - evidence-3
  - what
- id: auth-then
  storage: '0x6628ca85d822fb41ac745cb86bccb5dcbd90be05'
  slot: '0x66'
  at: 23680906
  is: '0x00000000000000000000000090780ba6ec3726d494c4569ca453d809019a89b6'
  says: the same order key was stored when the cited payment was made
  for:
  - evidence-3
- id: pay-tx
  tx: '0x6c7a92ec53a9db359c6e5c79b4d7a67eecf8a342cafa47686bf09cf29e328adb'
  to: '0x6628ca85d822fb41ac745cb86bccb5dcbd90be05'
  ok: true
  says: a payment call to this contract succeeded
  for:
  - evidence-3
- id: set-auth-sel
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 63722f1016146102ea57
  says: the dispatcher routes setAuthAddr(address) (0x722f1016)
  for:
  - evidence-2
- id: set-auth
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 5b61057661110c565b606680546001600160a01b0319166001600160a01b0392909216919091179055
  says: setAuthAddr runs the owner check, then writes the new address into slot 0x66
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 5b6033546001600160a01b03163314
  says: the owner check compares slot 0x33 with the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 5b61045f61110c565b6001600160a01b03919091165f908152606d60205260409020805460ff1916911515919091179055
  says: setSigner runs the owner check, then sets or clears an address in the signer mapping at slot 0x6d
  for:
  - action
- id: owner
  call: '0x6628ca85d822fb41ac745cb86bccb5dcbd90be05'
  fn: owner()(address)
  is: '0xd3c54f8392c0fa296b1e106666649c166d69d5b9'
  says: the owner that can replace the keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd3c54f8392c0fa296b1e106666649c166d69d5b9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xd3c54f8392c0fa296b1e106666649c166d69d5b9'
  is: 7
  says: the owner has sent transactions
  for:
  - notes
- id: wd-sig
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 6108c281866111b7565b6001600160a01b0381165f908152606d602052604090205490925060ff16
  says: the withdrawal path requires the recovered address to be in the signer mapping at slot 0x6d
  for:
  - notes
- id: wd-threshold
  bytecode: '0x00940be0718a3a213eed446d928810bb270dbe14'
  has: 5f61081a82600a61196d565b606b54610827919061197b565b88101590505f811561092057
  says: the withdrawal path skips the signature when the amount is below slot 0x6b times ten to the decimals
  for:
  - notes
- id: threshold
  storage: '0x6628ca85d822fb41ac745cb86bccb5dcbd90be05'
  slot: '0x6b'
  is: '0x0000000000000000000000000000000000000000000000000000000005f5e100'
  says: the withdrawal signature threshold is 100,000,000 whole tokens
  for:
  - notes
- id: owner-signer
  storage: '0x6628ca85d822fb41ac745cb86bccb5dcbd90be05'
  slot: '0x7e475d1f4efdb8861e2c013c6e1f111b90fd730e30d2f15da101032fb77cc458'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner is in the withdrawal signer mapping
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6628ca85, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified payment contract: payments are accepted only when the ECDSA signature recovers
    to the stored order key (slot 0x66), no ERC-1271 path; the owner, a live account without code, can set a new
    key with setAuthAddr: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Bytecode evidence,
    a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payment path compares the ecrecover result with slot 0x66 (rec-auth, auth) and setAuthAddr writes it behind the owner check; tx 0x6c7a\u2026adb calls payment selector 0xaee2b121 and succeeded"
  claims: "13dc041eca11eb53c571aafe82437047bd18442e2096dd1e4aa5f255ae39300e"
related: []
---

## What happens

This contract takes payments in ETH or tokens from users and forwards them to a collection address; each payment needs an ECDSA signature from one stored order key. If that key's account moves to real code, payments fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x00940be0718a3a213eed446d928810bb270dbe14#code) recovers each payment's signer with ECDSA and requires it to equal the stored order key.
- The [owner](https://etherscan.io/address/0xd3c54f8392c0fa296b1e106666649c166d69d5b9), an account without code, can replace the order key with setAuthAddr.
- A [payment](https://etherscan.io/tx/0x6c7a92ec53a9db359c6e5c79b4d7a67eecf8a342cafa47686bf09cf29e328adb) accepted with the order key that is still stored.

## Reviewer notes

### Mechanism

The contract is unverified; the path is read from the implementation's bytecode. The payment function (selector 0xaee2b121, payable) checks the nonce, the deadline and the chain id, hashes the order fields with the caller, applies the eth_sign prefix and recovers the signer through the precompile with all remaining gas. The recovered address must equal storage slot 0x66 (authAddr(), the order key); then it sends the ETH, or pulls the caller's tokens with transferFrom, to slot 0x67 (collectAddr()). setAuthAddr (0x722f1016) writes slot 0x66 behind the Ownable check of slot 0x33 against the caller. A second path, the manager-only withdrawal (0x74a92dae), asks for a signature from the signer mapping at slot 0x6d only when the amount is at least slot 0x6b times ten to the token's decimals; slot 0x6b is 100,000,000 at the block, so a withdrawal of fewer than 100,000,000 whole tokens needs no signature. setSigner (0x31cb6105, owner-only) edits that mapping; the owner is one of its signers and a manager.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the order key: the payment path compares the recovered address with slot 0x66 directly and has no other check.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an unused or uninitialized address: the owner and the order key are set at the block, and a payment through this proxy succeeded.
- Ruled out: a dead owner: the owner is an account without code that has sent 7 transactions, and it also owns the proxy admin.
- Ruled out: the full set of withdrawal signers cannot be listed: setSigner emits no event; the owner is in it at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
