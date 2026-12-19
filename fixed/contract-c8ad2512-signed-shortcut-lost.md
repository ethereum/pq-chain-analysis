---
id: contract-c8ad2512-signed-shortcut-lost
format: 2
title: 'Relayer wallet: the key keeps calling directly once its account takes real code'
status: candidate
severity: INFORMATIONAL
justification: A direct call from the key skips the signature entirely; real code on the key only breaks the relayed
  path.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  label: 'deployed by Ethane.app: Relayer 1'
  code: decompiled
  code_url: code/0x71790ba2157000c44aaa95e9ec7807c409d6a0766daacec656bacad2f8703668.sol
  copies: 239
  family: 6a7335e92478c3538cb2a81d5984a749
value:
  usd: 111
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holder of key 0xadc9…5bb5: submit directly once your account has real code; relayed/signed submissions
  will stop.'
evidence_level: bytecode
checks:
- id: delegatecall
  bytecode: '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  has: 60405180910390f35b5f73938097d831678e93f3a1
  says: the clone's execute selector delegatecalls the fixed implementation address
  for:
  - what
- id: dispatch
  bytecode: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  has: 405260043610610028575f3560e01c806329
  says: the implementation answers only two selectors (0x29451959, 0x96fc3511); no setter
  for:
  - notes
- id: keyslot
  storage: '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  slot: '0xad3228b676f7d3cd4284a5443f17f1962b36e491b30a40b2405849e597ba5fb5'
  is: '0x000000000000000000000000adc961647d940c4c49ac25c8aae3b026fa055bb5000000000000000000000002'
  says: the packed slot holds key 0xadc9…5bb5 and nonce 2
  for:
  - action
  - evidence-2
  - what
- id: keycode
  code: '0xadc961647d940c4c49ac25c8aae3b026fa055bb5'
  is: empty
  says: the key has no code at the block
  for:
  - action
  - evidence-2
- id: keynonce
  nonce: '0xadc961647d940c4c49ac25c8aae3b026fa055bb5'
  is: 2
  says: the key has sent 2 transactions
  for:
  - evidence-2
- id: callerskip
  bytecode: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  has: 33606082901c1461061757834211
  says: CALLER is compared with the packed key's top 160 bits; on a match it jumps to address 0x617 instead of falling
    into the deadline check
  for:
  - evidence-1
  - justification
  - what
- id: skipsto
  bytecode: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  has: b5555b5f5b
  says: the branch target 0x617 is a JUMPDEST right after the key/nonce SSTORE, just before the payout loop
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x938097d831678e93f3a1608b74d08b5a434e5d83'
  has: 2081039080840390855afa15
  says: the signed path's recovery is a STATICCALL to precompile address 1 forwarding all remaining gas
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc8ad251244575bfbe7dad9475014d0e20d40cff1'
  is: '14000000000000000'
  says: the clone holds 0.014 ETH
  for:
  - evidence-2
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
  note: 'moved: Unverified single-key relayer-wallet clone: when CALLER equals the stored key, the implementation
    jumps (0xf9 to the JUMPDEST at 0x617) past the ECDSA recovery and the nonce write into the execution loop, so
    the key executes directly with no signature; only relayed, signed submissions stop once its account takes real
    code. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL, liveness. First filed as PQ-17 with the branch misread;
    the PR #42 verifier found it, the reader confirmed it in the bytes, the author rewrote the card and a second
    refuter agreed (unsure only on the explorer label, a lead from the study''s table).'
related: []
---

## What happens

This clone delegatecalls a shared implementation that checks an ECDSA signature against a stored key before paying out with value. A call from the key itself skips that check and the deadline, jumping straight into the payout loop; only a relayed call still needs a signature.

## Evidence

- [The implementation](https://etherscan.io/address/0x938097d831678e93f3a1608b74d08b5a434e5d83#code) jumps to 0x617, right past the recovery and nonce write, when CALLER equals the stored key.
- [The key](https://etherscan.io/address/0xadc961647d940c4c49ac25c8aae3b026fa055bb5) is packed with nonce 2 in storage, holds no code, and has sent 2 transactions.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with the decompiler as a lead. The 614-byte clone's own dispatcher answers two selectors: 0x96fc3511 reads its own storage mapping directly, and 0x29451959 re-wraps the call and DELEGATECALLs the fixed implementation at 0x938097d831678e93f3a1608b74d08b5a434e5d83, forwarding all gas. The implementation compares CALLER against the stored key (a shift-and-EQ on the top 160 bits of slot 0xad3228b6...ba5fb5) and, when they match, jumps (JUMPI to 0x617) straight past the deadline check, the ECDSA recovery (a STATICCALL to the precompile at address 1, near 0xb5a) and the key/nonce SSTORE at 0x616, landing on the JUMPDEST at 0x617 -- the exact point the signed path also reaches after it verifies the signature and writes the nonce -- and from there both paths run the same loop that performs the value-bearing CALL. So the key itself pays out with a bare direct call and no signature, while any other caller must supply one that recovers to the same key. EIP-8151 only removes recoveries: once the key's account has real code, ecrecover can no longer match it there, so a relayed or gasless submission on the key's behalf stops, but the key's own direct call keeps working exactly as before (and would even with an EIP-7702 delegation, since that path never calls ecrecover at all). Nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 239 addresses run this code.
- Ruled out: fixed-signer / funds locked: the CALLER == key branch jumps past the deadline check, the recovery and the nonce write into the same payout loop the signed path reaches after its own nonce write, so the key keeps moving funds by calling directly with no signature at all; nothing locks when the key gets real code.
- Ruled out: fixed gas to the precompile: the recovery's STATICCALL forwards GAS; no reduction found.
- Ruled out: an ERC-1271 path for the key with code: no 0x1626ba7e or 0x20c13b0b selector in the implementation's dispatcher.
- Ruled out: a key setter or upgrade: the packed slot is written only by the nonce-increment SSTORE reached on the signed path; no other function touches it, and the clone has no proxy-admin slot.
- Ruled out: the real transaction the dossier's recovery table lists for this key: it calls a different contract (selector 0x2450b446) with the key as an argument, not this clone (selector 0x29451959), so it is not cited as evidence here.
- Ruled out: a fault that someone can use today: not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
