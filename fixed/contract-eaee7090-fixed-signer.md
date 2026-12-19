---
id: contract-eaee7090-fixed-signer
format: 2
title: Three fixed keys stop signing for this contract once they take real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop once all three keys take real code; each key still acts by a direct 0x3d006abd
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  code: bytecode
  code_url: https://etherscan.io/address/0xeaee70906c32762985b393730b6c7167e52fb58c#code
  copies: 11
  family: 72bf59bbbdf25ce56b18b00c4e34a19f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy new code with a post-quantum signer before any key takes real code; each key still acts via 0x3d006abd.
evidence_level: bytecode
checks:
- id: sel
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 631626ba7e1461268457
  says: the dispatcher routes isValidSignature(bytes32,bytes) to 0x2684
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 60015afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: k1
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 7f000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb931681149182156127e2
  says: the recovered address is compared with the constant 0x924465cf…
  for:
  - action
  - evidence-1
  - justification
  - what
- id: k2
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 7f0000000000000000000000003eb5ba7f608609cdc9375c8f8f93861af0b69b1b81168214
  says: the recovered address is compared with the constant 0x3eb5ba7f…
  for:
  - action
  - evidence-1
  - justification
  - what
- id: k3
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 7f0000000000000000000000009d56e8efd23dc2e554766842fff09d7c50e0b2581614
  says: the recovered address is compared with the constant 0x9d56e8ef…
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 7f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: a match returns the ERC-1271 magic value
  for:
  - what
- id: noproxy
  selector: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: eoa1
  code: '0x924465cf8cfc56b56539a5c59f2a85bfd64adb93'
  is: empty
  says: the first key is a plain account
  for:
  - evidence-2
  - what
- id: eoa2
  code: '0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b'
  is: empty
  says: the second key is a plain account
  for:
  - evidence-2
  - what
- id: eoa3
  code: '0x9d56e8efd23dc2e554766842fff09d7c50e0b258'
  is: empty
  says: the third key is a plain account
  for:
  - evidence-2
  - what
- id: n1
  nonce: '0x924465cf8cfc56b56539a5c59f2a85bfd64adb93'
  min: 28000
  says: the first key has sent over 28,000 transactions
  for:
  - evidence-2
- id: n2
  nonce: '0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b'
  min: 28000
  says: the second key has sent over 28,000 transactions
  for:
  - evidence-2
- id: n3
  nonce: '0x9d56e8efd23dc2e554766842fff09d7c50e0b258'
  min: 28000
  says: the third key has sent over 28,000 transactions
  for:
  - evidence-2
- id: sel-direct
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 633d006abd
  says: selector 0x3d006abd is dispatched
  for:
  - action
  - justification
  - what
- id: gate-k1
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 479573ffffffffffffffffffffffffffffffffffffffff807f000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb93163314159081613a3a575b81613a0d57
  says: the batch body compares CALLER with key 0x9244…db93 and branches to compare it with the other two keys
  for:
  - action
  - justification
  - what
- id: gate-k2k3
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 337f0000000000000000000000003eb5ba7f608609cdc9375c8f8f93861af0b69b1b82161415915061390756
  says: the same gate compares CALLER with key 0x3eb5…9b1b and (at 0x3a10) with 0x9d56…b258; a caller that is none of the three reverts
  for:
  - action
  - justification
  - what
- id: direct-call
  bytecode: '0xeaee70906c32762985b393730b6c7167e52fb58c'
  has: 37810185815203925af16139aa6137a4565b5015611bd657
  says: the batch copies each call's data from calldata and makes a CALL from the contract with all gas, reverting on failure
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-eaee7090, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot contract: isValidSignature answers yes only when ecrecover returns one of three keys
    fixed in the code (0x9244…, 0x3eb5…, 0x9d56…; no code, over 28,000 transactions each); no storage, proxy or
    upgrade. Moved signer-upgrade-only MEDIUM -> fixed-signer INFORMATIONAL PQ-17 (migration notice: the answer
    fails only once all three keys move to code; the contract holds no ETH). The keys also call some functions directly,
    which stay to the operator (the lead''s ruling for this lane''s bot rows keeps these PQ-17). The author corrected
    the old note, which named one key. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (0x2684) compares the ecrecover result with exactly the three PUSH32 keys named; all three EOAs with 28k+ nonces; no upgrade or storage"
  claims: "665f7bbfa3e70a00c18d17eeeacfa5f9df7ce5c0532382531af5810d2dab211d"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature matches ecrecover against three PUSH32 keys (EOAs); 0x3d006abd gates CALLER on the same three keys and CALLs listed targets; balance 0 at block"
  claims: "74c33513ee81ebd4de1150b5459a34d7d146cb38de130db6523b9ecb6326c934"
related: []
---

## What happens

This contract accepts a signature when ECDSA recovers one of three addresses fixed in its code. If one of those accounts takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Each key still moves funds by calling 0x3d006abd directly. It holds no ETH.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xeaee70906c32762985b393730b6c7167e52fb58c#code) recovers the signer with ecrecover and compares it with three constant addresses.
- [The three keys](https://etherscan.io/address/0x924465cf8cfc56b56539a5c59f2a85bfd64adb93) are plain accounts with no code and over 28,000 transactions each at the block.

## Reviewer notes

### Mechanism

Unverified bytecode. Selector 0x1626ba7e jumps to 0x2684. If the caller is 0x111111125421ca6dc452d289314280a0f8842a65 the hash is rewrapped with the contract's own address; then 0x3f70 calls the ecrecover precompile with all gas (60015afa). The result is compared with 0x924465cf..., 0x3eb5ba7f... and 0x9d56e8ef..., all PUSH32 constants; a match returns 0x1626ba7e, otherwise 0xffffffff. The contract has no SSTORE or SLOAD opcode, no DELEGATECALL and no upgrade selector, so the keys cannot change. 0x3d006abd (body at 0x1de9, jumping to 0x38bd) reverts unless CALLER is one of the same three keys, then CALLs each listed target with its calldata and all gas, so any key moves or approves what the contract holds directly. Every other function starts with a CALLER check against the same three constants; 0x20969d07 sends the whole ETH balance to the caller (5f80808047335af1).

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: the only STATICCALLs go to the ecrecover precompile and to fixed token or router addresses, none to the recovered signer.
- Ruled out: a gas fault: the recovery forwards all gas (GAS before STATICCALL), so the higher price breaks nothing by itself.
- Ruled out: loss of funds: the three keys still call every function directly, which needs no signature, and the contract holds nothing at the block.
- Ruled out: fixed-signer (PQ-17): each key keeps a direct path for the same act (0x3d006abd moves or approves the contract's tokens, gated by the same three keys), so only the signed shortcut is lost (PQ-19).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
