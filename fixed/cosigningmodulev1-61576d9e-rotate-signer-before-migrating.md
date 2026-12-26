---
id: cosigningmodulev1-61576d9e-rotate-signer-before-migrating
format: 2
title: Wallet owners are locked out if their keys' accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  name: CosigningModuleV1
  code: verified
  code_url: https://etherscan.io/address/0x61576d9ef23514bfe6f080e22ccfff473cf11a1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14ae3b4df0d4e69e8602d8f0ac42b54a1c0f2391'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 27
impact: funds-locked
action: Tell wallet owners to withdraw or replace their key before their accounts take real code; a key change needs
  a cosigner set first.
evidence_level: source
checks:
- id: validation
  source: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  file: contracts/bleap/CosigningModuleV1.sol
  line: 78
  has: function checkUserOpSignature(bytes32 id, PackedUserOperation calldata userOp, bytes32 userOpHash) external payable override returns (uint256)
  says: both signature paths run in checkUserOpSignature, the wallet's ERC-4337 validation of a user operation
  for:
  - what
  - justification
- id: checksig
  source: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  file: contracts/bleap/CosigningModuleV1.sol
  lines:
  - 225
  - 233
  has: if (signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig)) {
  says: a signature counts only if its ECDSA recovery equals the stored key
  for:
  - evidence-1
  - justification
  - what
- id: install
  source: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  file: contracts/bleap/CosigningModuleV1.sol
  lines:
  - 139
  - 149
  has: signers[msg.sender][id] = address(bytes20(_data[0:20]));
  says: each wallet installs and uninstalls its own owner key
  for:
  - action
  - justification
  - what
  - whose
- id: slowpath
  source: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  file: contracts/bleap/CosigningModuleV1.sol
  lines:
  - 172
  - 177
  has: return _checkSignature(signer, userOpHash, userOp.signature[:65]);
  says: after the timelock the slow path checks the wallet's own key
  for:
  - justification
  - what
- id: notself
  source: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  file: contracts/bleap/CosigningModuleV1.sol
  lines:
  - 166
  - 170
  has: if(target == msg.sender) {
  says: the slow path refuses calls to the wallet itself, so it cannot change the wallet's key
  for:
  - action
- id: cospath
  source: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  file: contracts/bleap/CosigningModuleV1.sol
  lines:
  - 216
  - 222
  has: return _checkSignature(prevCosigner, userOpHash, signature[65:130]);
  says: a co-signature needs the cosigner or the previous cosigner
  for:
  - what
- id: setcos
  source: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  file: contracts/bleap/CosigningModuleV1.sol
  lines:
  - 108
  - 114
  has: function setCosigner(address _newCosigner) external onlyOwner {
  says: the owner sets the cosigner
  for:
  - action
  - justification
- id: owner
  call: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  fn: owner()(address)
  is: '0x14ae3b4df0d4e69e8602d8f0ac42b54a1c0f2391'
  says: the module owner
  for:
  - notes
- id: safe
  call: '0x14ae3b4df0d4e69e8602d8f0ac42b54a1c0f2391'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - notes
- id: cosigner
  call: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  fn: cosigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no cosigner is set at the block
  for:
  - action
  - what
- id: prevcos
  call: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  fn: prevCosigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no previous cosigner is set at the block
  for:
  - what
- id: timelock
  call: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  fn: timelockForSlowWithdraw()(uint256)
  is: '86400'
  says: the slow-withdrawal timelock is 86,400 seconds, 24 hours
  for:
  - what
- id: no1271
  bytecode: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - what
- id: rootval
  call: '0x4d3b1cba4b0b003ede6b6273687c7338f6cc108c'
  fn: rootValidator()(bytes21)
  is: '0x02f0d3f5b200000000000000000000000000000000'
  says: this wallet's root validation is permission 0xf0d3f5b2
  for:
  - evidence-2
  - what
  - whose
- id: permcfg
  call: '0x4d3b1cba4b0b003ede6b6273687c7338f6cc108c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000061576d9ef23514bfe6f080e22ccfff473cf11a1a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  says: 'permissionConfig(0xf0d3f5b2): that permission''s signer is this module, with no policies'
  data: '0xc3e58978f0d3f5b200000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-2
  - what
  - whose
- id: signer
  call: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  fn: signers(address,bytes32)(address)
  args:
  - '0x4d3b1cba4b0b003ede6b6273687c7338f6cc108c'
  - '0xf0d3f5b200000000000000000000000000000000000000000000000000000000'
  is: '0xc8f3b1e2c09914f65f5f4ac746cbf302232e4c3e'
  says: the wallet's stored owner key
  for:
  - evidence-2
- id: triggered
  call: '0x61576d9ef23514bfe6f080e22ccfff473cf11a1a'
  fn: triggeredSlowWithdrawals(address)(uint256)
  args:
  - '0x4d3b1cba4b0b003ede6b6273687c7338f6cc108c'
  is: '1794790103'
  says: the wallet's slow withdrawal was triggered
  for:
  - evidence-2
- id: tx
  tx: '0x72d54332577e5328d95ec4facc53c5eb997c4be0ca107fa3a4ed8fd0fb890703'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the wallet's user operation succeeded through the entry point
  for:
  - evidence-2
- id: keycode
  code: '0xc8f3b1e2c09914f65f5f4ac746cbf302232e4c3e'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - notes
- id: replay
  replay: '0x72d54332577e5328d95ec4facc53c5eb997c4be0ca107fa3a4ed8fd0fb890703'
  run: eip8151
  ok: true
  says: the slow withdrawal still succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: "entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x000000000000000000000000ff9e1304edd97be438cfee3ed90ae5ac55a98e71"]
  from: 26135674
  to: 26135674
  min: 1
  says: "EntryPoint v0.7 ran an operation of an account that uses it"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-61576d9e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoSigningModuleV1 (verified): checks each wallet''s stored owner key (signers[wallet][id], lines
    139-143) with ECDSA only, no ERC-1271 selector in either form. The co-signed path (line 212) and the slow withdrawal
    (line 177, after the 24-hour timelock) both need that key, and the slow path refuses calls to the wallet itself
    (lines 166-170), so replacing the key needs the module owner (a Safe) to set a cosigner first; the cosigner
    is zero at the block. funds-locked under the migration-notice rule. The EIP-8151 replay of the slow withdrawal
    succeeds. Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on
    every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature (225-233) uses ECDSA.recover only; cosigner and prevCosigner zero so only the timelocked slow path, which needs the owner key signature and refuses self-calls (168)."
  claims: "cb68290b3fb55dce7149972bcae7309505772b764d60cd580b4912bbe4560271"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signature paths run in checkUserOpSignature (validation, line 78), the wallet's ERC-4337 validation, recovering the wallet's stored owner key, a separate account (checksig, signer), so that key's code cannot run first to vouch: unfixed no-vouch, as ruled for 4337 validation of a signer that is not the sender. Every check re-ran ok."
  claims: "21e7dc5345b402a55fac3c2430d328310ce5997c3566f7bb65ab67c6f47a3419"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "3da98a74e0f25aa7b080059f98d929641bcbc35bf675224795345d3fa0782ad2"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "21e7dc5345b402a55fac3c2430d328310ce5997c3566f7bb65ab67c6f47a3419"
related: []
---

## What happens

This module signs for smart wallets: each stores its owner's key, checked by ECDSA in validation. No cosigner is set, so only the slow withdrawal works. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x61576d9ef23514bfe6f080e22ccfff473cf11a1a#code) compares the wallet's stored owner key with ECDSA recoveries only.
- [A slow withdrawal](https://etherscan.io/tx/0x72d54332577e5328d95ec4facc53c5eb997c4be0ca107fa3a4ed8fd0fb890703) of a wallet whose root validator is this module, signed by its owner key.

## Reviewer notes

### Mechanism

checkUserOpSignature (lines 78-88) takes a 130-byte co-signature or a 65-byte slow-withdrawal signature. Both need the wallet's stored key signers[wallet][id] (lines 176-177, 212), set by the wallet at install (139-143). _checkSignature (225-233) recovers with Solady ECDSA.recover, which reverts on a bad signature, and compares. The co-signature also needs cosigner or prevCosigner (217-222); both are zero at the block, so that path fails until the owner (a 2-of-3 Safe) calls setCosigner (108-114). The slow path needs triggerSlowWithdraw by a direct call from the key's address (55-58, 127-131), a 86,400-second timelock (204-207), a single execute call, and a target other than the wallet (168), so the wallet cannot reinstall its own key through it. Wallet 0x4d3b1cba has this module as its root permission with signer 0xc8f3b1e2 (an EOA); its transaction at block 26,434,193 moved USDC by the slow path. Under EIP-8151 an owner key whose account has real code recovers nothing, so neither path accepts it; the direct trigger call still works but nothing can follow it. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Amended EIP-8151: the owner key is recovered only in checkUserOpSignature (line 78), during the wallet's ERC-4337
  validation, with the wallet as the sender and the key a separate account, so the key's own code cannot run first and
  that is not the sender.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _checkSignature (lines 225-233) only recovers with ECDSA; the code holds 0x1626ba7e only as the module's own return value (Constants line 69), and 0x0b135d3f is absent.
- Ruled out: a break with nobody migrating: the slow-withdrawal transaction replays successfully under EIP-8151, and ECDSA.recover forwards all gas.
- Ruled out: the cosigner as the key at risk: it is unset at the block, so no cosigner signature is checked today; the owner Safe can set one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #3445: kept with unfixed: no-vouch; the key is recovered in user-operation validation.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.
