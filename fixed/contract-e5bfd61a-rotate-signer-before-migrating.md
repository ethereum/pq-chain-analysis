---
id: contract-e5bfd61a-rotate-signer-before-migrating
format: 2
title: Rotate the box backend signer before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Two settle functions trust one stored key; if its account takes real code recovery fails until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  code: bytecode
  code_url: https://etherscan.io/address/0xe5bfd61acdf778451d35b8f931309b0a46f6df54#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa00813ec2f91644e3486e48d26e8ef57236233a'
value:
  usd: 73
  whose: operator
  basis: held
activity:
  txs_90d: 230
impact: liveness
action: Replace the backend signer through setBackendSigner before that key's account takes real code.
evidence_level: bytecode
checks:
- id: signer-code
  code: '0xc17c231e3ee3fe641b9760fa1cf5a3062de34424'
  is: empty
  says: the backend signer has no code at the block
  for:
  - evidence-1
  - what
- id: signer-nonce
  nonce: '0xc17c231e3ee3fe641b9760fa1cf5a3062de34424'
  is: 79
  says: the backend signer key has sent 79 transactions, so it is live
  for:
  - notes
- id: signer-slot
  storage: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  slot: '0x06'
  is: '0x000000000000000000000000c17c231e3ee3fe641b9760fa1cf5a3062de34424'
  says: storage slot 6 holds the backend signer address
  for:
  - evidence-2
  - what
- id: signer-getter
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: backendSigner()(address)
  is: '0xc17c231e3ee3fe641b9760fa1cf5a3062de34424'
  says: backendSigner() returns the address in slot 6
  for:
  - evidence-2
- id: owner
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: owner()(address)
  is: '0xaa00813ec2f91644e3486e48d26e8ef57236233a'
  says: the owner that can replace the signer
  for:
  - evidence-3
- id: owner-live
  nonce: '0xaa00813ec2f91644e3486e48d26e8ef57236233a'
  is: 189
  says: the owner has sent 189 transactions, so it can act
  for:
  - action
