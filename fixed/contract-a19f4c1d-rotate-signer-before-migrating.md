---
id: contract-a19f4c1d-rotate-signer-before-migrating
format: 2
title: Signed position actions stop if a stored signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a stored signer's account takes real code, and both stored keys can be replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  code: bytecode
  code_url: https://etherscan.io/address/0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae2c451167ecbf4bc994c305968c1af175f59a3e'
value:
  usd: 125
  basis: held
activity:
  txs_90d: 509
impact: liveness
action: Replace the admin signer with setAdminSigner before the owner's account, which holds that key, moves to
  real code.
evidence_level: bytecode
checks:
- id: cmp-key
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 5b6001600160a01b038716600052600760205260406000206080516000526020526001600160a01b038060406000205416911603610ab2
  says: the signed position path reverts unless the recovered address equals the key registered in slot 7 for the
    position
  for:
  - evidence-2
  - justification
  - what
- id: cmp-admin
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 5b8060025460081c16911603613a2557
  says: the registration path reverts with InvalidSignature unless the recovered address equals the admin signer
    stored in slot 2
  for:
  - evidence-2
  - justification
  - what
- id: eth-signed
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the registration signature is an Ethereum signed message
  for:
  - what
- id: no-1271
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: clear-key
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 5b336000526007815260406000208260005281526001600160a01b0360406000205416908115610e0e573360005260078152604060002083600052815260406000206001600160a01b03198154169055
  says: selector 0x610a7444 lets the caller clear the key registered for its own key id
  for:
  - justification
  - what
- id: setter-sel
  selector: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  fn: setAdminSigner(address)
  says: the code has setAdminSigner
  for:
  - action
  - evidence-3
  - justification
- id: setter-body
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 6131af61336f565b6131b76136af565b6001600160a01b038082169182156106405774ffffffffffffffffffffffffffffffffffffffff006002549160081b167fffffffffffffffffffffff0000000000000000000000000000000000000000ff821617600255
  says: setAdminSigner runs the owner check, refuses the zero address and writes the new signer into slot 2
  for:
  - action
  - evidence-3
  - justification
  - what
- id: only-owner
  bytecode: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  has: 5b6001600160a01b036000541633036136c35756
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-3
- id: admin-signer
  call: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  fn: adminSigner()(address)
  is: '0xae2c451167ecbf4bc994c305968c1af175f59a3e'
  says: the admin signer at the block
  for:
  - action
  - evidence-3
- id: owner
  call: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  fn: owner()(address)
  is: '0xae2c451167ecbf4bc994c305968c1af175f59a3e'
  says: the owner, who can call setAdminSigner, is the same account
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0xae2c451167ecbf4bc994c305968c1af175f59a3e'
  is: empty
  says: 'the owner and admin signer has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: paused
  call: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: position
  call: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  data: '0x0016242001a1b0846e88770182cde2bbe7e7875b00000000000000000000000000000000'
  is: '0x0000000000000000000000006c30c5efeb0c2bbd783b0f3bbe4e2ccb87e018fe000000000000000000000000000000000000000000000000000000006aedb353000000000000000000000000000000000000000000000000000000000000000102f82f3d24c1a5f45fe497a0cf022054699a4af89744e618574ad3ddd3f472580000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000462d7b4000000000000000000000000000000000000000000000000000000000001795e000000000000000000000000000000000000000000000000000000000196248f000000000000000000000000000000000000000000000000000000000001795e00000000000000000000000000000000000000000000000000000000044e2e8100000000000000000000000000000000000000000000000000000000044e2e81000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the position the transaction acts on belongs to user 0x6c30...18fe under key id 0x02f8...7258
  for:
  - evidence-1
  - what
- id: registered
  call: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  data: '0xf6e1ec6e0000000000000000000000006c30c5efeb0c2bbd783b0f3bbe4e2ccb87e018fe02f82f3d24c1a5f45fe497a0cf022054699a4af89744e618574ad3ddd3f47258'
  is: '0x0000000000000000000000000aa3bdcaaacc7f9a42fae1ac1409e75d40e0a578'
  says: the key registered for that user and key id is 0x0aa3...a578
  for:
  - evidence-1
  - what
- id: key-code
  code: '0x0aa3bdcaaacc7f9a42fae1ac1409e75d40e0a578'
  is: empty
  says: 'the registered key has no code: an ECDSA key controls it'
  for:
  - evidence-1
