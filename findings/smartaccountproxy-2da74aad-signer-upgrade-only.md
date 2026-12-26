---
id: smartaccountproxy-2da74aad-signer-upgrade-only
format: 2
title: Smart wallet locks its funds if its owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner account takes real code; only an owner-signed upgrade can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da74aad722b57a039d5e2df9497438e20886858'
  name: SmartAccountProxy
  code: verified
  code_url: https://etherscan.io/address/0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac#code
  proxy_of: '0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  copies: 680
  family: c4d40d28600ff8774feaefb20bb255b9
  upgradeable: 'yes'
  admin: '0x83330e70e9ea0e14859bd835d27da0ef9f76bb6d'
value:
  usd: 496
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Move the funds out, or upgrade the wallet to logic with another key, before the owner account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  file: contracts/wallet/base/SignatureManager.sol
  lines:
  - 183
  - 190
  has: '!= owner'
  says: validateUserOp recovers the signature with ECDSA and compares the result with the stored owner only
  for:
  - action
  - admin
  - evidence-1
  - justification
  - what
- id: init
  source: '0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  file: contracts/wallet/SmartAccount.sol
  lines:
  - 44
  - 46
  has: 'require(getOwner() == address(0), "account: have set up");'
  says: Initialize sets the owner once, only while none is set
  for:
  - what
- id: onlyep
  source: '0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  file: contracts/wallet/SmartAccount.sol
  line: 40
  has: require(msg.sender == EntryPoint, "Not from entrypoint");
  says: validation and execution functions are callable only by the entry point
  for:
  - admin
  - what
