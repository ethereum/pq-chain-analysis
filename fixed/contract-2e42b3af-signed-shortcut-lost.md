---
id: contract-2e42b3af-signed-shortcut-lost
format: 2
title: ETH claim signer key loses signed claims if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if key 0xd59ceaa6 takes real code; as owner it still credits claims directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  code: decompiled
  code_url: code/0x758beddaa1ae2b764f11bcc9593ba1a86e6f1f56650f8c3c48dfe554de220322.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xd59ceaa667cea4cd742dd634892283d09eac99be'
value:
  usd: 13878
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holder of 0xd59ceaa6: once on real code, credit claims with owner batch call 0x71ebd8f9.'
evidence_level: bytecode
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  is: '7690295577700000000'
  says: the contract holds 7.69 ETH
  for:
  - what
  - whose
- id: signer
  storage: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  slot: '0x5'
  is: '0x000000000000000000000000d59ceaa667cea4cd742dd634892283d09eac99be'
  says: the signer is 0xd59ceaa6
  for:
  - justification
  - what
- id: owner
  storage: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  slot: '0x0'
  is: '0x000000000000000000000000d59ceaa667cea4cd742dd634892283d09eac99be'
  says: the owner is the same key 0xd59ceaa6
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownernonce
  nonce: '0xd59ceaa667cea4cd742dd634892283d09eac99be'
  min: 80
  says: the owner key is a live EOA
  for:
  - notes
- id: nosetter
  bytecode: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  has: '6005'
  says: slot 5 is read; no function writes it (runtime SSTOREs target slots 0, 1, 4 and mappings)
  for:
  - justification
  - what
- id: badsig
  call: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  data: '0x4c7a85540000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'checkSign: invalid signature'
  says: a claim whose signature does not recover the signer is refused
  for:
  - evidence-1
  - what
- id: ownerbatch
  call: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  data: '0x71ebd8f9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Ownable: caller is not the owner'
  says: 0x71ebd8f9 is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: batchopen
  call: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  data: '0x71ebd8f9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd59ceaa667cea4cd742dd634892283d09eac99be'
  is: 0x
  says: the owner's direct call of 0x71ebd8f9 with an address and amount list succeeds, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: daoonly
  call: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: caller is not the daoAdr
  says: withdraw is for the dao address alone
  for:
  - what
  - whose
- id: setdao
  call: '0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3'
  fn: setDaoAdr(address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  from: '0xd59ceaa667cea4cd742dd634892283d09eac99be'
  is: 0x
  says: the owner sets the dao address directly
  for:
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
- who: r-2e42b3af, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified claims contract (7.69 ETH, the operator''s): signed claims need fixed signer 0xd59ceaa6,
    which is also the owner; the owner credits a claim by direct call 0x71ebd8f9 (writes the claimable balance and
    claimed flag; the refuter ran it locally) and the holder collects with 0x7f6664f9, unsigned; the owner withdraws
    through a dao address it sets. A key with real code loses only the signed shortcut: liveness. Moved to signed-shortcut-lost,
    PQ-19, INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

This contract holds 7.69 ETH; users claim a share with a signature from 0xd59ceaa6, a signer fixed at deployment with no setter. If 0xd59ceaa6 takes real code its signatures stop counting (an EIP-7702 delegation keeps working); as owner it can still credit claims and withdraw directly.

## Evidence

- [Bytecode](https://etherscan.io/address/0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3#code): the signed claim 0x4c7a8554 rejects a bad signature with "checkSign: invalid signature".
- [Bytecode](https://etherscan.io/address/0x2e42b3af52f6ffaff822e48411a7d7b7dbac38d3#code): owner-only 0x71ebd8f9 takes address and amount lists and runs for the owner 0xd59ceaa6.

## Reviewer notes

### Mechanism

Storage slot 5 holds the signer (getter 0x437a0de9 returns 0xd59ceaa6); no SSTORE in the runtime writes slot 5 (address writes go to slot 0, owner, and slot 4, daoAdr), so it is fixed. 0x4c7a8554(address,uint256,bytes) recovers the signature (STATICCALL to the precompile with all gas), compares it with slot 5, marks the caller claimed and credits a balance; claim3 (0x7f6664f9) pays a credited balance with no signature. 0x71ebd8f9(address[],uint256[]) is owner-only; on a local fork at block 26,438,999 the owner's call set balance 12345 and claimRecord true for a test address. withdraw (0x2e1a7d4d) lets daoAdr take any amount up to the balance; daoAdr is unset at the block and setDaoAdr is owner-only. Owner and signer are the same EOA (nonce 80).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery STATICCALL forwards GAS (offset 4039).
- Ruled out: funds locked: the owner sets daoAdr to any address and withdraws the whole balance without a signature; the withdraw is a 2,300-gas transfer to that chosen address, not to the key holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
