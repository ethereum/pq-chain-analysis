---
id: contract-3b250290-fixed-signer
format: 2
title: Proxy account's owner key cannot be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key 0x46b6b618 moves its account to real code; the account then loses every
  way out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b250290626f152a892812abf51f156198e6a359'
  code: decompiled
  code_url: code/0xd4f17477aebc9f8e393d8d96723826b0cec35aa68e9f642e92971250dc433d46.sol
  proxy_of: '0x3beb7d7d121eb1bf9948ad89a1096e2b9dfeca31'
  copies: 5
  family: 29352590df92151390ce5198e7e6976b
  upgradeable: 'no'
  admin: '0x46b6b6188dbe5a1245666ebe71cb6d0cabfb8911'
value:
  usd: 2101
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Holder of 0x46b6b618: move the 400 UNI and the ETH out with a signed call before moving that account to
  real code.'
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x3b250290626f152a892812abf51f156198e6a359'
  has: 733beb7d7d121eb1bf9948ad89a1096e2b9dfeca315af4
  says: the account is a minimal proxy fixed to one implementation
  for:
  - evidence-1
  - what
- id: owner
  call: '0x3b250290626f152a892812abf51f156198e6a359'
  fn: owner()(address)
  is: '0x46b6b6188dbe5a1245666ebe71cb6d0cabfb8911'
  says: the stored signer
  for:
  - action
  - justification
  - what
  - whose
- id: slot1
  storage: '0x3b250290626f152a892812abf51f156198e6a359'
  slot: '0x1'
  is: '0x00000000000000000000000046b6b6188dbe5a1245666ebe71cb6d0cabfb8911'
  says: signer in slot 1
  for:
  - what
- id: setonce
  call: '0x3b250290626f152a892812abf51f156198e6a359'
  data: '0x19ab453c00000000000000000000000046b6b6188dbe5a1245666ebe71cb6d0cabfb8911'
  from: '0x46b6b6188dbe5a1245666ebe71cb6d0cabfb8911'
  reverts_with: Signer is already set
  says: init cannot set the signer again
  for:
  - justification
  - what
- id: fwd
  bytecode: '0x3beb7d7d121eb1bf9948ad89a1096e2b9dfeca31'
  has: 466f7277617264696e672063616c6c206661696c65642e
  says: the implementation forwards calls ('Forwarding call failed.')
  for:
  - action
  - evidence-1
  - what
- id: deploy
  selector: '0x3beb7d7d121eb1bf9948ad89a1096e2b9dfeca31'
  fn: deployContract(bytes,bytes,address,bytes)
  says: signed CREATE2 deployment entry
  for:
  - what
- id: auth
  bytecode: '0x3beb7d7d121eb1bf9948ad89a1096e2b9dfeca31'
  has: 4f776e6572206f662070726f7879206163636f756e74206d75737420617574
  says: '''Owner of proxy account must auth(orise)'': the owner''s signature gates the account'
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x3beb7d7d121eb1bf9948ad89a1096e2b9dfeca31'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: ECDSA over an eth_sign hash
  for:
  - what
- id: direct
  call: '0x3b250290626f152a892812abf51f156198e6a359'
  data: '0x45a50ea200000000000000000000000046b6b6188dbe5a1245666ebe71cb6d0cabfb89110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x46b6b6188dbe5a1245666ebe71cb6d0cabfb8911'
  reverts: true
  says: the signer's own direct call without a signature is refused
  for:
  - what
- id: no1271
  bytecode: '0x3beb7d7d121eb1bf9948ad89a1096e2b9dfeca31'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: eoa
  code: '0x46b6b6188dbe5a1245666ebe71cb6d0cabfb8911'
  is: empty
  says: the signer has no code
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b250290626f152a892812abf51f156198e6a359'
  is: '10094856152589437'
  says: 0.0101 ETH held
  for:
  - action
  - what
  - whose
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b250290626f152a892812abf51f156198e6a359'
  is: '400000000000000000000'
  says: 400 UNI held
  for:
  - action
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-3b250290, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified proxy account: forwardCall and deployContract, its only value-moving entry points,
    need the owner key''s ECDSA signature (stored once at init, never replaceable); the owner''s own direct call
    reverts; no other admin. The 400 UNI and 0.01 ETH lock if that key takes real code: funds-locked. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses and can send itself: forward (0x45a50ea2, code/0xd4f17477aebc9f8e393d8d96723826b0cec35aa68e9f642e92971250dc433d46.sol:39) takes the target, value, data and the owner's eth_sign signature from any caller; the owner's wallet vouches in its own code and then calls forward in the same transaction; the signer is set once (:27-30)."
related: []
---

## What happens

This proxy account holds 400 UNI and 0.01 ETH, and forwards calls and deploys contracts only on an ECDSA signature of its owner key 0x46b6b618. It was set once, cannot be replaced, and the owner has no direct call. If the key takes real code the holdings lock; an EIP-7702 delegation keeps working.

## Evidence

- [The account](https://etherscan.io/address/0x3b250290626f152a892812abf51f156198e6a359#code) is a clone of fixed code that requires the owner's signature to forward calls.

## Reviewer notes

### Mechanism

The 45-byte clone delegatecalls 0x3beb7d7d121eb1bf9948ad89a1096e2b9dfeca31. Its dispatcher has init 0x19ab453c (sets slot 1 once, 'Signer is already set'), owner 0x8da5cb5b, forward 0x45a50ea2, verifySig 0x53937279, deployContract 0x95b52456 (CREATE2), a nonce map 0xb8d1fbf0 and chainid. Forward and deploy recover an eth_sign signature and require it to equal the owner in slot 1; 2020 recoveries returned 0x46b6b618. A linear disassembly of the implementation shows no CALLER opcode, so the owner has no direct path; only the signed forward moves assets.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a key setter: init reverts 'Signer is already set'; no other entry writes slot 1 per the decompile.
- Ruled out: an ERC-1271 path: no 0x1626ba7e.
- Ruled out: a direct owner path: no CALLER opcode in the implementation; an unsigned forward from the owner reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
