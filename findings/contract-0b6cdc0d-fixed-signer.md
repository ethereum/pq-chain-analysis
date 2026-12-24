---
id: contract-0b6cdc0d-fixed-signer
format: 2
title: CREA payment router stops if its fixed quote signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  code: bytecode
  code_url: https://etherscan.io/address/0x0b6cdc0d2b465883b07d26c4793965ee60717baf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0032bfbaf79521f9b9cc2cdc871c9e016567847d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the quote signer's account free of real code while signed quotes are needed, or deploy a new router
  first.
evidence_level: bytecode
checks:
- id: quote-signer
  call: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  fn: quoteSigner()(address)
  is: '0xa45afb9562eb3e0dfeed89d090c07fd5b5d41d7e'
  says: the router's quote signer is 0xa45afb95...1d7e
  for:
  - action
  - evidence-2
  - what
- id: immutable
  bytecode: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  has: 7f000000000000000000000000a45afb9562eb3e0dfeed89d090c07fd5b5d41d7e6001600160a01b0316
  says: the quote signer is a constant pushed from the runtime code, not a storage value
  for:
  - action
  - evidence-1
  - what
- id: recover-eq
  bytecode: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  has: 6001600160a01b0316146106ab57604051638baa579f
  says: the recovered address must equal the quote signer, else the call reverts with InvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: pay-from-caller
  bytecode: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  has: 610710336106da60808701606088016112bb56
  says: after the signature check the payment is pulled from the caller (CALLER) to the payee field of the quote
  for:
  - what
  - whose
- id: transfer-from
  bytecode: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  has: 6323b872dd
  says: payments are made with transferFrom
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - what
- id: no-upgrade
  selector: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - what
- id: signer-code
  code: '0xa45afb9562eb3e0dfeed89d090c07fd5b5d41d7e'
  is: empty
  says: the quote signer's account has no code today
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0xa45afb9562eb3e0dfeed89d090c07fd5b5d41d7e'
  is: 0
  says: the quote signer has never sent a transaction; it only signs quotes off chain
  for:
  - evidence-2
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  is: 0
  says: the router holds no ETH
  for:
  - justification
- id: crea-bal
  call: '0xaf5cf1df75ecf1efe763dd69d570af5cbbb7efbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  is: 0
  says: the router holds no CREA
  for:
  - justification
- id: paused
  call: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - what
- id: crea-token
  call: '0xaf5cf1df75ecf1efe763dd69d570af5cbbb7efbd'
  fn: symbol()(string)
  is: CREA
  says: the token the router moves is CREA
  for:
  - what
- id: crea-addr
  call: '0x0b6cdc0d2b465883b07d26c4793965ee60717baf'
  fn: creaToken()(address)
  is: '0xaf5cf1df75ecf1efe763dd69d570af5cbbb7efbd'
  says: the router's token is 0xaf5cf1df...efbd
  for:
  - what
- id: "who-sends"
  tx: "0xc90095840a530fe7794d09b7cc57053ae931a96e3b6759d97d43a1339fd30e4b"
  to: "0x0b6cdc0d2b465883b07d26c4793965ee60717baf"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-0b6cdc0d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CreaPaymentRouter: pays CREA only on a quote recovered by OpenZeppelin ECDSA (all
    gas) to a constant signer 0xa45a...1d7e (no code, nonce 0), no setter, proxy or ERC-1271; not paused. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). The author looked at other rows'' drafts for the check
    format (against the brief); the refuter re-read the card and confirmed every fact is this address''s own. Candidate
    (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified CreaPaymentRouter: pays CREA only on a quote recovered by OpenZeppelin ECDSA (all gas) to a constant signer 0xa45a...1d7e (no code, nonce 0), no setter, proxy or ERC-1271; not paused. Re..."
  claims: "2460b6f0a738dc94e0a72d53a0daab1e8518cb546313dc2a601e034f327cee8c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the purchase; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "78165b62378e196257101a12e44102585e8710cfdebcb85494935d0ab716be56"
related: []
---

## What happens

This router moves a buyer's CREA tokens to a payee and a fee recipient, but only with a quote signed by one key fixed in its code. Nothing can replace that key. If its account takes real code, every quote fails. Buyers cannot make it vouch; a 7702 delegation still works. The router is not paused.

## Evidence

- The [code](https://etherscan.io/address/0x0b6cdc0d2b465883b07d26c4793965ee60717baf#code) holds the quote signer as a constant and reverts unless the recovered address matches it.
- The [quote signer](https://etherscan.io/address/0xa45afb9562eb3e0dfeed89d090c07fd5b5d41d7e) is an account without code that has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Function 0x1fa7fe04 requires the buyer field to equal the caller, the quote not to be expired or already consumed, and the router not to be paused. It hashes the quote as EIP-712 typed data (domain CreaPaymentRouter, version 1), recovers the signer through the ecrecover precompile with all remaining gas, and compares the result with the immutable 0xa45afb95...1d7e pushed from the code (quoteSigner()); a mismatch reverts with InvalidSignature (0x8baa579f). It then marks the quote consumed and pulls CREA from the caller with transferFrom, once to the payee named in the quote and once to the immutable platform fee recipient. The owner (an EOA with nonce 6) can pause, unpause and transfer ownership; no function sets the quote signer, and the address is not a proxy. Amended text: buyers send the key's signature and lose the purchase when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (all remaining gas), so EIP-8151's higher price alone breaks nothing; no fixed-gas-recovery row exists for this address.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a dormant path: paused() is false at the block, so signed quotes are accepted now; the owner could pause it.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and upgradeTo is absent.
- Ruled out: how often the router is used: its logs could not be read (range limit), so the card says nothing about use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
