---
id: ecdsavalidator-00000072-rotate-signer-before-migrating
format: 2
title: Startale smart-account owners must hand over before their keys take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  name: ECDSAValidator
  project: startale
  code: verified
  code_url: https://etherscan.io/address/0x00000072f286204bb934ed49d8969e86f7dec7b1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 27248
impact: liveness
action: Call transferOwnership from the smart account to a new key before moving its owner's address to real code.
evidence_level: source
checks:
- id: install
  source: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  file: src/modules/validators/ECDSAValidator.sol
  line: 100
  has: smartAccountOwners[msg.sender] = owner;
  says: onInstall stores the owner the smart account gives, per account
  for:
  - what
  - whose
- id: userop
  source: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  file: src/modules/validators/ECDSAValidator.sol
  line: 160
  has: return _validateSignatureForOwner(getOwner(_userOp.sender), _userOpHash, _userOp.signature)
  says: validateUserOp checks the signature against the account's owner
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  file: src/modules/validators/ECDSAValidator.sol
  line: 274
  has: return _validateSignatureForOwner(getOwner(msg.sender), _hash, _signature);
  says: signed messages (ERC-1271) are checked against the calling account's owner
  for:
  - what
- id: match
  source: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  file: src/modules/validators/ECDSAValidator.sol
  lines:
  - 303
  - 311
  has: if (_recoverSigner(_hash, _signature) == _owner) {
  says: a signature counts only when the recovered address equals the owner; otherwise it fails
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  file: src/modules/validators/ECDSAValidator.sol
  line: 322
  has: return _hash.recoverCalldata(_signature);
  says: the signer is recovered with ECDSA (solady recoverCalldata)
  for:
  - evidence-1
  - what
- id: transfer
  source: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  file: src/modules/validators/ECDSAValidator.sol
  lines:
  - 141
  - 148
  has: smartAccountOwners[msg.sender] = _newOwner;
  says: transferOwnership lets the account itself set a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-example
  call: '0x00000072f286204bb934ed49d8969e86f7dec7b1'
  fn: getOwner(address)(address)
  args:
  - '0xf663b11dfac19edf00760955b232dcb228eb96ad'
  is: '0x90c9c5eb6b6ab270ab7eaea1a4cf582cac2ddc2c'
  says: a user's smart account in use has its own owner stored here
  for:
  - whose
- id: owner-eoa
  code: '0x90c9c5eb6b6ab270ab7eaea1a4cf582cac2ddc2c'
  is: empty
  says: that owner has no code at the block
  for:
  - whose
- id: e8151
  replay: '0x349dc48327995509964dcf447babdca2b243bbb584f79259529b357868eccd36'
  run: eip8151
  ok: true
  says: a real operation through this module still succeeds under EIP-8151 when nobody migrates
  for:
  - justification
- id: acct-startale-1
  call: '0xf663b11dfac19edf00760955b232dcb228eb96ad'
  fn: accountId()(string)
  is: startale.smart-account.1.0.1
  says: the card's own example account is a Startale smart account
  for:
  - project
  - what
- id: acct-startale-2
  call: '0xfb22101081b690011c64d788a64df10b19b994e8'
  fn: accountId()(string)
  is: startale.smart-account.1.0.1
  says: another account using the module is a Startale smart account
  for:
  - notes
- id: acct-startale-3
  call: '0xaf91417358fd1cfd486571f93a784aec968b5cd2'
  fn: accountId()(string)
  is: startale.smart-account.1.0.1
  says: a third account using the module is a Startale smart account
  for:
  - notes
- id: default-validator
  bytecode: '0x000006b2874cf8a9bbe24fa1c3a32225ae826951'
  has: 00000072f286204bb934ed49d8969e86f7dec7b1
  says: the Startale account implementation embeds this module's address (its default validator)
  for:
  - project
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xf663b11dfac19edf00760955b232dcb228eb96ad'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "account 0xf663b11d..., whose operations this module validates, trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000072, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the accounts that use this module are Startale smart accounts (their implementation hard-codes
    it as default validator), not Biconomy accounts; the title should say smart-account owners (Startale); facts.project:
    ''biconomy'' rests only on an inherited @author comment; the team behind this deployment is Startale''s, or
    should be left empty (the card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This ECDSAValidator module stores one owner per smart
    account and accepts its operations and ERC-1271 messages only when ECDSA recovers that owner; each account can
    name a new owner with transferOwnership first, so the old LOW becomes an INFORMATIONAL migration notice under
    PQ-17. The author dropped the old replay, whose signer is not the account''s stored owner. The refuter objected
    that the title and project named Biconomy, when the accounts using this deployment are Startale''s; I added
    its checks (three accounts return accountId startale.smart-account.1.0.1, and the Startale implementation embeds
    this module as default validator), changed the title to Startale smart-account owners and the project to startale,
    and dropped the Biconomy author-line check.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All claims settled: source shows ECDSA-only owner check (ECDSAValidator.sol:303,322) with transferOwnership rotation (:141-148); node confirms live Startale accounts and codeless owner"
  claims: "e5284405f7102b4e377dfb751fee2d7f12a51aa3b687f73609d0dcb4f477570b"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "989d12591649b57ea2f8e8aea42c19d42b04164180d173b49d2b665305bcaa4b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "b0edb15d99e6f779b0b93d6731f03ad2f3da8c01859fc48a920f2deed28550dd"
related: []
---

## What happens

This module accepts a smart account's operations and signed messages only when ECDSA recovers the owner it stores for that account. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches. The account can also name a new owner.

## Evidence

- The [verified source](https://etherscan.io/address/0x00000072f286204bb934ed49d8969e86f7dec7b1#code) accepts a signature only when ECDSA recovers the account's stored owner.
- In the [same source](https://etherscan.io/address/0x00000072f286204bb934ed49d8969e86f7dec7b1#code), transferOwnership lets each account replace its own owner.

## Reviewer notes

### Mechanism

onInstall (lines 87-106) stores the owner given by the calling account in smartAccountOwners. validateUserOp (lines 156-163) and the ERC-1271 path (isValidSignatureWithSender, then _erc1271IsValidSignatureNowCalldata at lines 269-275) call _validateSignatureForOwner with getOwner(account), which returns the stored owner, or the account itself when none is stored (lines 224-227). _validateSignatureForOwner (lines 297-312) recovers the signer with solady's recoverCalldata over the raw hash and the eth-signed hash and compares it with the owner. recoverCalldata calls the precompile with all remaining gas and reverts when it returns nothing, so under EIP-8151 an owner with real code makes validation revert. transferOwnership (lines 141-148) lets the account (msg.sender) set a new non-zero owner; onUninstall removes it. validateSignatureWithData takes the owner as an argument (smart sessions) and has the same ECDSA-only check. Example at the block: account 0xf663b11dfac19edf00760955b232dcb228eb96ad is initialized with owner 0x90c9c5eb6b6ab270ab7eaea1a4cf582cac2ddc2c, an address with no code. The accounts that use this deployment are Startale smart accounts: three of them, including the example account 0xf663b11d, return accountId startale.smart-account.1.0.1, and the Startale account implementation 0x000006b2...6951 embeds this module's address as its default validator. The Biconomy author line in the source comes with forked code and does not name the team behind this deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: _validateSignatureForOwner only recovers with ECDSA (lines 297-312).
- Ruled out: a direct path without a signature: the module is a validator only (isModuleType(1) true, isModuleType(4) false), with no hook that approves a call from the owner.
- Ruled out: a fixed gas amount: recoverCalldata calls the precompile with gas() (ECDSA.sol line 104).
- Ruled out: breaks with nobody migrating: replays of 0x349dc483… and 0xefb5c2da… succeed under EIP-8151 alone.
- Ruled out: the replay 0x349dc483… with code at its signer 0xa2446bd2… reverts, but that signer is not the stored owner of the operation's account 0xf663b11d… (its owner is 0x90c9c5eb… at blocks 26,353,104 and 26,438,999), and the transaction uses a paymaster; the revert is not shown to come from this module, so it is not cited.
- Ruled out: unused implementation: the address is called directly by accounts (owner stored for 0xf663b11d…).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
