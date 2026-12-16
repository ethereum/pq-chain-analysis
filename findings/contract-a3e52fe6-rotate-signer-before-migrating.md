---
id: contract-a3e52fe6-rotate-signer-before-migrating
format: 2
title: Trade signer key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Trades fail once the signer account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  code: bytecode
  code_url: https://etherscan.io/address/0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b#code
  proxy_of: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe321bd63cde8ea046b382f82964575f2a5586474'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before the signer key's account moves to real code.
evidence_level: executed
checks:
- id: ecr
  bytecode: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  has: 805260015afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  has: 5b60fb546001600160a01b039081169116036107a957
  says: the trade function compares the recovered address with the signer in slot 0xfb and jumps to the InvalidSignature
    revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: xfer
  bytecode: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  has: 6323b872dd
  says: the implementation calls transferFrom on the traded tokens
  for:
  - what
- id: signer
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  fn: signer()(address)
  is: '0x6b1553376f2d55cb9513197faf4805eac92b5d2d'
  says: the stored signer key
  for:
  - what
- id: signer-code
  code: '0x6b1553376f2d55cb9513197faf4805eac92b5d2d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x6b1553376f2d55cb9513197faf4805eac92b5d2d'
  is: 0
  says: the signer key has never sent a transaction (it only signs)
  for:
  - notes
- id: owner
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  fn: owner()(address)
  is: '0xe321bd63cde8ea046b382f82964575f2a5586474'
  says: the owner
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xe321bd63cde8ea046b382f82964575f2a5586474'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xe321bd63cde8ea046b382f82964575f2a5586474'
  is: 969
  says: the owner key has sent 969 transactions, so it is in use
  for:
  - notes
- id: upd
  bytecode: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  has: 5b6109356116d2565b6001600160a01b0316801561095f576bffffffffffffffffffffffff60a01b60fb54161760fb5580f3
  says: updateSigner runs the owner check, refuses the zero address and writes the new signer into slot 0xfb
  for:
  - action
  - evidence-2
  - justification
- id: own
  bytecode: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  has: 5b6065546001600160a01b031633036116e65756
  says: the owner check compares the caller with the owner in slot 0x65
  for:
  - evidence-2
- id: upd-owner
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xe321bd63cde8ea046b382f82964575f2a5586474'
  is: 0x
  says: updateSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upd-other
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: updateSigner called by anyone else reverts
  for:
  - evidence-2
- id: init-only
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0x4318f22d000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xe321bd63cde8ea046b382f82964575f2a5586474'
  reverts_with: 'Initializable: contract is not initializing'
  says: the second signer setter works only during initialization, which is over
  for:
  - notes
- id: paused
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: pause-guard
  bytecode: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  has: 5b9590946103256119e856
  says: the trade function first runs the not-paused check
  for:
  - evidence-3
- id: unpause
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0x3f4ba83a'
  from: '0xe321bd63cde8ea046b382f82964575f2a5586474'
  is: 0x
  says: the owner can unpause it
  for:
  - evidence-3
  - what
- id: trade-paused
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0xbcd39edd00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000076adf100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041a0d567611a5ee5eedec4036a534c71586f9159b24f5bf7812a72af9dd0f12f721b6460789d6c6efc66ad8586707b975bc9e5eae786daef999aed38484a18ce9a1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x00000000000000000000000000000000000c0ffe'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x600160005260206000f3'
  reverts_with: 'Pausable: paused'
  says: a trade reverts while the contract is paused
  for:
  - evidence-3
  - what
- id: trade-ok
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0xbcd39edd00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000076adf100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041a0d567611a5ee5eedec4036a534c71586f9159b24f5bf7812a72af9dd0f12f721b6460789d6c6efc66ad8586707b975bc9e5eae786daef999aed38484a18ce9a1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x00000000000000000000000000000000000c0ffe'
  override:
    '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x00000000000000000000000000000000000000000000000000000000000000fb': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
    '0x00000000000000000000000000000000000a11ce':
      code: '0x600160005260206000f3'
  is: 0x
  says: unpaused and with a test key as signer, a trade signed by that key over the EIP-712 trade hash (stub token)
    succeeds
  for:
  - evidence-1
  - what
