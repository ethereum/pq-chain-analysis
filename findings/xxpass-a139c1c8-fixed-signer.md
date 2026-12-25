---
id: xxpass-a139c1c8-fixed-signer
format: 2
title: XXPass whitelist mints stop if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, whitelisted buyers lose the whitelist mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  name: XXPass
  code: bytecode
  code_url: https://etherscan.io/address/0xa139c1c8cbe5108da30cab23b34156ca3e1e0384#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd4fe79a295d8d2ea7a12fc526b39116483783e0c'
value:
  usd: 29
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code, or open public minting with setMintStage before it
  moves.
evidence_level: bytecode
checks:
- id: name
  call: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  fn: name()(string)
  is: XXPass
  says: the contract names itself XXPass on chain
  for:
  - name
  - what
- id: signer-slot
  storage: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  slot: '0xb'
  is: '0x00000000000000000000000086a872197044fcd9a9185e1e5fef6e2cb8f5eaca'
  says: storage slot 11 holds the signer address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot-read
  bytecode: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  has: 600b546001600160a01b03908116911614
  says: the code reads slot 11 and compares it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  call: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  data: '0x66f08e9b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Signer address mismatch.
  says: any sender reaches the signer comparison in wlMint, and a signature from another key is refused
  for:
  - evidence-1
  - justification
  - what
- id: no-slot-write
  bytecode: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  has: 600b55
  absent: true
  says: the runtime code has no direct write to slot 11
  for:
  - action
  - justification
  - what
- id: no-set-signer
  selector: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - justification
- id: no-1271
  bytecode: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: stage
  call: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  fn: mintStage()(uint256)
  is: '1'
  says: the mint stage is 1, the whitelist stage
  for:
  - what
- id: supply
  call: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  fn: totalSupply()(uint256)
  is: '11'
  says: 11 passes exist at the block
  for:
  - what
- id: stage-owner
  call: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  data: '0x66d38ba90000000000000000000000000000000000000000000000000000000000000002'
  from: '0xd4fe79a295d8d2ea7a12fc526b39116483783e0c'
  is: 0x
  says: the owner can set the mint stage to 2, public minting without a signature
  for:
  - action
  - what
- id: old-mint
  tx: '0xa35b1b45b7c079232f5878ce42d10d071bd95f9f93e9f666f3097f96e940fe4e'
  to: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  ok: true
  says: a wlMint transaction succeeded at block 14,305,850 (2022-03-02)
  for:
  - evidence-2
- id: withdraw-owner
  call: '0xa139c1c8cbe5108da30cab23b34156ca3e1e0384'
  data: '0x853828b6'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can withdraw the ETH the contract holds
  for:
  - whose
- id: signer-code
  code: '0x86a872197044fcd9a9185e1e5fef6e2cb8f5eaca'
  is: empty
  says: the signer account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x86a872197044fcd9a9185e1e5fef6e2cb8f5eaca'
  is: 2
  says: the signer account has sent two transactions
  for:
  - evidence-3
- id: "who-sends"
  tx: "0xd741e8346a4595135f17f7e2dc3c1ea92329c32db5b082c6f1a9d8c29ad0146e"
  to: "0xa139c1c8cbe5108da30cab23b34156ca3e1e0384"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a139c1c8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified XXPass mint: whitelist mints need an ECDSA signature (all gas, no ERC-1271) from the
    signer in slot 11, which no runtime code writes (12 SSTOREs, none to slot 11; no DELEGATECALL, CREATE or SELFDESTRUCT),
    so nothing replaces the key; the row''s claim that the signer is the transferable owner is wrong. Moved from
    rotate-signer-before-migrating to fixed-signer, INFORMATIONAL (PQ-17), a candidate on bytecode evidence. Whitelist
    mint open (stage 1, 11 minted); the owner can switch to the unsigned public mint (stage 2). Holds 0.016 ETH
    the owner can withdraw. The refuter agrees; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the signer in slot 11 read only in wlMint, no runtime write to it, no setter or upgrade path, and the owner able to change the mint stage. PQ-17 fixed-signer INFORMATIONAL fits; candidate on bytecode evidence."
  claims: "561368f71b0b1bf6c6cc4fb217e01861f86455a61763c6f463616f5a09922333"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelisted buyers hold the key's signature and lose the whitelist mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "fcdc2c7928b71c0829f61803cfac0ac7fcf6b63d84e010bd5a63d76bd3a0ecb2"
related: []
---

## What happens

XXPass mints whitelist passes only with a signature from one key, stored at deployment with no setter. If that key's account takes real code, whitelist mints revert. Whitelisted buyers cannot make it vouch. Whitelist minting is open, with 11 passes minted; the owner can open public minting.

## Evidence

- The [contract code](https://etherscan.io/address/0xa139c1c8cbe5108da30cab23b34156ca3e1e0384#code) compares the recovered signer with a stored address and reverts "Signer address mismatch." otherwise.
- A [whitelist mint](https://etherscan.io/tx/0xa35b1b45b7c079232f5878ce42d10d071bd95f9f93e9f666f3097f96e940fe4e) succeeded in March 2022 with the stored signer's signature.
- The [signer account](https://etherscan.io/address/0x86a872197044fcd9a9185e1e5fef6e2cb8f5eaca) has no code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. wlMint(uint256,bytes) (0x66f08e9b) requires mintStage (slot 9) == 1 ('Whitelist mint not started'), a nonzero amount, the supply cap and at most 2 per caller, then hashes the caller with the eth_sign prefix, recovers the signer through OpenZeppelin ECDSA (precompile called with all remaining gas, revert strings 'ECDSA: invalid signature...'), and compares it with slot 11 (PUSH1 0x0b SLOAD at 0xaf2); a mismatch reverts 'Signer address mismatch.'. Slot 11 holds 0x86a872197044fcd9a9185e1e5fef6e2cb8f5eaca at the block. Of the 12 SSTOREs in the runtime code none writes slot 11: slot 9 (setMintStage, owner only, stages 0-2), slot 8 (Ownable), ERC721A mappings and counters. mint(uint256) needs stage 2 ('Public mint not started') and takes no signature. The owner 0xd4fe79a295d8d2ea7a12fc526b39116483783e0c is an account with no code and nonce 514; an eth_call of setMintStage(2) from it succeeds. Amended text: whitelisted buyers send the key's signature and lose the whitelist mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code; the only external staticcalls are the precompile and OpenSea's proxy registry (0xc4552791).
- Ruled out: a fixed gas amount: the precompile is called with GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a stored key that a function can replace (the row's claim): no runtime write reaches slot 11, and the dispatcher's 30 selectors include no signer setter or upgrade; the owner functions are setMintStage, teamMint, withdrawAll, transferOwnership and renounceOwnership.
- Ruled out: path closed: mintStage is 1 at the block and a call from any sender reaches the signer comparison.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
