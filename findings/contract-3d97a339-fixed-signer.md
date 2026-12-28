---
id: contract-3d97a339-fixed-signer
format: 2
title: NFT mints need a signer fixed in code; they stop if that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  code: decompiled
  code_url: code/0xbf577e6acfcab962279c20323d91ad966b256c4bb3e0ed5aa62f270f0e50ca18.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x6268b551d46d37be520d979cef4183cf52732740'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep signer 0x0876...64ea free of real code while signed mints are wanted; the owner withdraws ETH.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  has: 7308760dfe8886e164e7d7116c367cc54ddb7364ea
  says: the signer 0x0876...64ea is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  has: 855afa15801561
  says: the recovery call forwards all gas and reverts on failure
  for:
  - evidence-1
  - justification
  - what
- id: mint-sel
  bytecode: '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  has: 636cef76b1
  says: the signed mint selector 0x6cef76b1 is dispatched
  for:
  - what
- id: signer-code
  code: '0x08760dfe8886e164e7d7116c367cc54ddb7364ea'
  is: empty
  says: the signer has no code today
  for:
  - action
  - what
- id: owner
  call: '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  fn: owner()(address)
  is: '0x6268b551d46d37be520d979cef4183cf52732740'
  says: the owner at the block
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  is: 40000000000000000
  says: the contract holds 0.04 ETH
  for:
  - what
  - whose
- id: withdraw-owner
  call: '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  data: '0x62b9c600'
  from: '0x6268b551d46d37be520d979cef4183cf52732740'
  is: 0x
  says: withdrawMintPayments succeeds from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw-other
  call: '0x3d97a339c8d51edcc3e046c97fcca534212455e5'
  data: '0x62b9c600'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - evidence-2
  - whose
- id: "who-sends"
  tx: "0x6e3eef0268d4574d2e9ef43b47e2a45f0ca63973fe26ae405bedf2be0d18b43a"
  to: "0x3d97a339c8d51edcc3e046c97fcca534212455e5"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT mint: the signed mint 0x6cef76b1 needs a key fixed in code; no mint works without
    a signature; the owner withdraws the ETH with withdrawMintPayments: liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17 (candidate). The refuter found every part holds and could not check whether signed mints are already closed
    for good (if so the row would be not affected); left open on the card.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed mint 0x6cef76b1 compares ecrecover to constant 0x0876...64ea (bytecode), no writer or proxy; tx succeeded from another account; signer no code; buyers lose, unfixed third-party"
  claims: "f036040f4af1eca7268af35530a91cc08b8af9edd602e2cfd3582572daaed0da"
related: []
---

## What happens

This NFT contract mints only with an ECDSA signature that must recover to one address fixed in its code, with no setter. If that account takes real code, signed mints stop. Buyers cannot make it vouch; a 7702 delegation still works. The 0.04 ETH held leaves through the owner's withdrawMintPayments.

## Evidence

- [Bytecode](https://etherscan.io/address/0x3d97a339c8d51edcc3e046c97fcca534212455e5#code) recovers with all gas and compares the result with the constant 0x0876...64ea.
- [withdrawMintPayments](https://etherscan.io/address/0x3d97a339c8d51edcc3e046c97fcca534212455e5#code) succeeds from the owner and reverts for anyone else.

## Reviewer notes

### Mechanism

Selector 0x6cef76b1 (signed mint) builds the Ethereum signed message hash, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x0a44) and compares the result with PUSH20 0x08760dfe8886e164e7d7116c367cc54ddb7364ea (0x0a63), reverting with 'signature is invalid' otherwise. No function writes that address; the code is not a proxy. withdrawMintPayments (0x62b9c600) sends the whole balance to the owner (Ownable). Amended text: buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: funds locked: the owner 0x6268...2740 (no code) can withdraw, shown by a simulated call.
- Ruled out: an ERC-1271 route: none, the result is compared with a constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
