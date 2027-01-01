---
id: contract-b84638e5-rotate-signer-before-migrating
format: 2
title: Match operator key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the operator key's account takes real code; the owner, a live account, can set a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  code: bytecode
  code_url: https://etherscan.io/address/0xb84638e5d03ae68c5dc58408e05c001918a23fe9#code
  proxy_of: '0x18864afaf0d045c37feb6720234a6b3b08a66f8f'
  copies: 2
  family: 105309ef0099d5d4aacbd304db13992f
  upgradeable: 'yes'
  admin: '0x996213ed4099707059b8b5d7489fff23dac9770d'
value:
  usd: 23
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Set a new operator key with the owner's config function before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x18864afaf0d045c37feb6720234a6b3b08a66f8f'
  says: the proxy runs implementation 0x18864afa at the block
  for:
  - evidence-1
- id: recover
  bytecode: '0x18864afaf0d045c37feb6720234a6b3b08a66f8f'
  has: 60015afa15613681575f516001600160a01b03811615613cd4
  says: the recover helper calls the ecrecover precompile with all remaining gas and rejects a zero result
  for:
  - evidence-1
  - justification
  - what
- id: cmp-signer
  bytecode: '0x18864afaf0d045c37feb6720234a6b3b08a66f8f'
  has: 5b635cd5d23360e01b5f5260045ffd5b906108cf906131419336916128bc565b60035460081c6001600160a01b039081169116036131225756
  says: the recovered address is compared with the operator key in storage slot 3, and a mismatch reverts with 0x5cd5d233
  for:
  - evidence-1
  - justification
  - what
- id: sel-open
  bytecode: '0x18864afaf0d045c37feb6720234a6b3b08a66f8f'
  has: 63cb4480b5
  says: the dispatcher has the match-opening function 0xcb4480b5
  for:
  - what
- id: open-calls
  bytecode: '0x18864afaf0d045c37feb6720234a6b3b08a66f8f'
  has: 0161014082612880565b519020613131
  says: the match-opening function hashes its arguments and jumps to the operator signature check
  for:
  - what
- id: signer
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  fn: operatorSigner()(address)
  is: '0x54a600649c2906f7bb0d52e74818ce025afd9a30'
  says: the operator key is set
  for:
  - what
- id: signer-code
  code: '0x54a600649c2906f7bb0d52e74818ce025afd9a30'
  is: empty
  says: the operator key's account has no code
  for:
  - notes
- id: paused
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: owner
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  fn: owner()(address)
  is: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  says: the owner
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  min: 104
  says: the owner has sent transactions, so its key is live
  for:
  - justification
- id: setter-owner
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  from: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  data: '0x9dc81bd8000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000996213ed4099707059b8b5d7489fff23dac9770d0000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000997a2bce4c00000000000000000000000000000000000000000000000000000132f4579c9800000000000000000000000000000000000000000000000000000bfd8b6c1df00000000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000000384'
  is: 0x
  says: the owner can call the config function with a new operator key (0xbeef) and today's other settings, and
    it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x9dc81bd8000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000996213ed4099707059b8b5d7489fff23dac9770d0000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000997a2bce4c00000000000000000000000000000000000000000000000000000132f4579c9800000000000000000000000000000000000000000000000000000bfd8b6c1df00000000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000000000384'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as not the owner
  for:
  - action
  - evidence-2
  - what
- id: setter-writes
  bytecode: '0x18864afaf0d045c37feb6720234a6b3b08a66f8f'
  has: 60038054610100600160a81b03191660089290921b610100600160a81b0316919091179055
  says: the config path writes a new address into the operator key's bits of storage slot 3
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  is: 13000000000000000
  says: the contract holds 0.013 ETH
  for:
  - whose
- id: pool-free
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  fn: poolFree()(uint256)
  is: 13000000000000000
  says: all of it is the free prize pool
  for:
  - whose
