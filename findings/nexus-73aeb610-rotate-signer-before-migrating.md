---
id: nexus-73aeb610-rotate-signer-before-migrating
format: 2
title: Nexus owner key to rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code without first becoming an ERC-1271 signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  name: Nexus
  project: biconomy
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000000000d41c0bf0063dba53343389cdb2c9c78#code
  proxy_of: "0x000000000d41c0bf0063dba53343389cdb2c9c78"
  copies: 981
  family: "0x4c9180880d2e3a04539ad1931eb7265d2c782c2f033846fe8ef3259ae418b493"
  upgradeable: "yes"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: no-vouch
action: Have the owner sign a user operation to add another owner, or make itself answer ERC-1271, before taking real code.
evidence_level: source
checks:
- id: accountid
  call: "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account names itself biconomy.nexus.1.2.0
  for:
  - what
  - name
- id: validator-init
  call: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  fn: isInitialized(address)(bool)
  args:
  - "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  is: "true"
  says: the default validator, OwnableValidator, is initialized for this account
  for:
  - what
- id: threshold
  call: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  fn: threshold(address)(uint256)
  args:
  - "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  is: "1"
  says: OwnableValidator needs one signature for this account
  for:
  - evidence-1
  - what
- id: owners
  call: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  fn: getOwners(address)(address[])
  args:
  - "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  is:
  - "0x7ebbc5a6dfdd3b309671b1a851aa5b886c4c7ec6"
  says: the only owner is 0x7ebb...7ec6
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: owner-code
  code: "0x7ebbc5a6dfdd3b309671b1a851aa5b886c4c7ec6"
  is: empty
  says: the owner has no code at the block
  for:
  - justification
  - whose
- id: owner-nonce
  nonce: "0x7ebbc5a6dfdd3b309671b1a851aa5b886c4c7ec6"
  is: 0
  says: the owner has sent no transaction
  for:
  - notes
- id: v-userop
  source: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 258
  - 270
  has: bool isValid = _validateSignatureWithConfig( userOp.sender, ECDSA.toEthSignedMessageHash(userOpHash), userOp.signature );
  says: validateUserOp checks the operation against the account's configured owners
  for:
  - evidence-1
  - what
- id: v-sig
  source: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 368
  - 387
  has: address[] memory signers = CheckSignatures.recoverNSignatures(hash, data, _threshold);
  says: each signature is recovered by ECDSA, or by asking a 20-byte signer through ERC-1271 for a contract-signature entry
  for:
  - evidence-1
  - justification
  - what
