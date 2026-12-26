---
id: contract-e2fa6b9f-signer-upgrade-only
format: 2
title: Smart account locks its funds if its owner key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; only an upgrade the owner signs replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b'
  code: bytecode
  code_url: https://etherscan.io/address/0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b#code
  proxy_of: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  copies: 8
  family: 974342837a282ec2c252838c273fad69
  upgradeable: 'yes'
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Upgrade the account to a post-quantum signer, or move its funds out, before the owner key's account takes
  real code.
evidence_level: bytecode
checks:
- id: owner
  storage: '0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b'
  slot: '0x1'
  is: '0x000000000000000000009862b010f2055234fb63d17e049947d36bde98a70001'
  says: slot 1 holds the initialized flag and the owner 0x9862b010f2055234fb63d17e049947d36bde98a7
  for:
  - what
  - whose
- id: owner-code
  code: '0x9862b010f2055234fb63d17e049947d36bde98a7'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - whose
- id: recover
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b60015462010000900473ffffffffffffffffffffffffffffffffffffffff90811691161461236b
  says: the recovered signer is compared with the owner read from slot 1, and validation fails on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: ethmsg
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: validateUserOp hashes the operation as an Ethereum signed message before recovering it
  for:
  - evidence-1
- id: upgrade-self
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b333014610c5a576040517fedccfee7
  says: an upgrade is authorised only when the account calls itself
  for:
  - action
  - justification
- id: upgrade-owner
  call: '0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b'
  fn: upgradeTo(address)()
  args:
  - '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  from: '0x9862b010f2055234fb63d17e049947d36bde98a7'
  reverts_with: '0xedccfee7'
  says: the owner cannot upgrade the account by a direct call
  for:
  - evidence-2
  - justification
  - what
- id: exec-owner
  call: '0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x9862b010f2055234fb63d17e049947d36bde98a7'
  - '0'
  - 0x
  from: '0x9862b010f2055234fb63d17e049947d36bde98a7'
  reverts_with: '0x7ea4b59f'
  says: the owner cannot execute by a direct call; only the EntryPoint can
  for:
  - action
  - evidence-2
  - what
- id: no-transfer
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: transferOwnership(address)
  absent: true
  says: the account code has no transferOwnership
  for:
  - evidence-2
  - justification
- id: init
  call: '0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b'
  fn: initialize(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer, the only writer of the owner, cannot run again
  for:
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b'
  is: '3603881270239042'
  says: the account holds about 0.0036 ETH
  for:
  - action
  - what
  - whose
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b'
  is: '31724359211044'
  says: the account has a small deposit at the EntryPoint
  for:
  - action
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2fa6b9f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account (unverified, bytecode): only the owner''s ECDSA signature (slot 1) passes validateUserOp,
    no ERC-1271; direct calls from the owner to execute, executeBatch, withdrawDepositTo, upgradeToAndCall and split-pay
    are refused; no owner setter, initializer closed; only an owner-signed upgrade replaces it. About 0.0036 ETH
    plus a deposit lock if the owner migrates unprepared. Candidate. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account (unverified, bytecode): only the owner's ECDSA signature (slot 1) passes validateUserOp, no ERC-1271; direct calls from the owner to execute, executeBatch, withdrawDepositTo, upgra..."
  claims: "a2517e1dd68662d792f0bc50192d0f26094501c50ff76253552441eb834eeccc"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "c2007ba3cc9558501e119d5863a7c2833cfb5654922b1715e74f781b62eb4ee6"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner at slot 1; no ERC-1271 or code-size branch, execute takes only the EntryPoint and upgradeTo only the account itself (owner direct calls revert at the block), and no setter writes the owner, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "b806d05acdd237114f8f95d7fc17907a017b299fa2964ea19a88dbed411300f4"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "b806d05acdd237114f8f95d7fc17907a017b299fa2964ea19a88dbed411300f4"
related: []
---

## What happens

This smart account runs operations only through the EntryPoint after checking ECDSA against one stored owner key. If the owner's account takes real code, its ETH and EntryPoint deposit lock; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- The [account code](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) compares the recovered address with the stored owner and has no ERC-1271 path.
- The [account](https://etherscan.io/address/0xe2fa6b9fbde77305a855f44cb100bf3f26f31f1b) has no owner setter; upgrades and execution refuse a direct call from the owner.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to an unverified ERC-4337 account (EntryPoint v0.6 0x5ff137d4). validateUserOp requires the EntryPoint as caller, hashes the userOpHash as an Ethereum signed message, recovers it with ECDSA (the precompile call forwards all gas) and compares the result with the owner kept in slot 1 at byte offset 2; a mismatch returns the failed-validation code. execute and executeBatch accept only the EntryPoint (error 0x7ea4b59f). upgradeTo and upgradeToAndCall accept only the account itself (error 0xedccfee7), so an upgrade is itself an operation the owner signs. The owner is written only by the initializer, which has already run. Slot 1 holds owner 0x9862b010f2055234fb63d17e049947d36bde98a7, an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: validateUserOp compares the recovered address with the stored owner and nothing else (bytes at 0x2339).
- Ruled out: a direct path for the owner: execute from the owner reverts with 0x7ea4b59f and upgradeTo from the owner reverts with 0xedccfee7 at the block.
- Ruled out: an owner setter: no function in the selector table sets the owner (transferOwnership is absent); initialize reverts as already initialized.
- Ruled out: a fixed gas amount: the precompile is called with all remaining gas (GAS before STATICCALL at 0x2a47), so nothing breaks with nobody migrating.
- Ruled out: the dossier's recoveries (3 at blocks 22,568,496 to 22,568,536) recovered the stored owner 0x9862...98a7; the first transaction (0xa489cb91...) deployed the account through the EntryPoint, but its operation's execution did not succeed, so it is not cited.
- Ruled out: other copies of this code: the dossier lists none by address; the study's family data names this address as the one that holds the most of 9.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

