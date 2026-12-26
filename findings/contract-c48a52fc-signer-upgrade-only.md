---
id: contract-c48a52fc-signer-upgrade-only
format: 2
title: Smart account locks if its owner key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Its ECDSA owner key stops counting once that account has real code; only an upgrade the owner signs
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  name: SmartAccountProxy
  code: bytecode
  code_url: https://etherscan.io/address/0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe#code
  proxy_of: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  copies: 8
  family: '0x5f3fd1c23ff952bc6adbf3db90ced818565a64495e219141bb7ca9b010ff879a'
  upgradeable: 'yes'
value:
  usd: 383
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Before moving the owner account to real code, upgrade this wallet to logic with another owner key, or move
  its funds out.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000009759b729ac0a196bec31c4b96cd3780020effddb'
  says: the proxy's slot 0 holds the logic 0x9759b729
  for:
  - proxy_of
  - what
- id: proxy
  bytecode: '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  has: 600080546001600160a01b03163682803781823684845af4
  says: the fallback loads slot 0 and delegatecalls it with the calldata
  for:
  - proxy_of
  - what
- id: ep
  call: '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  fn: EntryPoint()(address)
  is: '0xb800Ba07e7Bd6F5cf7B6D5c6aFE156E66156Bc45'
  says: the account's entry point is 0xb800ba07
  for:
  - what
- id: owner
  call: '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  fn: getOwner()(address)
  is: '0xDBa541a997fcf9698C52ac183fFEB0F15aCBD9f3'
  says: the account's owner is 0xdba541a9
  for:
  - whose
- id: owner-slot
  storage: '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000dba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  says: slot 2 holds the owner
  for:
  - notes
- id: owner-eoa
  code: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  is: empty
  says: the owner has no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  is: 27
  says: the owner key has sent transactions and is live
  for:
  - notes
- id: own
  bytecode: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  has: 5b6002546001600160a01b03166113a2
  says: validateUserOp reads the owner from slot 2 for the comparison
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  has: 5b6001600160a01b0316146113b857506001610b1856
  says: when the recovered address differs from the owner, validateUserOp returns 1 (signature failed)
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: init
  bytecode: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  has: 7306163636f756e743a2068617665207365742075760641b
  says: 'Initialize reverts with ''account: have set up'' once an owner is set'
  for:
  - evidence-1
  - justification
- id: w2
  bytecode: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  has: 5b600280546001600160a01b0319166001600160a01b038316908117909155
  says: the routine that writes the owner to slot 2, reached from Initialize
  for:
  - evidence-1
  - justification
- id: w0
  bytecode: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  has: 5b600080546001600160a01b0319166001600160a01b038316908117825560405
  says: updateImplement writes a new logic address to slot 0
  for:
  - upgradeable
- id: upgrade
  selector: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  fn: updateImplement(address)
  says: the logic has updateImplement
  for:
  - action
  - upgradeable
- id: self
  bytecode: '0x9759b729ac0a196bec31c4b96cd3780020effddb'
  has: 5b33301461128457
  says: updateImplement and the module and batch functions require msg.sender to be the account itself
  for:
  - action
  - justification
  - upgradeable
  - what
- id: mods
  storage: '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the modules list is empty: its sentinel points to itself'
  for:
  - what
- id: gate
  bytecode: '0xb800ba07e7bd6f5cf7b6d5c6afe156e66156bc45'
  has: 5b33600090815260036020526040902054829060ff16610f1657600154600160a81b900460ff168015610e8857503332145b
  says: handleOps admits a whitelisted bundler, or a tx.origin sender only when the unrestricted flag is set
  for:
  - evidence-2
  - what
- id: flag
  storage: '0xb800ba07e7bd6f5cf7b6d5c6afe156e66156bc45'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000794b93902449c524c3158f9e101204ecb2057f2e'
  says: the entry point's unrestricted-bundler flag (byte 21 of slot 1) is 0
  for:
  - evidence-2
  - what
- id: wl
  call: '0xb800ba07e7bd6f5cf7b6d5c6afe156e66156bc45'
  fn: officialBundlerWhiteList(address)(bool)
  args:
  - '0xdba541a997fcf9698c52ac183ffeb0f15acbd9f3'
  is: false
  says: the account's owner is not a whitelisted bundler
  for:
  - evidence-2
  - what