- id: v-ecdsa
  source: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  file: node_modules/@rhinestone/checknsignatures/src/CheckNSignatures.sol
  lines:
  - 56
  - 63
  has: "_signer = ECDSA.tryRecover({ hash: ECDSA.toEthSignedMessageHash(dataHash), v: v - 4, r: r, s: s });"
  says: a v below 31 recovers the owner by plain ECDSA; only v==0 asks a signer contract through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: v-transfer
  source: "0x000000000013fdb5234e4e3162a810f54d9f7e98"
  file: src/OwnableValidator/OwnableValidator.sol
  lines:
  - 182
  - 189
  has: function addOwner(address owner) external {
  says: the account can add or remove an owner by calling the validator itself
  for:
  - action
  - evidence-2
- id: nx-execute
  source: "0x000000000d41c0bf0063dba53343389cdb2c9c78"
  file: contracts/Nexus.sol
  line: 150
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook {
  says: execute is callable only by the EntryPoint, through a validated user operation
  for:
  - notes
- id: nx-installmodule
  source: "0x000000000d41c0bf0063dba53343389cdb2c9c78"
  file: contracts/Nexus.sol
  line: 232
  has: function installModule(uint256 moduleTypeId, address module, bytes calldata initData) external payable virtual override onlyEntryPointOrSelf {
  says: installing a module needs the EntryPoint or the account itself, not a plain owner call
  for:
  - notes
- id: executor
  call: "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - "0x0000000000000000000000000000000000000001"
  - "20"
  is:
  - - "0x00000000005ad9ce1f5035fd62ca96cef16adaaf"
  - "0x0000000000000000000000000000000000000001"
  says: the account has one installed executor, a Rhinestone intent-filler module
  for:
  - notes
- id: executor-gate
  call: "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  data: "0xbc325d1f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002"
  from: "0x7ebbc5a6dfdd3b309671b1a851aa5b886c4c7ec6"
  reverts: true
  says: even the owner cannot call the installed executor's no-signature path; it answers only a fixed operator
  for:
  - notes
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x73aeb61099059ad59d0bb705ddd8cff319e45250"
  is: "992986330782686"
  says: the account holds 0.000993 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: team
  source: "0x000000000d41c0bf0063dba53343389cdb2c9c78"
  file: "contracts/Nexus.sol"
  line: 13
  has: 'security@biconomy.io'
  says: 'the implementation''s verified source gives Biconomy''s security contact'
  for: [notes]
- id: team-line
  source: "0x000000000d41c0bf0063dba53343389cdb2c9c78"
  file: contracts/Nexus.sol
  line: 12
  has: "developed by Biconomy."
  says: the verified source says the suite was developed by Biconomy
  for: [project]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OwnableValidator (threshold 1) recovers the stored owner by ECDSA; execute is EntryPoint-only and addOwner self-only, so the owner has no direct path; checks ok."
  claims: "3d7f94b170024d57dfa1267b780c975872f19abf5af909e02dcec0f3b416ab40"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "4e2e58f7a3d9d2b8964bafc967ee990ecf3f555a5a53504fefa94c51fca33ea7"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner's ECDSA signature authorises a user operation; the verified source says the suite was developed by Biconomy, backing the project"
  claims: "a64afdb372af9bbe41ec9791b3d2df585b0880194b1eb983ca3e2b31846d15ca"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "9265c4a5f8516b43ee78e92969de356b6646f967b1e87a7126f744ffffc83c79"
related: []
---

## What happens

This Nexus account runs user operations through OwnableValidator, needing one owner's ECDSA signature. If the owner's account takes real code, its signatures stop counting and funds lock; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- [OwnableValidator](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) needs the owner's signature, by ECDSA or by asking a named signer contract through ERC-1271.
- [addOwner](https://etherscan.io/address/0x000000000013fdb5234e4e3162a810f54d9f7e98#code) lets the account replace or add an owner, but only the account itself can call it.
- The [account](https://etherscan.io/address/0x73aeb61099059ad59d0bb705ddd8cff319e45250) holds 0.000993 ETH; its one installed executor answers only a fixed Rhinestone operator, not the owner.

## Reviewer notes

### Mechanism

The address is a 107-byte proxy of Nexus 1.2.0 (0x0000...9c78), whose immutable default validator is OwnableValidator (0x0000...9e98). OwnableValidator is initialized for this account (threshold 1, owner 0x7ebb...7ec6). validateUserOp (258-268) and isValidSignatureWithSender both end in CheckSignatures.recoverNSignatures: a signature byte v of 27/28 (or 31/32 for an eth-signed hash) recovers the owner by plain ECDSA (CheckNSignatures 56-63); only v==0 treats the entry as a 20-byte signer address plus a nested signature it asks through ERC-1271. A second validator, SmartSessionEmissary, is also installed, but its session validator is this same OwnableValidator, so it rests on the same owner. Nexus's execute is onlyEntryPoint only (nx-execute); installModule needs the EntryPoint or the account itself (nx-installmodule), so an owner cannot move funds or change modules by a plain call. The one installed executor, a Rhinestone intent-filler (0x0000...daaf), has a no-signature path (executeOpsWithoutSignature) gated to a fixed operator address, not the owner (executor-gate): it gives no owner-controlled direct call. The owner 0x7ebb...7ec6 has no code and nonce 0.

### Checks

- Team: line 13 of contracts/Nexus.sol in the implementation's verified source reads "Learn more at https://biconomy.io. To report security issues, please contact us at: security@biconomy.io".
- Header facts: this address alone, at block 26,590,000; 981 addresses run this code.
- Ruled out: a direct-call route for the owner (which would make this a lost shortcut, PQ-19): execute needs the EntryPoint; installModule needs the EntryPoint or the account itself; the installed executor's no-signature path answers only a fixed operator, and the owner's own call to it reverts (executor-gate).
- Ruled out: not affected under an ERC-1271-first reading (PQ-13): OwnableValidator tries ECDSA first for v in 27/28/31/32; only a different signature byte (v==0) asks a named signer through ERC-1271, and the owner itself is a plain address with no code, so that branch is not in use; a plain-ECDSA owner whose account later takes code without becoming such a signer loses its only path.
- Ruled out: an own-key (PQ-20) reading: the compared value is the validator's stored owner, not the address the code runs at.
- Ruled out: the family's richest account 0xc43b45e1a11a384bcb1ce5db13d8c56a085af495: its default validator is not initialized (threshold 0) and it has no other validator, only an OwnableExecutor whose separate owner calls it directly with no signature at all; nothing there ever recovers an ECDSA signature, so EIP-8151 does not touch it, and it is left out of this family's notice.

### History

- 2026-12-09: scaffolded and judged from the verified source and on-chain calls.
- 2026-12-09: team biconomy confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
