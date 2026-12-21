---
id: contract-852ab534-rotate-signer-before-migrating
format: 2
title: Avatar crafting stops if its signing keys move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner or minter key moves to real code, and the owner can replace both
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  code: bytecode
  code_url: https://etherscan.io/address/0x852ab534c93bb308553bc5e960ea8916a89a9955#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3e7f66bf53603d65223caccd483291dbcc4fd1f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 501
impact: liveness
action: Replace the minter with setMinterAddress, and the owner with transferOwnership, before moving either key's
  account to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 612725611b22565b73ffffffffffffffffffffffffffffffffffffffff16148061279457508073ffffffffffffffffffffffffffffffffffffffff16600960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614
  says: the signature helper accepts the recovered address when it equals owner() (slot 0) or the address in slot
    9
  for:
  - evidence-1
  - justification
  - what
- id: craft-sel
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 632142a6e31461035557
  says: selector 0x2142a6e3 (craft) is dispatched
  for:
  - evidence-3
  - what
- id: uncraft-sel
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 632ba3b50c146103f057
  says: selector 0x2ba3b50c (burn and return the avatars) is dispatched
  for:
  - what
- id: craft-sig
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 5b610be784826126e6565b610c26576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610c1d9061475656
  says: craft calls the signature helper and reverts with the 'Invalid signature.' message when it fails
  for:
  - evidence-1
  - what
- id: uncraft-sig
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 336126b3565b905061124484826126e6565b611283576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161127a9061
  says: the burn path hashes the caller and calls the same signature helper, reverting when it fails
  for:
  - evidence-1
  - what
- id: invalid
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 496e76616c6964207369676e61747572652e
  says: the revert message 'Invalid signature.' is in the code
  for:
  - what
- id: craft-xfer
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 6342842e0e33308460405184
  says: craft calls safeTransferFrom(caller, this, id) on the avatar token
  for:
  - what
  - whose
- id: uncraft-xfer
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 6342842e0e3033846040518463
  says: the burn path calls safeTransferFrom(this, caller, id) on the avatar token
  for:
  - what
  - whose
- id: avatar
  storage: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  slot: 17
  is: '0x8a1bbef259b00ced668a8c69e50d92619c672176'
  says: the avatar token the contract moves is the Habbo Avatars contract
  for:
  - what
  - whose
- id: held
  call: '0x8a1bbef259b00ced668a8c69e50d92619c672176'
  fn: balanceOf(address)(uint256)
  args:
  - '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  is: 4541
  says: the contract holds 4,541 Habbo Avatars
  for:
  - what
  - whose
- id: minter
  storage: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  slot: 9
  is: '0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0'
  says: the minter key in slot 9
  for:
  - evidence-1
  - evidence-2
- id: minter-code
  code: '0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0'
  is: empty
  says: the minter account has no code
  for:
  - evidence-2
- id: owner
  call: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  fn: owner()(address)
  is: '0xe3e7f66bf53603d65223caccd483291dbcc4fd1f'
  says: the owner
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xe3e7f66bf53603d65223caccd483291dbcc4fd1f'
  is: 394
  says: the owner has sent 394 transactions
  for:
  - justification
- id: setter
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 5b611d656124a4565b73ffffffffffffffffffffffffffffffffffffffff16611d83611b22565b73ffffffffffffffffffffffffffffffffffffffff1614611dd9576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401611dd090614370565b60405180910390fd5b80600960006101000a8154
  says: setMinterAddress requires the caller to be the owner, then writes slot 9
  for:
  - action
  - evidence-2
  - justification
- id: set-owner
  call: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  from: '0xe3e7f66bf53603d65223caccd483291dbcc4fd1f'
  says: setMinterAddress (0xa3106b95) succeeds when the owner calls it
  data: '0xa3106b95000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  for:
  - action
  - evidence-2
  - justification
- id: set-other
  call: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  fn: setMinterAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else, the minter included, is refused
  for:
  - evidence-2
  - justification
- id: transfer
  selector: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  fn: transferOwnership(address)
  says: transferOwnership exists to replace the owner
  for:
  - action
  - justification
- id: no1271
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: no1271-legacy
  bytecode: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: craft-tx
  tx: '0x0e3b43ccf90c6e3475e80a02651af34f5e90f54120e4d49b570c614eb753301e'
  to: '0x852ab534c93bb308553bc5e960ea8916a89a9955'
  ok: true
  says: a craft transaction to this address succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-852ab534, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Crafted Avatars (unverified, holds 4,541 users'' Habbo Avatars) accepts crafting and burn signatures
    only from owner() or the minter key in slot 9; the owner, a live codeless account, can replace the minter (setMinterAddress)
    or transfer ownership before migrating. INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show craft (0x0af7) and burn (0x1196, helper call at 0x1233) require recovered == owner() or slot 9; onlyOwner setMinterAddress and transferOwnership allow rotation"
  claims: "3b77ebd22b7192fedc45024b0b18f0b37ef74a653eda01aaf84e14df15ff0972"
related: []
---

## What happens

Users deposit Habbo Avatars here to craft a new avatar and get them back by burning it; it holds 4,541. Both steps need an ECDSA signature from the owner's key or a stored minter key, which stops counting once that account takes real code. An EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x852ab534c93bb308553bc5e960ea8916a89a9955#code) accepts a recovered signer only when it equals the owner or the minter address in storage.
- The [owner](https://etherscan.io/address/0xe3e7f66bf53603d65223caccd483291dbcc4fd1f) can set a new minter with setMinterAddress; the current [minter](https://etherscan.io/address/0x1d1c83bc7130ac927ebea2c73bbe723ab2e3dfc0) has no code.
- Crafting is in use: this [craft transaction](https://etherscan.io/tx/0x0e3b43ccf90c6e3475e80a02651af34f5e90f54120e4d49b570c614eb753301e) succeeded.

## Reviewer notes

### Mechanism

Unverified ERC-721 'Crafted Avatars' (CRAFTEDHABBO). craft (selector 0x2142a6e3, dispatched to 0x0af7) hashes the caller with its arguments (0x26b3), checks the craft cap (slot 0x12 below slot 0x0b), then calls the signature helper at 0x26e6 and reverts 'Invalid signature.' when it returns false; it then pulls each Habbo Avatar from the caller with safeTransferFrom(caller, this, id) on the token in slot 0x11. The burn path (0x2ba3b50c, at 0x1196) makes the same signature check, burns the crafted token and returns each underlying avatar this contract owns with safeTransferFrom(this, caller, id). The helper (0x26e6) applies the Ethereum signed-message prefix, recovers with ECDSA (ecrecover through a STATICCALL that forwards all gas, 0x32af), and returns recovered == owner() (slot 0) || recovered == slot 9. setMinterAddress (0xa3106b95, at 0x1d5d) is onlyOwner and writes slot 9; transferOwnership (0xf2fde38b) replaces the owner. The owner's setters are direct calls checked by msg.sender, so the owner can still rotate after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the bytecode.
- Ruled out: a fixed gas amount on the recovery: the ecrecover STATICCALL takes GAS (all remaining gas), so nothing breaks at activation by itself.
- Ruled out: a key nobody can replace: the owner is an account with no code and 394 transactions at the block, and setMinterAddress succeeds when called from it.
- Ruled out: a closed path: totalSupply is 2,291 crafted avatars, the craft cap in slot 0x0b is 999,999,999, and a craft transaction succeeded at block 26,356,093.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
