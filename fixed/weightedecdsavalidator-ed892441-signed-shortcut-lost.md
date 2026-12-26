---
id: weightedecdsavalidator-ed892441-signed-shortcut-lost
format: 2
title: Kernel guardians whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a guardian's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed89244160cfe273800b58b1b534031699dfeeee'
  name: WeightedECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7389
impact: liveness
action: Before moving a guardian's account to real code, replace it with renew, or vote by calling approve and use
  a paymaster.
evidence_level: source
checks:
- id: install
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 85
  - 95
  has: _addGuardians(_guardians, _weights, msg.sender);
  says: onInstall stores a guardian set for the calling account
  for:
  - what
  - whose
- id: sig-vote
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 161
  - 170
  has: VoteStorage storage vote = voteStatus[_callDataAndNonceHash][signer][_kernel];
  says: approveWithSig records a vote for each address ECDSA recovers
  for:
  - evidence-1
  - what
- id: op-sig
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 231
  - 245
  has: signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig[sig.length - 65:]);
  says: validateUserOp needs a guardian's ECDSA signature of the operation
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 293
  has: address signer = ECDSA.recover(hash, data[i * 65:(i + 1) * 65]);
  says: the account's ERC-1271 signatures are checked by ECDSA recovery of guardians
  for:
  - what
- id: revert
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 119
  - 122
  has: mstore(0x00, 0x8baa579f)
  says: an empty recovery reverts with InvalidSignature
  for:
  - what
- id: approve
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 141
  - 154
  has: VoteStorage storage vote = voteStatus[_callDataAndNonceHash][msg.sender][_kernel];
  says: approve records the vote of a guardian that calls it, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paymaster
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 246
  - 256
  has: if (userOp.paymasterAndData.length == 0 || address(bytes20(userOp.paymasterAndData[0:20])) == address(0))
    {
  says: an approved operation needs a guardian's signature unless it names a paymaster
  for:
  - action
  - justification
- id: renew
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 121
  - 139
  has: _addGuardians(_guardians, _weights, msg.sender);
  says: renew lets the account replace its guardian set
  for:
  - action
- id: in-use
  call: '0xed89244160cfe273800b58b1b534031699dfeeee'
  fn: isInitialized(address)(bool)
  args:
  - '0x868a664d6fb0b2ffef025a5b85287ce469eef090'
  is: true
  says: an account has this module set up at the block
  for:
  - evidence-2
  - whose
- id: guardian-eoa
  code: '0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba'
  is: empty
  says: the guardian recovered in that operation has no code at the block
  for:
  - evidence-2
- id: tx
  tx: '0x1bef4251f12b3d725eea29367f551c4006bd52dcb406e4c028d0c954ab000841'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a user operation validated by this module succeeded through the entry point
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed89244160cfe273800b58b1b534031699dfeeee'
  is: 0
  says: the module holds no ETH
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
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
- who: r-ed892441-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xed892441 is ZeroDev Kernel''s WeightedECDSAValidator module (verified): a guardian can vote
    by ECDSA signature through approveWithSig, or directly with approve; once an operation is approved it can pass
    with a paymaster and no signature. A guardian whose account takes real code loses only the signed vote. PQ-19,
    INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections. The guardian-set notice is this address''s
    rotate-signer row.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claims settled: op-sig/sig-vote/erc1271 recover guardian ECDSA and revert on empty recovery, while approve records msg.sender's vote; PQ-19 fits, no other finding filed"
  claims: "b5f0ba7bb86c47f1f785bc24a8ad6b0ede1aa4d283817eb53486c6c9c24efdb6"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "5301c63da7e2fe881e75290b27153b04d6273aeb1893f95c0067c4e89f6e43ab"
- who: "skylenet:T-01a29b68-1c7a-7552-a560-73446af9be3d, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers guardians before their code can vouch; approve is a direct msg.sender vote and a self-sent approveWithSig runs the guardian's code first, so only the signed shortcut is lost."
  claims: "868a64f426e20b677bbbd75ab46de857a068302b4d27509d1d3b41ea61734381"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "99768e57154f56aa66309cd53c88ea385328bdacdc7b9c16447adb241ba311d9"
related: [weightedecdsavalidator-ed892441-rotate-signer-before-migrating]
---

## What happens

A Kernel account's guardians approve its operations by ECDSA signature. If a guardian's account takes real code, it can send the operation to EntryPoint v0.7 itself, so its wallet runs first and vouches. It can also vote by approve, or by approveWithSig it sends itself.

## Evidence

- [approve](https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code) lets a guardian vote by its own call, beside the signed votes that approveWithSig and validateUserOp recover with ECDSA.
- [A user operation](https://etherscan.io/tx/0x1bef4251f12b3d725eea29367f551c4006bd52dcb406e4c028d0c954ab000841) of an account using this module, approved by one guardian's signature.

## Reviewer notes

### Mechanism

onInstall (lines 85-95) stores, per calling account, a list of guardians with weights, a threshold and a delay. approveWithSig (lines 156-178) recovers each 65-byte signature over Approve(callDataAndNonceHash) and records a vote for the recovered address. validateUserOp (lines 189-259) recovers guardian votes from the operation's signature and, for the last one, the guardian that signed the userOpHash; when a proposal is already approved it still recovers a guardian from the userOpHash unless the operation names a paymaster (lines 247-255). isValidSignatureWithSender (lines 280-304) accepts a hash when recovered guardians reach the threshold. Solady's recoverCalldata reverts with InvalidSignature when the precompile returns nothing, so under EIP-8151 a signature of a guardian with real code makes the call revert. approve (lines 141-154) records the vote of msg.sender with no signature, so such a guardian still votes; the operation then needs a paymaster or another guardian's ECDSA signature. renew (lines 121-139), called by the account, replaces the guardian set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: Solady's recoverCalldata gives the precompile all remaining gas (ECDSA.sol line 111).
- Ruled out: an ERC-1271 path for a guardian with code: none; an empty recovery reverts (ECDSA.sol lines 119-122).
- Ruled out: the address not in use: 1,001 recoveries in the two-week trace window; account 0x868a664d6fb0b2ffef025a5b85287ce469eef090 is initialized here at the block with two guardians of weight 100 and threshold 100.
- Ruled out: a failure with nobody migrating: the dossier lists no replay of this code, so a tight signed verification gas limit was not measured; the recovered guardians seen have no code at the block.
- Ruled out: funds held by the module: none; the accounts hold them.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