- id: pool-owner
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  from: '0x996213ed4099707059b8b5d7489fff23dac9770d'
  data: '0x3dc66ad300000000000000000000000000000000000000000000000000000000000003e8'
  is: 0x
  says: the owner can withdraw from the pool
  for:
  - whose
- id: pool-other
  call: '0xb84638e5d03ae68c5dc58408e05c001918a23fe9'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x3dc66ad300000000000000000000000000000000000000000000000000000000000003e8'
  reverts_with: '0x118cdaa7'
  says: nobody else can withdraw from the pool
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b84638e5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified match proxy (implementation 0x18864afa): opening a match recovers the operator''s signature
    with ecrecover against the key in slot 3, no ERC-1271; the owner, a live plain account, sets a new key through
    config function 0x9dc81bd8. A stored key the owner can replace, not an upgrade-only signer: moved to PQ-17 rotate-signer-before-migrating,
    INFORMATIONAL, candidate (bytecode). Refuter agrees; verify_card accepted. Open: settlement (0x8cb40b98 / 0x0fb55757)
    also recovers signatures, probably the players''; whether a player can void a signed result by migrating (a
    rated issue of its own) was not checked.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: match opening recovers with ecrecover and compares with the stored operator key (recover, cmp-signer); only the owner, a live plain account, sets a new key (setter-owner, setter-other)"
  claims: "eecc453b893c3c681cf8b55e42f828a55025abadaeeec32b56765eb4573c5960"
related: []
---

## What happens

A player opens a paid match here by sending a signature of the stored operator key, which the contract checks with ECDSA. It is not paused. If that key's account takes real code, no match opens until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x18864afaf0d045c37feb6720234a6b3b08a66f8f#code) recovers the signer with ECDSA and reverts unless it equals the operator key in storage.
- [The owner](https://etherscan.io/address/0x996213ed4099707059b8b5d7489fff23dac9770d), an account without code, can set a new operator key; other callers are refused.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x18864afa (EIP-1967 slot). Selector 0xcb4480b5 (open a match, payable, emits the match id, msg.sender and msg.value) hashes its arguments, then jumps to 0x3131: the shared recover helper (0x3c44: PUSH1 1, GAS, STATICCALL, all gas forwarded) returns the signer, which is compared with storage slot 3 shifted by 8 (operatorSigner(), selector 0xf92e6492); a mismatch reverts with 0x5cd5d233. The low byte of slot 3 is the pause flag (paused() false at the block). Selector 0x9dc81bd8 (owner-only, error 0x118cdaa7 for others) writes a new operator key into slot 3 through the shared writer at 0x14e1, with the treasury, split and stake settings. The settlement selector 0x0fb55757 also calls the operator comparison (0x272f) and two more recoveries compared with addresses (0x2707, 0x2f8d). Read from the bytecode and a decompile; no verified source exists on Etherscan, Sourcify or Blockscout.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation holds no 0x1626ba7e selector, and the recovered address is compared directly with slot 3.
- Ruled out: a fixed gas amount for the recovery: the helper passes GAS to the STATICCALL to address 1.
- Ruled out: an unset or migrated key: operatorSigner() is 0x54a600649c2906f7bb0d52e74818ce025afd9a30, an account with no code and nonce 0, presumed live.
- Ruled out: another way to open a match: only selector 0xcb4480b5 writes a new match with status 1 in the decompile.
- Ruled out: a direct path for the same act: the signature is the operator's, not the player's, so the player has no unsigned alternative.

### Questions

- Settlement (selector 0x0fb55757) recovers two more signatures and compares them with addresses, probably the two players. Does a player who signed a result and then moves its account to real code void it, with no timeout or claim path left for the other player? If so, a rated signature-rechecked finding is missing; it needs verified source or a full decompile of that function and of selectors 0xbdf80435, 0xc05a6564 and 0xfed0a091.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: the contract runs new code (0x10de76e2) since block 26,742,068. It still recovers signers with ecrecover and never asks a signer with code (ERC-1271) (#209).
