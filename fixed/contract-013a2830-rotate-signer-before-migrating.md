---
id: contract-013a2830-rotate-signer-before-migrating
format: 2
title: NFT pool rarity signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the rarity signer moves to real code; the factory owner can allow a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x013a2830d6064cf1ac773e2ab0375488e2730e47'
  code: bytecode
  code_url: https://etherscan.io/address/0x013a2830d6064cf1ac773e2ab0375488e2730e47#code
  copies: 11
  family: d15cb1883d426dc416afaa086428f525
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Allow a new rarity signer with setSignerAllowed before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: delegate
  bytecode: '0x013a2830d6064cf1ac773e2ab0375488e2730e47'
  has: 73fdcdae4d5016d71fe4f8da04dde0c746ac279a3a5af4
  says: the address is a clone that delegate-calls the pool code at 0xfdcdae4d
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xfdcdae4d5016d71fe4f8da04dde0c746ac279a3a'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the pool code recovers signatures with ECDSA (''ECDSA: invalid signature'')'
  for:
  - evidence-1
  - what
- id: ask-factory
  bytecode: '0xfdcdae4d5016d71fe4f8da04dde0c746ac279a3a'
  has: 632f9c696d60e11b
  says: the pool code builds the selector 0x5f38d2da, signerAllowed(address), to ask the factory about the recovered
    address
  for:
  - evidence-1
  - what
- id: allowed
  call: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  fn: signerAllowed(address)(bool)
  args:
  - '0x9743e12003f02e5cba390e255d20814867377e90'
  is: 'true'
  says: the factory allows 0x9743e120 as the rarity signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  call: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  fn: setSignerAllowed(address,bool)()
  args:
  - '0x9743e12003f02e5cba390e255d20814867377e90'
  - 'false'
  from: '0x4361ac866a8ec02dcbcd35b6d5a90614c7e57a64'
  is: ''
  says: the factory owner can change which signers are allowed
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  fn: setSignerAllowed(address,bool)()
  args:
  - '0x9743e12003f02e5cba390e255d20814867377e90'
  - 'false'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can change the signers
  for:
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x4361ac866a8ec02dcbcd35b6d5a90614c7e57a64'
  is: 65
  says: the factory owner is a live account that has sent 65 transactions
  for:
  - justification
- id: signer-eoa
  code: '0x9743e12003f02e5cba390e255d20814867377e90'
  is: empty
  says: the allowed signer has no code today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT rarity pool (read from bytecode): rarity data is accepted only with an ECDSA signature
    from a signer its factory allows (0x9743e120, a key account); the factory''s live owner can swap it out with
    setSignerAllowed. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate on bytecode evidence. The refuter could
    not rule out a direct path (the decompiler failed on the pool code), so that is now an open question on the
    card.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass on the node and back the card's claims: the clone's shared code recovers ECDSA rarity signatures and asks the factory's owner-settable signerAllowed list. PQ-17 INFORMATIONAL with liveness impact and a rotate action follows the rules, and the open question correctly keeps the card a candidate."
  claims: "93fb932e3937cdb5c383f38ed0f02d3b3334af87851b7bc46ff5800f3e7d51bc"
related: []
---

## What happens

This NFT liquidity pool accepts NFT rarity data only with an ECDSA signature from a signer its factory allows. If that signer's account takes real code, its signatures stop recovering and rarity data is refused; an EIP-7702 delegation keeps working.

## Evidence

- The pool's [code](https://etherscan.io/address/0xfdcdae4d5016d71fe4f8da04dde0c746ac279a3a#code) recovers the rarity signature and asks the factory's signerAllowed for the recovered address.
- The [factory](https://etherscan.io/address/0xab40157def2cbe209cf9add07f0a5258bb93bac2#code) allows the signer 0x9743e120 and lets only its owner change that with setSignerAllowed.

## Reviewer notes

### Mechanism

The address is a 154-byte clone that delegate-calls 0xfdcdae4d with five appended addresses, the first being the factory 0xab40157d. In the shared code, the rarity-verifying path checks the rarity data's fields and expiry, hashes it, recovers the signature with OpenZeppelin-style ECDSA (strings 'ECDSA: invalid signature'), then static-calls the factory (calldata end minus 0x64) with selector 0x5f38d2da signerAllowed(address) and reverts 'Verified NFT rarity error' when it returns false. All recovery calls forward all gas. The factory's signerAllowed(0x9743e120) is true at the block; setSignerAllowed(address,bool) is Ownable (a non-owner call reverts 'Ownable: caller is not the owner'), and the owner 0x4361ac86 is an account without code that has sent 65 transactions. The signer 0x9743e120 has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path: the shared code has no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL in the shared code passes GAS.
- Ruled out: a paused pool: paused() is false at the block.
- Ruled out: the old note's Maple SyrupRouter mechanism: this code is an NFT liquidity pool whose signer list sits in its factory.

### Questions

- Does the unverified pool code (0xfdcdae4d) offer a way to submit rarity data without the allowed signer's signature? A direct path would make this a signed shortcut (PQ-19) rather than a key to rotate; the decompiler could not read it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