- id: handleops-whitelist
  call: '0xb800ba07e7bd6f5cf7b6d5c6afe156e66156bc45'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: called by illegal bundler
  says: handleOps reverts with 'called by illegal bundler' for a coded caller (Multicall3) as only whitelisted bundlers may submit
  for:
  - what
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc48a52fc5c92fbd86fd90d31d77d77d56e78b1fe'
  is: 212058652592000000
  says: the account holds 0.212 ETH
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c48a52fc, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Smart account (proxy of unverified logic 0x9759b729) trusting one stored ECDSA owner key, written
    only by Initialize; replacing it needs an upgrade the owner signs, so moved to signer-upgrade-only. PQ-17 INFORMATIONAL,
    unfixed no-vouch: its custom entry point accepts operations only from whitelisted bundlers (open mode off in
    slot 1), so the owner''s code cannot run first. Holds 0.21 ETH (funds-locked). Bytecode evidence, candidate.
    Refuter agreed; no correction by the reader. The custom entry point 0xb800ba07, which re-checks validations
    bundlers relied on, may need a row of its own.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp compares the recovered signer with owner slot 2 (checks own, cmp, rec); the owner is set once; handleOps admits only whitelisted bundlers with the flag off (gate, flag, wl), so the owner's code cannot vouch first."
  claims: "b1c2792df47326d1a11c653aa71ae8ec8a8e302d4cebca9340ebe9c54f687215"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp checks the ECDSA signer against owner slot 2, set once by Initialize (own, cmp, init, w2); upgrades need self-calls (self); handleOps admits only whitelisted bundlers (gate, flag, wl)"
  claims: "03dfdaa26fa1d3fe6cb6f87424ce934e5c4bf2e427d340f9b6bbfe48b092918d"
- who: "skylenet:T-01a2a614-9897-77cd-a58f-2438228d0690, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp checks the ECDSA signer against owner slot 2; the custom entry point's handleOps reverts for a coded caller and the owner is not whitelisted, so no vouch can be set."
  claims: "10002fb485366d8a11ae70d73490a9725657860fee7117158cbeb37e6c29ead9"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "10002fb485366d8a11ae70d73490a9725657860fee7117158cbeb37e6c29ead9"
related: []
---

## What happens

This smart account runs operations from its entry point when its stored owner key signs them in ECDSA. If the owner's account takes real code, the check fails and the account cannot spend; an EIP-7702 delegation keeps working. Only listed bundlers submit, so the owner's code cannot vouch first.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x9759b729ac0a196bec31c4b96cd3780020effddb#code) compares the ECDSA-recovered address with the stored owner; Initialize sets that owner once.
- [handleOps](https://etherscan.io/address/0xb800ba07e7bd6f5cf7b6d5c6afe156e66156bc45#code) of the entry point refuses senders that are not whitelisted bundlers; its unrestricted mode is off.

## Reviewer notes

### Mechanism

The address is a Safe-style minimal proxy: it delegates every call to the singleton stored in slot 0 (0x9759b729). In that logic, validateUserOp checks the nonce in slot 3, reads the owner from slot 2, recovers the signer of the user-operation hash with the precompile (OpenZeppelin tryRecover, all gas forwarded) and returns 1 (signature failed) when the two differ. Slot 2 is written in one place, reached only from Initialize, which reverts with 'account: have set up' once an owner is set; no other function sets the owner. updateImplement rewrites slot 0 but requires msg.sender to be the account itself (GS031), so an upgrade runs only from a user operation the owner signs. execTransactionFromEntrypoint and its batch variants require the entry point 0xb800ba07 as caller; execTransactionBatch and execTransactionRevertOnFail require the account itself; no module is enabled (the modules sentinel points to itself). The entry point's handleOps accepts a sender only if officialBundlerWhiteList is true for it, or if the unrestricted flag (slot 1, byte 21) is set and the sender is tx.origin; the flag is 0 at the block and the owner's address is not whitelisted. The owner 0xdba541a9 is an account without code that has sent 27 transactions.

### Checks

- Name: Routescan holds verified source for this address as SmartAccountProxy; Etherscan and Sourcify have none.
- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the logic's only STATICCALL is the one to the ecrecover precompile (offset 0x211e); isValidSignature in the logic is the account's own answer and recovers the owner the same way.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so nothing fails with nobody migrating.
- Ruled out: a direct path for the owner: the execution functions are gated to the entry point or to the account itself, and no module is enabled.
- Ruled out: the custom entry point 0xb800ba07 re-checks validations bundlers relied on; it is a separate address and would be its own row, not this card.
- Ruled out: validateUserOpWithoutSig (0x6b34af62) and the fallback handler 0x2a0cd9f3 were not traced; they are not needed for this notice.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5003: re-judged under the owner's self-bundling ruling: its custom entry point 0xb800ba07 admits only whitelisted bundlers (unrestricted flag off, owner not listed), so the holder cannot send handleOps itself; stays no-vouch. Copies recounted at the block: 8 addresses run this proxy code.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

