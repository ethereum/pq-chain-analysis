---
id: slaythedragon-598bd6fc-rotate-signer-before-migrating
format: 2
title: Signed minting signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop working only if the signer account moves to real code; the owner can set another
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  name: slaythedragon
  code: verified
  code_url: https://etherscan.io/address/0x598bd6fcbcbb4850ae448458180aab79a1238185#code
  copies: 1
  upgradeable: 'no'
  admin: '0x66db1e59a98bacb46a982fcbb73f0991e350e40e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before the current signer account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  file: contracts/slaythedragon.sol
  has: function mintReward(address toMint, uint8 rewardID, bytes calldata sig) public whenNotPaused
  says: mintReward is guarded by whenNotPaused and compares the stored signer with the recovered address
  lines:
  - 48
  - 65
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  file: contracts/slaythedragon.sol
  has: address private _signerAddress;
  says: the stored signer is declared here
  line: 26
  for:
  - what
- id: setter
  source: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  file: contracts/slaythedragon.sol
  has: function setSigner(address signerAddress) public onlyOwner
  says: setSigner replaces the stored signer and is guarded by onlyOwner
  lines:
  - 71
  - 74
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  fn: owner()(address)
  is: '0x66db1e59a98bacb46a982fcbb73f0991e350e40e'
  says: owner() returns this address
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x66db1e59a98bacb46a982fcbb73f0991e350e40e'
  is: empty
  says: the owner account holds no code
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  fn: paused()(bool)
  is: false
  says: paused() returns false
  for:
  - what
- id: signer
  storage: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  slot: '0x6'
  is: '0x00000000000000000000000069f5c4daacd139d28264d9d38916bd68047d2121'
  says: slot 6 holds this address
  for:
  - justification
  - what
- id: signer-code
  code: '0x69f5c4daacd139d28264d9d38916bd68047d2121'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x69f5c4daacd139d28264d9d38916bd68047d2121'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: diff-base
  call: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  data: '0x56546bd200000000000000000000000000000000000000000000000000000000000b0b010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000416083ae49f5a4e719662c1b287c9ea27c680c9a42784611b19ee266569bfc7b66470c46bc593051f0d6a7a6e1d9d58ce036ec98b52cfca3700f064a28ca82fa8a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: no but nice try though!
  says: a signature by a throwaway key is refused
  for:
  - what
- id: diff-ok
  call: '0x598bd6fcbcbb4850ae448458180aab79a1238185'
  data: '0x56546bd200000000000000000000000000000000000000000000000000000000000b0b010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000416083ae49f5a4e719662c1b287c9ea27c680c9a42784611b19ee266569bfc7b66470c46bc593051f0d6a7a6e1d9d58ce036ec98b52cfca3700f064a28ca82fa8a1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts: false
  override:
    '0x598bd6fcbcbb4850ae448458180aab79a1238185':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000e60f10f66a38baa34e00ac9b168960564f15f2ed'
  says: with slot 6 set to the throwaway key's address the same call runs
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x598bd6fc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none: every part holds'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures stop working only if the signer account moves to real code; the
    owner can set another signer.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintReward (slaythedragon.sol:48-65) compares _signerAddress with ECDSA recover; slot 6 signer has no code, nonce 0; paused() false; setSigner onlyOwner (71-74); differential confirms."
  claims: "2cc6cfe4878ce0f3f9e55a1400195f40bfd5be3e9d91f62b257771d69c483411"
related: []
---

## What happens

mintReward mints when the signature recovers to the stored signer. That signer is an account with no code and no transactions; paused() reads false. If it moves to real code, its signatures stop working until the owner sets a new signer.

## Evidence

- [mintReward](https://etherscan.io/address/0x598bd6fcbcbb4850ae448458180aab79a1238185#code) compares the stored signer with the recovered address; setSigner replaces it.

## Reviewer notes

### Mechanism

mint: whole-function source of mintReward. decl: declaration of the stored signer. diff-base and diff-ok: the same call reverts without and succeeds with the signer slot set to a throwaway key's address. setter and owner: who can replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner-code: the owner account holds no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
