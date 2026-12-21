---
id: contract-4cc29101-rotate-signer-before-migrating
format: 2
title: Escrow signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the escrow's Safe can install a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  code: bytecode
  code_url: https://etherscan.io/address/0x4cc291016c2d771e77cce5682c5648b6ac162fe6#code
  proxy_of: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  copies: 3
  family: 64af2b77ba5cd6b405083b523e3d0919
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Have the Safe install a new signer key, and wait out the one-hour delay, before the current signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  fn: bridgeSigner()(address)
  is: '0xf0e30fd29510fa8ac724c7a6ee1a5e6fa17e0628'
  says: the stored signer key is 0xf0e3...0628
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xf0e30fd29510fa8ac724c7a6ee1a5e6fa17e0628'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-2
- id: slot
  storage: '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  slot: '0x1c40ae1504daca4a9d39ca85351a99173cc729ccd1cf86aa9e37644a5a739b00'
  is: '0x000000000000000000000000f0e30fd29510fa8ac724c7a6ee1a5e6fa17e0628'
  says: the signer slot holds the signer and no pause bits
  for:
  - what
- id: cmp
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 5b546001600160a01b031661400e848484614d3c565b6001600160a01b031614610ef257
  says: the code compares the stored signer with the ECDSA-recovered address and reverts otherwise
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ecrec
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls ecrecover (address 1) with all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: upgsig
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 5b61280d818787613ff156
  says: the upgrade queue runs the same signer check
  for:
  - what
- id: onlysafe
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 5b336001600160a01b037f0000000000000000000000008d0572a8a3487b42d8c2807461a63d592e4f718b1614613d1557
  says: a guard lets only the Safe 0x8d05...718b call
  for:
  - action
  - evidence-3
  - what
- id: setter
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 5b5f6139b1613d57565b6001600160a01b03821615806139d057506001600160a01b0382163b15155b
  says: the signer setter runs the Safe guard and refuses a zero address or an account with code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-kind
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 80600260ff168152602001613aa77f0000000000000000000000000000000000000000000000000000000000000e106141bc56
  says: the setter queues a change of kind 2 due 3,600 seconds later
  for:
  - action
  - evidence-3
  - justification
  - what
- id: apply2
  bytecode: '0x1e33f141e56e7218f9326e48b7b5aba3546987b4'
  has: 5b805160ff1660011901611fb857606081015182546001600160a01b0319166001600160a01b0390911690811783556040517f8c44e3548d2ea1db04ebb0ae34458b6f1902d81746fd62315c585822313ed8a4905f90a2
  says: applying a kind-2 change writes the new address into the signer slot
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-owners
  call: '0x8d0572a8a3487b42d8c2807461a63d592e4f718b'
  fn: getOwners()(address[])
  is:
  - '0xf1dd7da46c03151945c62eef2f3c17e476ffd661'
  says: the Safe has one owner
  for:
  - action
- id: safe-threshold
  call: '0x8d0572a8a3487b42d8c2807461a63d592e4f718b'
  fn: getThreshold()(uint256)
  is: '1'
  says: the Safe's threshold is one
  for:
  - action
- id: owner-live
  nonce: '0xf1dd7da46c03151945c62eef2f3c17e476ffd661'
  min: 17
  says: the Safe's owner has sent transactions
  for:
  - action
- id: tx1
  tx: '0xe4372f4e515368b2c9dc47142a283aad06d97fb105f7ff5ded4ca5c8c1d3513b'
  to: '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  ok: true
  says: a signed call (selector 0x1668b77c) to the escrow succeeded
  for:
  - evidence-2
- id: tx2
  tx: '0xc703466a06d63ddf7c443b0b54fe22baa1332a7f589cf13b8020adb85fba1a90'
  to: '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  ok: true
  says: a signed call (selector 0x0c645c1a) to the escrow succeeded
  for:
  - evidence-2
- id: assets
  call: '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  fn: assets()(address[])
  is:
  - '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  - '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  says: the escrow lists USDG and cbBTC as its assets
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  is: '0'
  says: the escrow holds no ETH
  for:
  - what
- id: usdg
  call: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  is: '0'
  says: the escrow holds no USDG
  for:
  - what