- id: signed-tx
  tx: '0x46c9b144cb127530466ad61de7c55fd5b78da0c17e88b00f4177d65b2a6daf12'
  to: '0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733'
  ok: true
  says: a successful call of the signed position function (selector 0x99ef2f1b) for position 0x01a1b084...
  for:
  - evidence-1
- id: replay-8151
  replay: '0xee661a09b2bb2418cf3fd0df8bbd9474660c37b4755285630fa1889c2ff86ecf'
  run: eip8151
  ok: true
  says: a real signed position call still succeeds under EIP-8151 with nobody migrating
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a19f4c1d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract read from bytecode: signed position actions recover an EIP-712 signature
    and require the key registered for the position (slot 7); registering a key needs an eth_sign signature from
    the stored admin signer (slot 2). No ERC-1271 path, recovery forwards all gas. setAdminSigner is owner-only;
    owner and admin signer are the same account without code that has sent transactions; an account can clear its
    own registered key. A stored key whose account takes real code stops counting until replaced: PQ-17, INFORMATIONAL
    (was LOW). Fix: replace the admin signer before its account migrates. Candidate: bytecode evidence and one open
    question (who holds the per-position keys), so the action names only the admin signer. The dossier''s replay
    was not cited because the transaction also runs a 1inch swap with its own signature. The relayed withdrawal
    path, which compares the recovered address with the named user, is outside this card. Refuter agreed, no objection;
    no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp-key and cmp-admin jump to an InvalidSignature (0x8baa579f) revert on mismatch; no 1271 selectors; setAdminSigner is owner-only and the codeless owner is the admin signer"
  claims: "4487691b0d67dbf7d2e07e4b759f96e0bec0dc557926efc53b52941b0c2812ba"
related: []
---

## What happens

Signed actions on a user's position are checked with ECDSA against a key registered for it; registering a key needs a signature from a stored admin signer. If either key's account takes real code, those steps revert until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- In [a real transaction](https://etherscan.io/tx/0x46c9b144cb127530466ad61de7c55fd5b78da0c17e88b00f4177d65b2a6daf12), this contract acts on a position whose registered key is an account without code.
- The [code](https://etherscan.io/address/0xa19f4c1d4cae249b4a6cd903ad8584736bbfd733#code) compares recovered addresses with the stored keys and has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xae2c451167ecbf4bc994c305968c1af175f59a3e), an account without code, is also the admin signer and can replace it.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0x99ef2f1b (and 0xaa4c3836) loads a position from slot 3 by id, recovers an EIP-712 signature with ECDSA (OpenZeppelin tryRecover, all gas forwarded to the precompile) and requires it to equal slot7[position user][key id] (offset 0x1b1c), else it reverts. Slot 7 is written when an account is registered: the deposit paths (selectors 0xefd72cf2 and 0xecda57f4, internal 0x383e) and the owner-only selector 0x5e03a225 recover an eth_sign signature over (key id, key, chain id, this contract) and require it to equal the admin signer in slot 2 (offsets 0x397c and 0x28e7), then set slot7 and the flag in slot 5. A deposit for an already registered key id skips that signature. Selector 0x610a7444 lets the account itself (msg.sender) clear its registered key and flag, after which a new key can be registered. setAdminSigner (0x183bbe80) is onlyOwner (slot 0 == caller), refuses zero and writes slot 2. At block 26,438,999 the owner and the admin signer are both 0xae2c...9a3e, an account without code; the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a break with nobody migrating: the replay of 0xee661a09... under EIP-8151 alone succeeds, and the recovery forwards all gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: that the dossier's replay with code at 0x0aa3... is cited as evidence: its transaction also runs a 1inch swap whose own inner signature was not read, so the card rests on the bytecode instead.
- Ruled out: the relayed withdrawal path (selector 0xdb2c44d6) compares the recovered address with the user named in the call, not with a stored key; it is not part of this card.
- Ruled out: whitelisted relayers (setRelayer, whitelistedRelayers) are checked as the caller, not by signature.

### Questions

- Who holds the keys registered for positions (0x0aa3bdcaaacc7f9a42fae1ac1409e75d40e0a578 for user 0x6c30c5efeb0c2bbd783b0f3bbe4e2ccb87e018fe): the user, or the team's service? The action leaves them out until this is known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
