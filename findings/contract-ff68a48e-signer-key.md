---
id: contract-ff68a48e-signer-key
format: 2
title: Bot treasury swaps its funds on ECDSA orders a quantum attacker could forge
status: confirmed
severity: LOW
justification: The live owner can turn off every signed-swap path with one setSwapEnabled(false) call.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  code: decompiled
  code_url: code/0x3bd98d9e987698eb3bb3930b8763ad4c331a9d58ed5c67e3ae1cf24d71968675.sol
  copies: 5
  family: '0x3bd98d9e987698eb3bb3930b8763ad4c331a9d58ed5c67e3ae1cf24d71968675'
  upgradeable: 'no'
  admin: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
value:
  usd: 28146
  whose: operator
  basis: held
activity:
  txs_90d: 1629
impact: funds-loss
action: Call setSwapEnabled(false) now to stop forgeable swaps; redeploy with a post-quantum verifier only to keep
  swapping.
evidence_level: bytecode
checks:
- id: verifier-call
  call: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  fn: verifier()(address)
  is: '0xf606400aE814677c9685BE3D60bBA070374C8cEC'
  says: the current verifier key is this EOA
  for:
  - evidence-1
  - what
  - whose
- id: owner-call
  call: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  fn: owner()(address)
  is: '0x3bf77324EC75C24107077D90275DDaa14eFc866f'
  says: the owner is this address
  for:
  - whose
- id: owner-nonce
  nonce: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  min: 1
  says: the owner is a live EOA (nonce 76 at the block), not dead or unset
  for:
  - justification
- id: balance
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  is: 28184773637405256030194
  says: the contract holds about 28,184.8 USD1
  for:
  - what
  - whose
- id: setverifier-sel
  selector: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  fn: setVerifier(address)
  says: the code has an owner-only setter for the verifier address
  for:
  - what
- id: no-erc1271
  bytecode: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector exists in the runtime code
  for:
  - evidence-3
  - what
- id: setswap-sel
  selector: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  fn: setSwapEnabled(bool)
  says: a swap on/off setter exists
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setswap-owner
  call: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  data: '0xe01af92c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3bf77324EC75C24107077D90275DDaa14eFc866f'
  is: 0x
  says: the owner can call setSwapEnabled(false)
  for:
  - action
  - evidence-2
  - justification
- id: setswap-other
  call: '0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7'
  data: '0xe01af92c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can call setSwapEnabled
  for:
  - evidence-2
  - justification
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review09 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-ff68a48e-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): a bot treasury''s verifier key gates signed Uniswap swaps of about 28.1k
    USD1 with plain ECDSA; the live owner (EOA) can turn every signed swap off with the owner-only setSwapEnabled(false):
    one known operator closes the forgeable path by a setting: LOW. Re-rated MEDIUM to LOW. The first refuter found
    the switch; the author applied it; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: two real signed swaps pass, and are refused once another verifier is stored or the swap switch is off; only the owner, a live key, can turn it off."
  claims: "5435035c3016f90b5b22880132ad807151ec1cff1a236e3b0abb8efa96c2c69d"
related: []
---

## What happens

The contract holds about $28.1k of USD1 and swaps it on Uniswap on parameters its verifier key signs. That key has recovered in real transactions: 159 calls in the two-week window recovered it. The owner can disable signed swaps with setSwapEnabled, or replace the key; there is no ERC-1271 path.

## Evidence

- [verifier()](https://etherscan.io/address/0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7#code) reads 0xf606400a...c8cec, an EOA (nonce 0) that signs swap parameters off chain.
- [setSwapEnabled(bool)](https://etherscan.io/address/0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7#code) is owner-only and flips the flag every signed-swap function checks.
- No selector for [isValidSignature](https://etherscan.io/address/0xff68a48e8f7b9cfcf2fb5f418ec9bbfc2203dff7#code) (0x1626ba7e or the legacy 0x20c13b0b) exists in the runtime code.

## Reviewer notes

### Mechanism

Unverified, non-proxy contract (11,055 bytes). verifier() currently reads 0xf606400ae814677c9685be3d60bba070374c8cec, an EOA with nonce 0 at the block: it only ever signs, never sends. The dossier's own call trace recorded 159 STATICCALLs in the two-week window to 26,397,512 that all recovered this exact address, confirming the signature path runs in practice. Storage slot 2 packs the verifier address (low 160 bits) with two flags: byte 20 is swapEnabled (true at the block) and byte 21 is withdrawEnabled (true). setSwapEnabled(bool) (selector 0xe01af92c) is owner-only (reverts 'Ownable: caller is not the owner' for any other caller) and writes byte 20; every signed-swap function (0x347ae8d2, 0xa28c0efa, 0xf2f53993, 0xfb3a6007) requires that flag before checking expiry and recovering the signer, and reverts 'Swap is disabled' when it is off. So the live owner (EOA, nonce 76) can close the forgeable path immediately with one call, without redeploying; a new deployment with a post-quantum verifier is needed only to keep the swap feature running. Funds also leave through withdrawFees and a whitelisted withdraw to withdrawRecipient, neither of which needs the verifier's signature. setVerifier(address) (selector 0x5437988d) is likewise owner-only and only swaps which ECDSA key is trusted, not the scheme.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears anywhere in the 11,055-byte runtime.
- Ruled out: a dead or unreachable owner: owner() resolves to a live EOA with nonce 76 at the block.
- Ruled out: swapEnabled having no setter: setSwapEnabled(bool) (0xe01af92c) is owner-only and writes it, closing the path without a redeployment.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