- id: cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4cc291016c2d771e77cce5682c5648b6ac162fe6'
  is: '0'
  says: the escrow holds no cbBTC
  for:
  - what
- id: usdg-sym
  call: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  fn: symbol()(string)
  is: USDG
  says: the first asset is USDG
  for:
  - what
- id: cbbtc-sym
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: symbol()(string)
  is: cbBTC
  says: the second asset is cbBTC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4cc29101, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Scorpion escrow proxy (unverified implementation): it compares the ECDSA-recovered address with
    one stored signer, 0xf0e3…0628; its Safe can queue a new signer that anyone applies after an hour, and upgrades
    also need that signer. Moved from signer-upgrade-only (was LOW) to rotate-signer-before-migrating, INFORMATIONAL
    PQ-17: signatures stop only if the signer''s account takes real code, and the Safe replaces it first. Holds
    no ETH, USDG or cbBTC. The refuter agreed.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored bridgeSigner compared with ecrecover, no ERC-1271 (cmp, ecrec, no-1271); Safe-only setter with 1 h delay (setter, setter-kind, apply2); tx 0xe437 is a signed 0x1668b77c call"
  claims: "d629dd0d20750482c69094c22de0035250b6307069467bbfbdfc1b96fb23b112"
related: []
---

## What happens

This escrow acts on signatures from one stored signer key, checked with ECDSA; its upgrades need one too. Once that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Its Safe can set a new key after a one-hour delay. It holds no ETH, USDG or cbBTC.

## Evidence

- [The code](https://etherscan.io/address/0x1e33f141e56e7218f9326e48b7b5aba3546987b4#code) compares the recovered address with the stored signer and has no ERC-1271 check.
- [A recent signed call](https://etherscan.io/tx/0xe4372f4e515368b2c9dc47142a283aad06d97fb105f7ff5ded4ca5c8c1d3513b) to the escrow succeeded; the signer key's account has no code.
- [The code](https://etherscan.io/address/0x1e33f141e56e7218f9326e48b7b5aba3546987b4#code) lets only the Safe queue a new signer, which takes effect after one hour.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an EIP-1967 proxy; its EIP-712 domain is named Scorpion Escrow. A shared check (offset 0x3f9d to 0x401c) hashes the typed data, runs ECDSA tryRecover (ecrecover with all gas at 0x531e) and reverts unless the result equals the address in the low 160 bits of the namespaced slot 0x1c40...9b00, which bridgeSigner() returns. Three callers reach it: selectors 0x0c645c1a (0x0f38), 0x1668b77c (via 0x0f35) and 0x879d5a28 (0x2449); queueUpgrade 0x9a066e56 (0x2733) is Safe-only and also needs this signature (0x2809), so upgrades cannot replace the key without it. Replacement path: selector 0xf479bb85(address) is Safe-only (0x3d57 compares CALLER with the immutable Safe), refuses a zero address, any account with code (so also an EIP-7702 delegated account), the Safe and the guardian, and queues a change of kind 2 with a 3,600 s delay (0x3a75). applyChange 0x5ab47b73 has no caller check (only the reentrancy guard), requires the delay to have passed, and for kind 2 writes the new address into the low 160 bits of the same slot whose upper bits hold the pause flags (0x1f5d to 0x1fb3), then logs it. The Safe has one owner and threshold 1; the owner is an account without code that has sent 17 transactions. The Safe or the guardian can cancel a queued change (0x1c9c).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: signer-upgrade-only: the row said only an upgrade replaces the key; the code has a Safe-only setter (0xf479bb85) and applyChange kind 2 that rewrite the signer slot, so the root issue is rotate-signer-before-migrating.
- Ruled out: an ERC-1271 or code-size path for the signer: the code holds neither isValidSignature selector, and the recovered address is compared directly with the stored key.
- Ruled out: a direct path for the signer: the signer slot's address bits are read only by the getter and by the signature comparison, never compared with CALLER.
- Ruled out: a fixed gas amount: the only ecrecover call forwards all gas (GAS before STATICCALL to 0x01).
- Ruled out: dormancy: the signer slot's pause bits are zero at the block and the signed functions were called successfully in recent transactions.
- Ruled out: copies: the row counts other addresses with this code; their own state was not read here and they need their own cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