- id: upgrade
  source: '0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  file: contracts/wallet/common/Singleton.sol
  lines:
  - 11
  - 12
  has: function updateImplement(address implement) external authorized {
  says: updateImplement replaces the wallet's logic and is 'authorized'
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: selfonly
  source: '0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  file: contracts/wallet/common/SelfAuthorized.sol
  line: 9
  has: require(msg.sender == address(this), "GS031");
  says: an 'authorized' function can be called only by the wallet itself
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: slot0
  storage: '0x2da74aad722b57a039d5e2df9497438e20886858'
  slot: '0x0'
  is: '0x0000000000000000000000003dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  says: the proxy runs SmartAccount at 0x3dbeb76d
  for:
  - proxy_of
  - upgradeable
- id: mastercopy
  call: '0x2da74aad722b57a039d5e2df9497438e20886858'
  fn: masterCopy()(address)
  args: []
  is: '0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac'
  says: the proxy names 0x3dbeb76d as its singleton
  for:
  - proxy_of
- id: owner
  call: '0x2da74aad722b57a039d5e2df9497438e20886858'
  fn: getOwner()(address)
  args: []
  is: '0x83330e70e9ea0e14859bd835d27da0ef9f76bb6d'
  says: the wallet's owner at the block
  for:
  - admin
  - evidence-1
  - justification
  - what
  - whose
- id: ownereoa
  code: '0x83330e70e9ea0e14859bd835d27da0ef9f76bb6d'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - whose
- id: nomodule
  storage: '0x2da74aad722b57a039d5e2df9497438e20886858'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'modules[0x1] points back to the sentinel: no module is enabled'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2da74aad722b57a039d5e2df9497438e20886858'
  is: '262398310102008171'
  says: the wallet holds about 0.26 ETH
  for:
  - what
  - whose
- id: ep-validate
  source: '0xdc5319815cdaac2d113f7f275bc893ed7d9ca469'
  file: contracts/@eth-infinitism-v0.4/EntryPoint.sol
  line: 491
  has: IAccount(sender).validateUserOp{
  says: the trusted entry point (verified, a standard v0.4 EntryPoint) calls the wallet only after the wallet's
    validateUserOp accepts the operation
  for:
  - notes
- id: bundlergate
  source: '0xdc5319815cdaac2d113f7f275bc893ed7d9ca469'
  file: contracts/core/EntryPointLogic.sol
  lines: [19, 23]
  has: called by illegal bundler
  says: "the entry point takes operations only from a listed bundler, or from any plain sender when opened to all"
  for: [what]
- id: unrestricted
  call: '0xdc5319815cdaac2d113f7f275bc893ed7d9ca469'
  fn: unrestrictedBundler()(bool)
  is: false
  says: "the entry point is not open to every bundler at the block"
  for: [what]
- id: ownernotbundler
  call: '0xdc5319815cdaac2d113f7f275bc893ed7d9ca469'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x83330e70e9ea0e14859bd835d27da0ef9f76bb6d'
  reverts_with: called by illegal bundler
  says: "the entry point refuses a bundle sent by the owner"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). This smart-account proxy (implementation 0x3dbeb76d)
    accepts only its stored owner''s ECDSA key, and only an upgrade signed by that owner can replace it, so funds
    lock if the owner''s account takes real code first; it holds about 0.26 ETH plus USDT. The refuter answered
    unsure on one point: whether the trusted entry point 0xdc531981 opens an unsigned path. The reader resolved
    it: the entry point''s verified source (Sourcify exact match) is the v0.4 EntryPoint, which runs an operation
    only after the wallet''s validateUserOp (line 491); check ep-validate added, and the point recorded as ruled
    out. No other change.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp requires ECDSA recovery to equal the fixed owner (SignatureManager.sol:183-190); updateImplement is self-only (SelfAuthorized.sol:9); owner, slot 0, no modules on node"
  claims: "3a7b4d8ce96f557475937f10e0b8f24cd61fc7bac4a2c1ed2cb71a906d229242"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "bc6710e87647fb47a1c5becfad437b60b90fea30c11fca4306bf24cff045eee9"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp compares the ECDSA recovery with the owner set at creation, and execute answers only the entry point. That entry point takes bundles only from listed bundlers while unrestrictedBundler is false, as at the block, and an empty bundle sent by the owner reverts with 'called by illegal bundler'. So the owner can't bundle its own operation and its wallet can't vouch first: no-vouch holds. The only way to change the logic is the wallet itself, through the same validation. All 22 checks re-ran ok."
  claims: "fde67aaeb481b8cae5a110277d2e5460431cbd2fbc4180358e4ca00f29f5dd0d"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "fde67aaeb481b8cae5a110277d2e5460431cbd2fbc4180358e4ca00f29f5dd0d"
related: []
---

## What happens

This smart wallet acts only through its entry point, when ECDSA recovers the owner set at creation. If the owner's account takes real code, every operation fails: only bundlers on an allow-list can send one and the owner isn't listed, so its wallet can't vouch first. The funds then lock.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac#code) recovers the operation's signature with ECDSA and fails it unless the result equals the stored owner.
- [updateImplement](https://etherscan.io/address/0x3dbeb76d9d9444d7db9dcf3799e17acd247f8fac#code), the only way to change the logic, can be called only by the wallet itself.

## Reviewer notes

### Mechanism

The proxy delegates every call to the singleton in storage slot 0 (SmartAccount at 0x3dbeb76d). SmartAccount.validateUserOp, callable only by its immutable EntryPoint 0xdc5319815cdaac2d113f7f275bc893ed7d9ca469, recovers the user operation's signature with OpenZeppelin ECDSA.recover (ecrecover, all gas forwarded) and returns SIG_VALIDATION_FAILED unless the result equals the stored owner (SignatureManager lines 183-190). isValidSignature does the same for ERC-1271 callers (line 237). The owner is written only by Initialize, once (SmartAccount lines 44-46, OwnerManager line 17); OwnerManager has no setter. updateImplement, enableModule, setFallbackHandler and setGuard are 'authorized': callable only by the wallet itself (SelfAuthorized line 9), which means through execTransactionFromEntrypoint after an owner-signed operation. So the owner key is replaced only by an owner-signed upgrade. At the block the owner 0x83330e70 has no code (nonce 0), no module is enabled (modules[0x1] = 0x1) and the wallet holds about 0.26 ETH plus USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; 680 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an owner with code: validateUserOp only compares the ECDSA result with the stored owner (SignatureManager lines 183-190).
- Ruled out: a direct call by the owner: execTransactionFromEntrypoint and its batch variants are onlyEntryPoint (SmartAccount line 40), the other setters are self-only.
- Ruled out: a module path that skips the signature: the module list is empty at the block (modules[0x1] = 0x1), and enableModule is self-only.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas; the dossier lists no replays for this family.
- Ruled out: the old row's 680 copies: this card is this address only; the other copies are their own rows.
- Ruled out: An unsigned path through the trusted entry point 0xdc531981: its verified source is the v0.4 EntryPoint with a bundler whitelist; it executes an operation only after the wallet's own validateUserOp (line 491), which checks the owner's ECDSA signature, so it adds no way to move funds without that signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5003: still `no-vouch`: only a listed bundler can send its operations, and the owner is not listed.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

