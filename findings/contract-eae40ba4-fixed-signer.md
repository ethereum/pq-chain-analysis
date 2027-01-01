---
id: contract-eae40ba4-fixed-signer
format: 2
title: Finished pool's fixed co-signer must stay free of real code for admin calls
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeae40ba442bb260d20803b0290263c6e2741f0cd'
  code: decompiled
  code_url: code/0x4b87b0007eb487a0f22feaf6a16792cab96e26eb87edc14676c1ebc7772e5895.sol
  copies: 12
  family: '155e16666559ddfd91ed6825042ed978'
value:
  usd: 2082
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before moving 0xaa0afc85 to real code, co-sign any admin call the pool still needs; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0xeae40ba442bb260d20803b0290263c6e2741f0cd'
  has: 73dce52f4426a8610282123df6cb89e05b7f7852b6
  says: the pool's runtime holds the fixed target 0xdce52f44 it delegatecalls
  for:
  - evidence-1
  - what
- id: signer-const
  bytecode: '0xdce52f4426a8610282123df6cb89e05b7f7852b6'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777
  says: the pool's code pushes the constant signer 0xaa0afc85
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xdce52f4426a8610282123df6cb89e05b7f7852b6'
  has: 0080fd5b505afa
  says: the pool's code calls a precompile with all gas (ecrecover)
  for:
  - evidence-1
  - justification
  - what
- id: sel-1fb7
  bytecode: '0xdce52f4426a8610282123df6cb89e05b7f7852b6'
  has: 631fb75dbf
  says: the admin's co-signed arbitrary-call function 1fb75dbf exists
  for:
  - action
  - what
- id: slot0
  storage: '0xeae40ba442bb260d20803b0290263c6e2741f0cd'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020100'
  says: state byte is 2 (paid) and the tokens-confirmed flag is set
  for:
  - justification
  - what
- id: uni-bal
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeae40ba442bb260d20803b0290263c6e2741f0cd'
  is: 400000100000000000000
  says: the pool holds about 400 UNI
  for:
  - what
  - whose
- id: uni-out
  call: '0xeae40ba442bb260d20803b0290263c6e2741f0cd'
  data: '0x2d9235010000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f984000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000050000000000000000000000006d16749cefb3892a101631279a8fe7369a281d0e000000000000000000000000c635a21df58a60954d017a69249535e4021e0caa00000000000000000000000006b0d63ea962200d78fd25eeaf66f1db4e403239000000000000000000000000e9f763bb8e5c7a07c1ad1ebd516c32e1593da8e70000000000000000000000007e2e8e4780de7c6909aa936467f74c492aa0a9b9'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 2d923501(UNI, the five stored investors) succeeds from a plain address, with no signature
  for:
  - justification
  - what
  - whose
- id: signer-nonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  min: 223
  says: 'the signing key has sent transactions: live'
  for:
  - action
- id: signer-code
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the signing key has no code at the block
  for:
  - action
- id: "who-sends"
  call: "0xeae40ba442bb260d20803b0290263c6e2741f0cd"
  data: "0x1fb75dbf00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "a stranger can't send the co-signed call: it is for the pool's admins, who bring the key's signature"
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
  rating: HIGH
reviews:
- who: r-eae40ba4, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified PrimaBlock pool (proxy to fixed code): cosigned admin calls need constant key 0xaa0afc85
    with no direct bypass; the pool is finished and its 400 UNI goes to investors through the unsigned 0x2d923501:
    liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone delegatecalls fixed code comparing ecrecover to constant 0xaa0afc85 and admin call 1fb75dbf (bytecode); state 2 closes deposit/withdraw, 400 UNI exits unsigned; key no code; admins lose, unfixed third-party"
  claims: "8f1161d2590a334910693652431eb72a477ddc865f7f390dba34525295db5497"
related: []
---

## What happens

This finished pool's co-signed admin calls need one key written into its fixed code. If that key's account takes real code, they stop for good and pool admins can't make it vouch. Its last tokens, 400 UNI, go to its investors by a call that needs no signature.

## Evidence

- The [pool](https://etherscan.io/address/0xeae40ba442bb260d20803b0290263c6e2741f0cd#code) delegates to fixed code that holds 0xaa0afc85 as a constant and calls ecrecover.

## Reviewer notes

### Mechanism

The 107-byte runtime delegatecalls every call to 0xdce52f44 (an address in the code, no setter), so there is no update path. That unverified code compares the recovered address with the constant 0xaa0afc85 in deposit, withdraw, payout, position-transfer and the admin's arbitrary-call function 1fb75dbf, and accepts the same key as a direct caller in a9cc4718, ac5eda28, c0d9e7fb and 12d7e533. Slot 0 is 0x020100: state 2 (paid) with tokens already confirmed, so the deposit/withdraw/payout paths (state 0) are closed for good and c0d9e7fb cannot confirm another token. The address holds 400 UNI; 2d923501(UNI, investors) from a plain address sends it to the investors with no signature (eth_call succeeds; a local fork run left 5.8e-8 UNI of dust). Still open and signed: the admin's 1fb75dbf and c437a9a5 and the position functions 089fff19/c519c77b, which die if 0xaa0afc85 takes real code. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: funds locked: the only asset with value, UNI, leaves by the unsigned 2d923501 call from any address.
- Ruled out: an ERC-1271 route for the signer: the code compares the recovered address with the constant only.
- Ruled out: an update path: the proxy's target is a constant in its 107-byte code.
- Ruled out: a path closed for good: the admin's co-signed calls have no state gate and the key is live (nonce 223).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