- id: trade-wrong
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0xbcd39edd00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000076adf100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041a0d567611a5ee5eedec4036a534c71586f9159b24f5bf7812a72af9dd0f12f721b6460789d6c6efc66ad8586707b975bc9e5eae786daef999aed38484a18ce9a1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000002'
  from: '0x00000000000000000000000000000000000c0ffe'
  override:
    '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0x00000000000000000000000000000000000a11ce':
      code: '0x600160005260206000f3'
  reverts_with: '0x2adfdc30'
  says: 'the same trade with the real signer in place reverts with InvalidSignature(bytes): the signature must recover
    the stored signer'
  for:
  - evidence-1
  - what
- id: impl
  storage: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2485c4211f77134064794edc34d1a78cbc0a4f97'
  says: the proxy runs the implementation 0x2485c421
  for:
  - notes
- id: upgrade-owner
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0x3659cfe60000000000000000000000002485c4211f77134064794edc34d1a78cbc0a4f97'
  from: '0xe321bd63cde8ea046b382f82964575f2a5586474'
  is: 0x
  says: the owner can upgrade the proxy (upgradeTo)
  for:
  - notes
- id: upgrade-other
  call: '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  data: '0x3659cfe60000000000000000000000002485c4211f77134064794edc34d1a78cbc0a4f97'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can upgrade it
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a3e52fe6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 proxy (added for implementation 0x2485c421, unverified): trade accepts only a 65-byte
    ECDSA signature recovering the signer in slot 0xfb (no ERC-1271 selector in the implementation or its library);
    the live owner replaces it with updateSigner and alone can unpause and upgrade. Paused at the block, so the
    path is dormant. Bytecode evidence, checked by a second reader. Re-rated LOW to INFORMATIONAL (migration notice).
    The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: ECDSA vs slot signer, no 1271, owner-only updateSigner/unpause, paused (dormant). PQ-17 INFORMATIONAL fits."
  claims: "b220a5eaecfdcdc2fe087c937f32209f83604d4881a6476a719ec35a5337fcc9"
related: []
---

## What happens

This contract executes token trades between its caller and a counterparty when one stored signer key signs the trade with ECDSA. It is paused, and its owner can unpause it. If the signer account takes real code, trades fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation](https://etherscan.io/address/0x2485c4211f77134064794edc34d1a78cbc0a4f97#code) recovers the trade signature with ECDSA and reverts unless it is the stored signer, with no ERC-1271 path.
- [updateSigner](https://etherscan.io/address/0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b#readProxyContract) replaces the signer; only the owner, an account without code, can call it.
- The [proxy](https://etherscan.io/address/0xa3e52fe6c9d1d5a0a627fd1cffcc69cff8e0810b#readProxyContract) is paused at this block; the owner's unpause call succeeds.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x2485c421 (UUPS). The trade function (selector 0xbcd39edd) first requires not paused (slot 0x33), then an unused trade id and a deadline, and bumps the caller's nonce. It hashes the trade (id, nonce, caller, counterparty, deadline, item lists) with an EIP-712 domain, recovers the 65-byte signature with OpenZeppelin ECDSA (precompile called with all gas), compares the result with slot 0xfb and reverts InvalidSignature(bytes) on a mismatch, then moves the listed ERC-20, ERC-721 and ERC-1155 items with transferFrom between caller and counterparty. A simulated trade with a test key as signer passes; with the real signer it reverts. updateSigner (0xa7ecd37e) is owner-only (slot 0x65) and writes slot 0xfb; a second setter (0x4318f22d) only works during initialization, which is over. The owner 0xe321bd63 is an account without code that has sent 969 transactions; it can unpause and upgrade (upgradeTo is owner-only). The signer 0x6b155337 has no code and has never sent a transaction, so it is presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the implementation has no isValidSignature(bytes32,bytes) selector, and the recovered address is only compared with slot 0xfb.
- Ruled out: A fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL to address 1).
- Ruled out: A closed path: the contract is paused, but the owner is a live key and its unpause call succeeds at the block.
- Ruled out: Another signer setter: 0x4318f22d reverts 'Initializable: contract is not initializing'; updateSigner is the only working one, besides an owner upgrade.
- Ruled out: Funds locked by the signer moving: the contract holds no ETH and does not escrow; trades pull tokens from the parties with transferFrom, so a stalled signer only stops trades.
- Ruled out: Code in other contracts: the delegatecalled libraries 0x71ed34a1 (trade hash) and 0x9de5b155 (string comparison) do not recover signatures; the simulation reproduces the hash the contract checks.
- Ruled out: The owner's 2,300-gas withdraw() transfer is unrelated to the signer key, and the proxy holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
