---
id: contract-e596f62c-rotate-signer-before-migrating
format: 2
title: Starman whitelist mints stop if the stored signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Whitelist mints fail if the signer moves to real code; the owner can replace the key. Mints are off
  now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  code: bytecode
  code_url: https://etherscan.io/address/0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0c19d662874d7c1313aea43963ee137b0f18190d'
value:
  usd: 25
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistedAddress before its account moves to real code or before reopening
  whitelist mints.
evidence_level: bytecode
checks:
- id: name
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  fn: name()(string)
  is: Starman
  says: the token's on-chain name is Starman
  for:
  - what
- id: ecrecover
  bytecode: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  has: 6000601b8260ff1614806131245750601c8260ff16145b1561317b576001878386866040516000815260200160405260405161314c949392919061494a565b6020604051602081039080840390855afa
  says: the code requires v of 27 or 28 and calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  has: 8073ffffffffffffffffffffffffffffffffffffffff16601460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614
  says: right after the recovery, the recovered address is compared with the address in storage slot 20
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  has: 5b80601460006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setWhitelistedAddress writes its argument into storage slot 20 after the owner check
  for:
  - action
  - evidence-1
- id: secret
  storage: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  slot: 20
  is: '0x1a3608e114d1c1b2b89e10c4eced4ed715a3ee7c'
  says: the stored signer is 0x1a3608e1
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x1a3608e114d1c1b2b89e10c4eced4ed715a3ee7c'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - what
- id: no1271
  bytecode: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: open
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  fn: open()(bool)
  is: false
  says: minting is closed at the block
  for:
  - evidence-2
  - justification
  - what
- id: mint-closed
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  fn: mint(bytes,uint256)()
  args:
  - 0x
  - 1
  reverts_with: Contract closed
  says: mint reverts with Contract closed at the block
  for:
  - evidence-2
  - what
- id: whitelisted
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  fn: whitelisted()(bool)
  is: false
  says: the whitelist signature check is off at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  fn: owner()(address)
  is: '0x0c19d662874d7c1313aea43963ee137b0f18190d'
  says: the owner is 0x0c19d662
  for:
  - action
  - justification
- id: owner-code
  code: '0x0c19d662874d7c1313aea43963ee137b0f18190d'
  is: empty
  says: the owner is a plain account
  for:
  - justification
- id: owner-nonce
  nonce: '0x0c19d662874d7c1313aea43963ee137b0f18190d'
  min: 148
  says: the owner has sent transactions, a live key
  for:
  - action
  - justification
- id: rotate
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  data: '0xf096b0ff000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0c19d662874d7c1313aea43963ee137b0f18190d'
  is: 0x
  says: the owner can call setWhitelistedAddress at the block
  for:
  - action
  - justification
- id: rotate-other
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  data: '0xf096b0ff000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1a3608e114d1c1b2b89e10c4eced4ed715a3ee7c'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else, the signer included, is refused
  for:
  - action
  - justification
- id: setopen
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  data: '0x6fdca5e00000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0c19d662874d7c1313aea43963ee137b0f18190d'
  is: 0x
  says: the owner can reopen minting
  for:
  - evidence-2
- id: setwl
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  data: '0x7b7892040000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0c19d662874d7c1313aea43963ee137b0f18190d'
  is: 0x
  says: the owner can turn the whitelist signature check back on
  for:
  - evidence-2
- id: withdraw-other
  call: '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  fn: withdrawETH(address,uint256)()
  args:
  - '0x1a3608e114d1c1b2b89e10c4eced4ed715a3ee7c'
  - 1
  from: '0x1a3608e114d1c1b2b89e10c4eced4ed715a3ee7c'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner withdraws the ETH the contract holds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0'
  is: '13799999300000000'
  says: the contract holds about 0.0138 ETH of mint proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e596f62c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Starman NFT, unverified: the whitelist mint recovers the signer of buyer and amount with ecrecover
    and compares it with the slot-20 signer, no ERC-1271; the owner, a live plain account, can replace it with setWhitelistedAddress
    and reopen minting. LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode); dormant (open and whitelisted
    both false). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers with ecrecover and compares only with the slot-20 signer, no ERC-1271; the owner, a live plain account, can set a new signer and reopen minting"
  claims: "413030e0991e1d982c86225743202f1a39ca5a9ca0dfc5cc7c5613c196086627"
related: []
---

## What happens

This Starman NFT sells whitelist mints when a stored signer key signs the buyer and amount with ECDSA. If that key's account takes real code, those mints fail; an EIP-7702 delegation keeps working. Minting is closed at the block.

## Evidence

- The [contract's code](https://etherscan.io/address/0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0#code) recovers the signer with ECDSA and compares it with the address stored by setWhitelistedAddress.
- At the block, [mint](https://etherscan.io/address/0xe596f62c0ae60bb6eaf71fedc5d33edd6716f9c0#readContract) reverts with "Contract closed" and the whitelist check is off; the owner can turn both on.

## Reviewer notes

### Mechanism

Unverified code, judged from the runtime bytecode. mint(bytes,uint256) (selector 0x00257612) sets a reentrancy flag, requires the byte at slot 15 (open) or reverts "Contract closed", checks price, supply and per-wallet caps, then calls a signature check. That check returns true at once when the byte at slot 17 (whitelisted) is false; otherwise it hashes the caller and amount, requires v of 27 or 28, calls precompile 1 forwarding all gas, and compares the recovered address with the address in slot 20 (secret). setWhitelistedAddress (0xf096b0ff) writes slot 20 after an Ownable owner check; setOpen and setWhitelisted (owner only) set the two flags. At block 26,438,999 open and whitelisted are false, secret is 0x1a3608e1 (no code, nonce 0) and the owner is 0x0c19d662 (no code, nonce 148), who can call all three setters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code, and the only recovery compares the result with slot 20.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS, so nothing fails with nobody migrating.
- Ruled out: a direct path for the signer (patterns.md, Choosing between patterns, step 3): the signer key has no function of its own; only the owner can mint without a signature (mintByOwner) or switch the whitelist check off, so this is a stored key the owner rotates, not a lost shortcut.
- Ruled out: a signature another party acted on earlier: the buyer's signature is checked in the same mint call that uses it.
- Ruled out: the path closed for good: the owner 0x0c19d662 is a live account with no code and can reopen mints and the whitelist check (setOpen, setWhitelisted succeed from it at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
