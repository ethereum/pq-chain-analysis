---
id: dapplogic-847f5abb-rotate-signer-before-migrating
format: 2
title: Retired wallet dapp logic would refuse dapp keys moved to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a dapp key's account moves to real code; the logic is retired, but its owner can re-enable
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x847f5abba6a36c727ecff76784ee3648ba868808'
  name: DappLogic
  code: verified
  code_url: https://etherscan.io/address/0x847f5abba6a36c727ecff76784ee3648ba868808#code
  copies: 3
  family: d2a49acee76d627d007db1b13f654321
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep this logic unauthorized, or have users replace their dapp key before moving that key's account to real
  code.
evidence_level: source
checks:
- id: key
  source: '0x847f5abba6a36c727ecff76784ee3648ba868808'
  file: DappLogic.sol
  line: 1079
  has: address dappKey = accountStorage.getKeyData(account, DAPP_KEY_INDEX);
  says: enter() reads the account's stored key at index 3
  for:
  - evidence-1
  - what
- id: verify
  source: '0x847f5abba6a36c727ecff76784ee3648ba868808'
  file: DappLogic.sol
  line: 1082
  has: verifySig(dappKey, _signature, signHash);
  says: enter() requires an ECDSA signature of that stored key
  for:
  - evidence-1
  - what
- id: compare
  source: '0x847f5abba6a36c727ecff76784ee3648ba868808'
  file: DappLogic.sol
  lines:
  - 932
  - 936
  has: require(recoveredAddr == _signingKey, "signature verification failed");
  says: the recovered address must equal the stored key; there is no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: invoke-guard
  source: '0x847f5abba6a36c727ecff76784ee3648ba868808'
  file: DappLogic.sol
  line: 328
  has: require(LogicManager(manager).isAuthorized(msg.sender), "not an authorized logic");
  says: an account runs invoke() only for a logic its manager authorizes
  for:
  - what
- id: account-manager
  call: '0x67913a00a459fcd41cbf4124a887e8d8de0742c0'
  fn: manager()(address)
  is: '0xDF8aC96BC9198c610285b3d1B29de09621B04528'
  says: an account that used this logic in 2020 has manager 0xdf8ac96b
  for:
  - evidence-2
  - justification
  - what
- id: used
  tx: '0x165015c19c98e5301616e1439689e7f591c846ea7877e52c02e8bf9793364f43'
  to: '0x847f5abba6a36c727ecff76784ee3648ba868808'
  ok: true
  says: a 2020 enter() call to this logic succeeded
  for:
  - evidence-2
- id: auth-log
  logs: '0xdf8ac96bc9198c610285b3d1b29de09621b04528'
  topic: '0xf677364f82453356cbdb639e0d1fb45859ab6e7fd51bb90090f90f99a9c8d131'
  topics:
  - '0x000000000000000000000000847f5abba6a36c727ecff76784ee3648ba868808'
  from: 9597213
  to: 9597213
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000001'
  says: manager 0xdf8ac96b logged UpdateLogicDone(this logic, true) at block 9,597,213
  for:
  - evidence-2
- id: not-authorized
  call: '0xdf8ac96bc9198c610285b3d1b29de09621b04528'
  fn: isAuthorized(address)(bool)
  args:
  - '0x847f5abba6a36c727ecff76784ee3648ba868808'
  is: false
  says: manager 0xdf8ac96b does not authorize this logic at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager-owner
  call: '0xdf8ac96bc9198c610285b3d1b29de09621b04528'
  fn: owner()(address)
  is: '0x2355071753c957036707558e6Ba56a72B5C70411'
  says: the manager's owner, who can submit updates, is 0x23550717
  for:
  - justification
  - what
- id: multisig-required
  call: '0x2355071753c957036707558e6ba56a72b5c70411'
  fn: required()(uint256)
  is: 4
  says: the owner is a multisig that needs 4 confirmations
  for:
  - justification
  - what
