---
id: contract-bfa745f3-fixed-signer
format: 2
title: NFT allowlist mint stops if a fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfa745f303342c122a9501b977778382daa15a48'
  code: bytecode
  code_url: https://etherscan.io/address/0xbfa745f303342c122a9501b977778382daa15a48#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Move the sale to its public phase (setPhase(3)) before either allowlist signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0xbfa745f303342c122a9501b977778382daa15a48'
  has: 737e3734637dcb3a1ae4019f46db57b33a3d96b096
  says: the allowlist signer is a constant pushed by the code
  for:
  - evidence-1
  - justification
  - what
- id: mintsel
  bytecode: '0xbfa745f303342c122a9501b977778382daa15a48'
  has: 63acf86e33
  says: the dispatcher routes the signed allowlist mint selector 0xacf86e33
  for:
  - justification
  - what
- id: setphase
  selector: '0xbfa745f303342c122a9501b977778382daa15a48'
  fn: setPhase(uint256)
  says: the owner-only setPhase function exists
  for:
  - action
  - what
- id: phase
  call: '0xbfa745f303342c122a9501b977778382daa15a48'
  data: '0xb1c9fe6e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the sale is in phase 1, the allowlist phase
  for:
  - what
- id: supply
  call: '0xbfa745f303342c122a9501b977778382daa15a48'
  fn: totalSupply()(uint256)
  is: '0'
  says: nothing has been minted
  for:
  - what
- id: owner
  call: '0xbfa745f303342c122a9501b977778382daa15a48'
  fn: owner()(address)
  is: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  says: the owner is set
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xb2c7c59fb26932a673993a85d0fa66c6298f8f01'
  min: 872
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: signercode
  code: '0x7e3734637dcb3a1ae4019f46db57b33a3d96b096'
  is: empty
  says: the signer is an ordinary account today
  for:
  - evidence-1
- id: signer2
  bytecode: '0xbfa745f303342c122a9501b977778382daa15a48'
  has: 734bbfb4b577dad0eaf72b44e869aa09c34cf3e6af
  says: a second fixed signer constant, used for phase 2
  for:
  - evidence-1
  - justification
  - what
- id: phase12
  bytecode: '0xbfa745f303342c122a9501b977778382daa15a48'
  has: 6001600f54148061213457506002600f54145b
  says: the allowlist mint accepts phase 1 or phase 2 (slot 0xf)
  for:
  - justification
  - what
- id: signer2code
  code: '0x4bbfb4b577dad0eaf72b44e869aa09c34cf3e6af'
  is: empty
  says: the phase 2 signer is an ordinary account today
  for:
  - evidence-1
- id: pubmint
  selector: '0xbfa745f303342c122a9501b977778382daa15a48'
  fn: mintNFT(uint256)
  says: public mint exists
  for:
  - action
  - what
- id: "who-sends"
  call: "0xbfa745f303342c122a9501b977778382daa15a48"
  data: "0xacf86e33000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x28c6c06298d514db089934071355e5743bf21d60"
  value: 10000000000000000
  reverts_with: "Address not allowlisted for Phase 1"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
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
- who: r-bfa745f3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-1/key-state: the allowlist mint 0xacf86e33 runs in phase 1 or 2, and phase 2
    checks a second fixed signer 0x4bbfb4b577dad0eaf72b44e869aa09c34cf3e6af (also reached by 0x60a96dcf); the card
    should name both keys and say phase 2 is also a signed phase.; action: should say setPhase(3), the public phase,
    since phase 2 depends on the second fixed key. (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT sale in allowlist phase 1, nothing minted: the mint checks a signer constant per
    allowlist phase (0x7e373463 for phase 1, 0x4bbfb4b5 for phase 2; both plain), recovered with all gas, no setter;
    the live owner can open the public phase with setPhase(3). Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds
    0 ETH. The refuter''s objection is corrected: the card now names both signers and the action names setPhase(3).
    Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are PUSH20 constants in the code, the mint selector and the phase 1/2 test exist, phase is 1 and supply 0 at the block, and setPhase and mintNFT exist; all node checks passed."
  claims: "367d3d2920065d939ee08b3d117545a104dbfd3a13bb809c4cb0981bbc0dd232"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlist mint 0xacf86e33 recovers ecrecover and requires constants 0x7e37/0x4bbf per phase (bytecode), no setter; phase 1 live, owner can open public mint; signers no code; buyers lose, unfixed third-party"
  claims: "34a2b72008cc04d9877d34de0c5522001d41eef31556edc5faa25afb835e34ab"
related: []
---

## What happens

This NFT sale is in its first allowlist phase, with nothing minted. Its mint needs a signature from one of two addresses in the code, one per phase. If the phase's signer takes real code, its mint stops and allowlisted buyers can't make it vouch; the owner can open the public phase.

## Evidence

- The [contract's code](https://etherscan.io/address/0xbfa745f303342c122a9501b977778382daa15a48#code) holds both allowlist signers as constants and has no function that replaces them.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. The allowlist mint (selector 0xacf86e33) requires phase 1 and the sale start time, then recovers a 65-byte signature with ecrecover and requires the result to equal the constant 0x7e3734637dcb3a1ae4019f46db57b33a3d96b096 (PUSH20 in the runtime code), else reverts 'Address not allowlisted for Phase 1'. The STATICCALLs to the precompile forward gas() (opcode 5a before fa), so no fixed gas. setPhase (0x2cc82655, onlyOwner) sets the phase; phase 3 opens mintNFT, a public mint with no signature. At the block the phase is 1, total supply 0, max supply 70, contract balance 0, owner 0xb2c7c59f... an EOA with nonce 872, signer an EOA with nonce 184. Second reading (refuter): the mint also runs in phase 2 (slot 0xf equal to 1 or 2), and phase 2 compares with a second constant, 0x4bbfb4b577dad0eaf72b44e869aa09c34cf3e6af (no code, never sent), through the internal function also reached by the public 0x60a96dcf. Amended text: allowlisted buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas to the precompile: every STATICCALL forwards gas() (bytecode 5afa).
- Ruled out: a setter for the signer: the constant is a PUSH20 in code, no storage slot.
- Ruled out: a second verify routine (0x60a96dcf) compares with constant 0x4bbfb4b577dad0eaf72b44e869aa09c34cf3e6af but the decompilation shows no mint path calling it; not relied on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
