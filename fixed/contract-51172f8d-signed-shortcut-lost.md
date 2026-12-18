---
id: contract-51172f8d-signed-shortcut-lost
format: 2
title: Gyroscope pool share holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a signed approval is lost for holders whose accounts take real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  code: bytecode
  code_url: https://etherscan.io/address/0x51172f8df06db83f6ce31a5497ea5520914e83b6#code
  copies: 2
  family: 3dd2832a60aeb582e36095fb71683444
  admin: '0xa14dcc773c94021d5a0006bef8862afc84b9b647'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: name()(string)
  is: Gyroscope ECLP USDC/WETH0
  says: the token names itself a Gyroscope ECLP pool
  for:
  - what
- id: vault
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: getVault()(address)
  is: '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  says: the pool is registered with the Balancer V2 Vault
  for:
  - what
- id: permit-ok
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c9cfd4f1f2e7b269da21af826ae009582bdb760757a18d09cfabbec98a89330825ba11efd8bc0dc96fcbcba342c7a0e4cc3818d65056913a303a068a5b536513e'
  is: 0x
  says: a permit signed by the owner's ECDSA key is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  data: '0xd505accf000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c9cfd4f1f2e7b269da21af826ae009582bdb760757a18d09cfabbec98a89330825ba11efd8bc0dc96fcbcba342c7a0e4cc3818d65056913a303a068a5b536513e'
  reverts_with: BAL#504
  says: the same signature with another value is rejected as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no1271-legacy
  selector: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-2
  - what
- id: approve
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - true
  - 1800022367
  - 1802614367
  says: the pool is paused, with its pause window and buffer period ending in 2027
  for:
  - what
- id: supply
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: totalSupply()(uint256)
  is: 1000000
  says: 1e6 wei of pool shares exist
  for:
  - what
- id: zero-bal
  call: '0x51172f8df06db83f6ce31a5497ea5520914e83b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000000
  says: all of them are the minimum held by the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-51172f8d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate. Refuter agreed; afterwards the action was reworded to tell
    holders.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by simulated calls and reads: an owner-signed permit is accepted and the same signature with another value is rejected, a direct approve succeeds, neither ERC-1271 selector is present, the pool is a registered Balancer pool named Gyroscope ECLP, it is paused, and its 1e6 shares are held by the zero address. It stays a candidate on unverified code."
  claims: "2cc5915028e8a8f67ae087ae4e8dfa1edbc303af8d852ac4160a4eb85601e51d"
related: []
---

## What happens

This Balancer pool share token accepts a permit signed by the holder's ECDSA key, or a direct approve call. It never asks an account with real code, so such a holder loses permit; an EIP-7702 delegation keeps working. The pool is paused, and its only shares are the minimum held by the zero address.

## Evidence

- The [contract's code](https://etherscan.io/address/0x51172f8df06db83f6ce31a5497ea5520914e83b6#code) accepts a permit signed by the owner's key and rejects it once the value changes.
- The [code](https://etherscan.io/address/0x51172f8df06db83f6ce31a5497ea5520914e83b6#code) has no ERC-1271 isValidSignature selector, final or legacy.

## Reviewer notes

### Mechanism

The code is unverified. name() returns Gyroscope ECLP USDC/WETH0 and getVault() the Balancer V2 Vault, so it is a Balancer pool token with EIP-2612 permit (selector 0xd505accf). An eth_call of permit at the block, signed for a fresh key over the token's DOMAIN_SEPARATOR, returns success; the same call with the value changed reverts BAL#504 (invalid signature), so the recovered address is compared with the owner argument. No ERC-1271 selector (0x1626ba7e or legacy 0x20c13b0b) is in the code, so an owner whose account has real code has no signed path. approve(address,uint256) works from any caller. getPausedState returns paused, with the pause window ending 2027-01-15 and the buffer 2027-02-14, after which Balancer pools unpause by themselves. totalSupply is 1e6 wei, all held by the zero address (the minimum BPT); the Vault holds 1 USDC unit and 500,433 wei of WETH for this pool.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is in the runtime code.
- Ruled out: a rated issue: permit forwards no fixed gas amount that the scanner found (ec_gas_const empty) and no replay of this family is listed; nobody else holds a signature this contract checks later.
- Ruled out: the one other address running this code is not this card's; it is not named in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