- id: multisig-owner-live
  nonce: '0xd08a079cb9c6c91e15875adaff8031a41cb8c0d6'
  min: 217
  says: one of the multisig's owners has sent 217 transactions
  for:
  - justification
  - what
- id: setkey-storage
  bytecode: '0xadc92d1fd878580579716d944ef3460e241604b7'
  has: 6352d43b46
  says: AccountStorage has setKeyData(address,uint256,address)
  for:
  - action
- id: setkey-logic
  bytecode: '0x205dc661ee6946319ebb0698a017bcc20549910f'
  has: 6352d43b46
  says: a logic the manager authorizes now holds the setKeyData selector, so it can rewrite stored keys
  for:
  - action
- id: setkey-logic-authorized
  call: '0xdf8ac96bc9198c610285b3d1b29de09621b04528'
  fn: isAuthorized(address)(bool)
  args:
  - '0x205dc661Ee6946319ebb0698A017BCc20549910F'
  is: true
  says: that logic is authorized at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-847f5abb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Wallet DappLogic, retired: enter() accepts only an ECDSA signature of each account''s stored dapp
    key (no ERC-1271, no direct path), so moved from PQ-19 to PQ-17, INFORMATIONAL. The manager 0xdf8ac96b authorized
    it in 2020 and does not at the block; its 4-of-6 multisig owner could re-authorize it after its delay. Users
    can replace keys through the logic the manager authorizes now. Correction: the author first named the wrong
    manager and left it a question; the reader''s XATU leads settled it. Refuter agrees.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "e8287726183e884e4c492e92ff1669b340da4c1fa51de3cd8d8db2e03c9f84b7"
related: []
---

## What happens

This wallet logic runs an account's calls when the account's stored dapp key signs them with ECDSA; a key whose account takes real code stops counting (an EIP-7702 delegation still works). It is retired: the accounts' logic manager no longer authorizes it, but the manager's 4-of-6 owner could again.

## Evidence

- [enter](https://etherscan.io/address/0x847f5abba6a36c727ecff76784ee3648ba868808#code) requires an ECDSA signature of the account's stored key at index 3, with no ERC-1271 branch.
- The accounts' [logic manager](https://etherscan.io/address/0xdf8ac96bc9198c610285b3d1b29de09621b04528) authorized it in 2020 and does not authorize it now.

## Reviewer notes

### Mechanism

enter(_data, _signature, _nonce) takes the account from the first argument of _data, reads its key at index 3 from AccountStorage 0xadc92d1f…04b7 (line 1079), checks the key's nonce, and requires recover(signHash, signature) to equal that key (lines 932-936, 1082); then it calls itself with _data, and callContract or callMultiContract call Account.invoke, which runs only for a logic the account's manager authorizes (line 328). An account seen using it in 2020 (0x67913a00…42c0, tx 0x165015c1…) has manager 0xdf8ac96b…4528, which logged the proposal (block 9,571,133) and the authorization (block 9,597,213) of this logic, and at the block no longer authorizes it and has nothing pending for it. Its owner is a 4-of-6 multisig whose owners have sent transactions, so submitUpdate followed by triggerUpdateLogic after the pending time (345,600 s) could re-authorize it. AccountStorage has setKeyData, callable only by authorized logics; two logics the manager authorizes now (0x205dc661…910f, 0xdc4a5151…a275) contain its selector, so a stored key can be rewritten.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a direct call doing the same act: enter() is the only entry and callContract/callMultiContract accept only self-calls (allowSelfCallsOnly), so the old root issue (a signed shortcut beside a direct call) does not fit; the stored, replaceable key makes it a rotate-before-migrating notice.
- Ruled out: closed for good: no manager authorizes it at the block, but the manager's owner multisig is live and can re-authorize it, so the card states the dormancy instead of removing it.
- Ruled out: an ERC-1271 path for keys with real code: verifySig has none (lines 932-936).
- Ruled out: manager 0xe667cf33…3172, named in an earlier draft, shares the storage but is not the manager of the account seen using this logic; it does not authorize it either.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