- id: setter
  selector: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: setBackendSigner(address)
  says: the contract has a function that replaces the stored signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-guard
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: setBackendSigner(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: only the owner can replace the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: settle-tx
  tx: '0x0e3dd8ae6a9ec527f551bf5fa8da80c64e233ebf6e544516ebbf2ca3002ea4ec'
  to: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  ok: true
  says: the backend signer's settle call succeeded at block 26,353,588
  for:
  - evidence-1
- id: settle-call
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  data: '0xdc89ea62000000000000000000000000000000000000000000000000000000000000004b0000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000006aed5fdb00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041552b8bdcb61f4c7c5359fe541173d1533b9a4828bc226ec3794e10a788f4c8ba6060347dc86a358d31d79c700bc5dc27c7ae8adfcb1da2f92945d8d5a75baa8b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc17c231e3ee3fe641b9760fa1cf5a3062de34424'
  at: 26353587
  is: 0x
  says: the settle call passes the signature check one block before the real one
  for:
  - justification
  - what
- id: settle-bad
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  data: '0xdc89ea62000000000000000000000000000000000000000000000000000000000000004b0000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000006aed5fdb00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041552b8bdcb61f4c7c5359fe541173d1533b9a4828bc226ec3794e10a788f4c8ba6060347dc86a358d31d79c700bc5dc27c7ae8adfcb1da2f92945d8d5a75baa8b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc17c231e3ee3fe641b9760fa1cf5a3062de34424'
  at: 26353587
  reverts_with: '0x8baa579f'
  says: a signature that recovers another address is refused
  for:
  - what
- id: settle2-bad
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  data: '0xb686f4a7000000000000000000000000000000000000000000000000000000000000004b000000000000000000000000000000000000000000000000000000006aed5fdb000000000000000000000000000000000000000000000000000000006aed5fdb00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  at: 26353587
  override:
    '0xe5bfd61acdf778451d35b8f931309b0a46f6df54':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: the second signed function also refuses a signature that is not the stored signer's
  for:
  - what
- id: caller-guard
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  data: '0xdc89ea62000000000000000000000000000000000000000000000000000000000000004b0000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000006aed5fdb00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041552b8bdcb61f4c7c5359fe541173d1533b9a4828bc226ec3794e10a788f4c8ba6060347dc86a358d31d79c700bc5dc27c7ae8adfcb1da2f92945d8d5a75baa8b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  at: 26353587
  reverts_with: '0x6bbaa1c1'
  says: a caller other than the stored signer is refused
  for:
  - what
- id: slot-compare
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  data: '0xdc89ea62000000000000000000000000000000000000000000000000000000000000004b0000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000006aed5fdb00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041552b8bdcb61f4c7c5359fe541173d1533b9a4828bc226ec3794e10a788f4c8ba6060347dc86a358d31d79c700bc5dc27c7ae8adfcb1da2f92945d8d5a75baa8b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  at: 26353587
  override:
    '0xe5bfd61acdf778451d35b8f931309b0a46f6df54':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: the recovered address is compared with slot 6
  for:
  - evidence-2
- id: ecrecover
  bytecode: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  has: 6001878285856040515f8152602001604052604051
  says: the code calls the ecrecover precompile at 0x01
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  has: 1626ba7e
  absent: true
  says: the code has no final ERC-1271 check
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 check
  for:
  - notes
- id: box-after
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: boxes(uint256)(address,uint8,uint256,uint256,uint256,uint8,uint256,uint256)
  args:
  - 75
  at: 26353588
  is:
  - '0x7ad54f1c106bb7425cffc8051657d4d4d7a98102'
  - 1
  - 800000000000000
  - 1793941343
  - 1793941535
  - 2
  - 112
  - 160000000000000
  says: after the settle call box 75 has status 1, trait 2 and a 0.00016 ETH cashback
  for:
  - evidence-1
  - what
- id: open-price
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: openBox(uint8)
  args:
  - 1
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x788a686f'
  says: opening a box without paying its price is refused
  for:
  - what
- id: withdraw-guard
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: withdraw(uint256)
  args:
  - 1
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe506ea29'
  says: only the owner or the backend signer can withdraw the ETH
  for:
  - whose
- id: withdraw-owner
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: withdraw(uint256)()
  args:
  - 1
  from: '0xaa00813ec2f91644e3486e48d26e8ef57236233a'
  is: 0x
  says: the owner can withdraw the contract's ETH
  for:
  - whose
- id: setter-write
  bytecode: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  has: 8160065f6101000a81548173
  says: setBackendSigner stores the new address in slot 6
  for:
  - action
- id: setter-owner
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  fn: setBackendSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xaa00813ec2f91644e3486e48d26e8ef57236233a'
  is: 0x
  says: the owner's setBackendSigner call succeeds at the block
  for:
  - action
- id: cashback
  call: '0xe5bfd61acdf778451d35b8f931309b0a46f6df54'
  from: '0x7ad54f1c106bb7425cffc8051657d4d4d7a98102'
  reverts_with: '0x827cec84'
  says: the box owner cannot claim cashback for box 75 at the block
  data: '0xe80f117b000000000000000000000000000000000000000000000000000000000000004b'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5bfd61a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3/action/what-3: the card''s `setter` check is only the selector 0x36f95670, so nothing
    it cites shows setBackendSigner writes slot 6 or that the owner''s call works; add a bytecode check of the store
    (has 8160065f6101000a81548173ffffffffffffffffffffffffffffffffffffffff02191690) and a call from the owner (setBackendSigner(0x1111...)
    returns 0x; from the signer it reverts OwnableUnauthorizedAccount).; what-2/evidence-2: only the first settle
    function (0xdc89ea62) is shown comparing the rec (the card was edited after this answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL, a candidate from unverified code: the contract sells boxes and settles them
    through a backend key stored in slot 6 (0xc17c231e3ee3fe641b9760fa1cf5a3062de34424, no code, nonce 79). Two
    settle selectors, 0xdc89ea62 and 0xb686f4a7, recover the caller''s ECDSA signature and compare it with that
    slot; a non-signer signature reverts 0x8baa579f, and with slot 6 overridden the real signer''s call also reverts,
    so the comparison is with slot 6. The path is live: the backend signer''s own transaction 0x0e3dd8ae settled
    box 75 at block 26,353,588. setBackendSigner (0x36f95670) stores the new address in slot 6 and is owner-only:
    the owner 0xaa00813ec2f91644e3486e48d26e8ef57236233a (a live 7702-delegated EOA, nonce 189) succeeds, a stranger
    reverts 0x118cdaa7. The ETH is the operator''s at the block: the owner can withdraw and no cashback claim for
    box 75 succeeds. The refuter disagreed on three points and I resolved them: the box tuple had been mislabelled
    (box 75 is status 1, trait 2, cashback 0.00016 ETH, not status 2 trait 112), so the check now says what it reads;
    the setter now has a bytecode store check and an owner-call check; and the cashback check now shows the box
    owner''s own claim reverting 0x827cec84, which supports the operator-only reading. The second selector''s passing
    call could not be reproduced without its signature, so the card rests on its refusing call and the slot-6 override,
    which is what the sentence claims.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: slot 6 holds 0xc17c231e (no code, nonce 79), both settle selectors recover with ecrecover and compare with slot 6 (a non-signer reverts 0x8baa579f, and overriding slot 6 makes the real signer's call revert), the signer's own transaction settled box 75 at block 26,353,588, and setBackendSigner writes slot 6 and only the owner can call it."
  claims: "f0f5d163f2fd4ac211e2aa9e34325c9c448b9cfae6ac9c19d3a8bbc2a01d7739"
related: []
---

## What happens

The contract sells boxes and settles them through a backend key. Two functions accept only that key's call and its ECDSA signature, recovered and compared with the stored key. If the key's account takes real code, recovery returns nothing and both revert until the owner installs a new key.

## Evidence

- The [transaction](https://etherscan.io/tx/0x0e3dd8ae6a9ec527f551bf5fa8da80c64e233ebf6e544516ebbf2ca3002ea4ec) from the backend signer at block 26,353,588 settled box 75 and succeeded.
- The [code](https://etherscan.io/address/0xe5bfd61acdf778451d35b8f931309b0a46f6df54#code) recovers the signature with ecrecover and compares it with storage slot 6, the backend signer.
- [setBackendSigner](https://etherscan.io/address/0xe5bfd61acdf778451d35b8f931309b0a46f6df54#code) writes that slot and reverts for any caller but the owner.

## Reviewer notes

### Mechanism

Slot 6 holds the backend signer. backendSigner() (0x65d65e86) returns it; setBackendSigner(address) (0x36f95670) writes it after _checkOwner (revert 0x118cdaa7) and rejects the zero address. Two external functions, 0xdc89ea62 and 0xb686f4a7, read a box from the mapping at slot 2, require msg.sender == slot 6 (revert 0x6bbaa1c1), build an EIP-712 digest over the arguments, address(this) and chainid, and call the internal helper at 0x269f: it reads the 65-byte signature, STATICCALLs 0x01 with all gas and compares the recovered address with slot 6 (revert 0x8baa579f). 0xdc89ea62 sets status 2, the trait id, a cashback of 20% of the price (cashbackBps 2000) and an expiry 180 seconds after the settle; 0xb686f4a7 sets status 5 and clears trait, cashback and expiry. At block 26,353,588 the signer's call to 0xdc89ea62 settled box 75 (trait 112, cashback 0.00016 ETH).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: selectors 0x1626ba7e and 0x20c13b0b are absent from the 13,721-byte code, and the only call of the recovery shape is the STATICCALL to 0x01.
- Ruled out: a sender-gas-limits issue: the dossier's replay of the same transaction succeeds under the change (gas 113,273 today, 113,473 under EIP-8151, against a limit of 114,305) and the signer has no code, so nothing fails at activation; the row's replay does not decide this card.
- Ruled out: a closed path: the signer is still in slot 6 at the block, the owner is live (nonce 189) and the settle call succeeded at block 26,353,588, 85,411 blocks before the pinned block.
- Ruled out: a proxy or an unused implementation: the tool reads no proxy_of, the address runs 13,721 bytes of its own code, and 230 transactions called it in the 90 days before the block.
- Ruled out: another writer of a box's trait, cashback or expiry: only the two signed functions store those fields.
- Ruled out: a PQ-15 recheck by another party: the signer is the caller, and its signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
