---
id: contract-b5bc367e-fixed-signer
format: 2
title: Smart account loses its only signing path if its session key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the session key's account takes real code; the account has no other validator to fall
  back on.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5bc367e74815b073582dbd7f264009f9f3dee12'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5bc367e74815b073582dbd7f264009f9f3dee12#code
  proxy_of: '0x3c35c20cd5c03dcbca1d0527164205288ca70b93'
  copies: 987
  family: 04f08e7d474ea3ffd66f72c7dc68cde9
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before the key's account takes real code, have the smart account install a validator with another key through
  its manager.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x3c35c20cd5c03dcbca1d0527164205288ca70b93'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls precompile 1 (ecrecover) with all gas, Solidity's ecrecover sequence
  for:
  - evidence-1
  - justification
  - what
- id: subject
  call: '0xb5bc367e74815b073582dbd7f264009f9f3dee12'
  fn: subject()(bytes)
  is: '0x07c829700924657e3021aaa262b0e525481a8086'
  says: the stored session key
  for:
  - justification
  - what
- id: initlock
  call: '0xb5bc367e74815b073582dbd7f264009f9f3dee12'
  data: '0x439fab9100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf92ee8a9'
  says: initialize, which sets the key, cannot run again (InvalidInitialization)
  for:
  - justification
  - what
- id: installed
  call: '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args:
  - 1
  - '0xb5bc367e74815b073582dbd7f264009f9f3dee12'
  - 0x
  is: true
  says: the smart account has this module installed as a validator
  for:
  - what
  - whose
- id: acctid
  call: '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  fn: accountId()(string)
  is: okx.v3
  says: the account names itself an OKX v3 smart account
  for:
  - whose
- id: keycode
  code: '0x07c829700924657e3021aaa262b0e525481a8086'
  is: empty
  says: the session key's account has no code at the block
  for:
  - what
- id: keynonce
  nonce: '0x07c829700924657e3021aaa262b0e525481a8086'
  is: 0
  says: the session key has never sent a transaction
  for:
  - notes
- id: tx
  tx: '0x0e52c1e657eba6f834ee13875de0029af2aab66b55711994df7f7fda6ab52d01'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the EntryPoint transaction that deployed the account and ran its first operation through this session
  for:
  - evidence-2
- id: opnonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  - '1037524616710319358204606278974104039919848386066'
  is: '19138951074628857647324572502454299462766640954398858219626122182657'
  says: one operation of the account has used this module's nonce key
  for:
  - evidence-2
- id: default-validator
  call: '0x14ebc92037ae6ffe5ad75e4025c3699ab39b1d85'
  fn: defaultValidator()(address)
  is: '0xb5bc367e74815b073582dbd7f264009f9f3dee12'
  says: the account's Authentication Manager names this module its default validator
  for:
  - justification
  - what
- id: current-session
  call: '0x14ebc92037ae6ffe5ad75e4025c3699ab39b1d85'
  fn: currentSession()(address)
  is: '0xb5bc367e74815b073582dbd7f264009f9f3dee12'
  says: this module is the account's current session
  for:
  - what
- id: session-0
  call: '0x14ebc92037ae6ffe5ad75e4025c3699ab39b1d85'
  data: '0x0f1dae770000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000b5bc367e74815b073582dbd7f264009f9f3dee120000000000000000000000000000000000000000000000000000000067922e5b'
  says: the first entry of the manager's session list is this module, started 2025-01-23
  for:
  - evidence-2
  - what
- id: one-session
  call: '0x14ebc92037ae6ffe5ad75e4025c3699ab39b1d85'
  data: '0x0f1dae770000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: there is no second entry in the session list
  for:
  - justification
  - what
- id: mgr-account
  call: '0x14ebc92037ae6ffe5ad75e4025c3699ab39b1d85'
  fn: smartAccount()(address)
  is: '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  says: the manager serves this smart account
  for:
  - action
- id: mgr-only-account
  call: '0x14ebc92037ae6ffe5ad75e4025c3699ab39b1d85'
  data: '0x48135bf8000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa48072d4'
  says: the manager's installValidator reverts for any caller but the smart account
  for:
  - action
  - what
- id: mgr-install
  bytecode: '0x6b32ff882b07be4c2b669267ebf52b43f8ff3e1c'
  has: 6348135bf8
  says: the manager's code dispatches installValidator(address,bytes) (0x48135bf8)
  for:
  - action
- id: acct-exec
  call: '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf0ac0a75'
  says: the account's execute refuses an outside caller, so the account acts only through a validated operation
  for:
  - what
- id: ep-deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  is: 2379197474412849
  says: the account's EntryPoint deposit, which only the account can withdraw
  for:
  - what
  - whose
- id: acct-modinst
  logs: '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  topic: '0xd21d0b289f126c4b473ea641963e766833c2f13866e4ff480abd787c100ef123'
  from: 21687030
  to: 26438999
  count: 0
  says: the account emitted no ModuleInstalled(uint256,address) from its deployment to the block
  for:
  - evidence-2
  - justification
  - what
- id: acct-recmod
  logs: '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  topic: '0x6cfe7eb4ddea48bed2901168a3eda97a7c9ab17b5ce9230670b19cbdd632af44'
  from: 21687030
  to: 26438999
  count: 0
  says: the account emitted no RecoveryModuleInstalled(address) from its deployment to the block
  for:
  - justification
  - what
- id: acct-recover
  logs: '0x695ea2c527512163bb8b9de146602b4d9cacee23'
  topic: '0x547266468bc24c6575137f2aa5eb4dd8c4f64d769b37a2273132d2169939d244'
  from: 21687030
  to: 26438999
  count: 0
  says: the account emitted no Recover(address,bytes) from its deployment to the block
  for:
  - what
- id: mgr-init
  logs: '0x14ebc92037ae6ffe5ad75e4025c3699ab39b1d85'
  topic: '0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2'
  from: 21687030
  to: 26438999
  count: 1
  says: the manager was initialized once, at the account's deployment, and the scan reads its logs
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5bc367e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 and title: the module is the account''s default validator and its only session ever (manager
    defaultValidator and currentSession = this address, one entry in the session list), so the card should say the
    smart account loses its only known signing path, not just ''a session''.; action: left empty for a notice; the
    card should say what the holder does first (through the account, which alone drives the manager, start a new
    session with another key before migrating) or list it as a question, and (the card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified session-validator clone, the default validator and only session of OKX smart account 0x695ea2c5;
    it checks one fixed session key 0x07c82970 with ECDSA only. Candidate INFORMATIONAL PQ-17 (fixed-signer). Refuter
    objections resolved from logs: topic-filtered node scans in 10,000-block windows (ModuleInstalled, RecoveryModuleInstalled,
    Recover: 0 logs from deployment to the block) and XATU logs and storage diffs show no other validator or recovery
    path was ever added, so impact is funds-locked if the key migrates unprepared, and the action is to install
    a validator with another key first. whose users. Open: who holds the key; token holdings unread.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: subject, initlock, default-validator, one-session, mgr-only-account and acct-exec hold at the block; the account emitted no ModuleInstalled/Recover since deployment (its code has those events)"
  claims: "05e4d302e52f4341e611452a48868eb662ed84425a2893a78767cf2928d0a8ca"
- who: "skylenet:T-01a2a539-a197-7707-a85c-246592eaa32d, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: whoever holds the session key bundles the account's operation itself: it sends handleOps to the EntryPoint v0.7, which takes it from a caller with code, from its own wallet, whose code vouches for the operation's signature first; that operation can install a validator with another key through the manager. Who holds the key stays this card's question."
related: []
---

## What happens

This module is the default validator and only session of a smart account; it checks one key, fixed at creation, by ECDSA only. No other validator or recovery module was ever added. If the key's account takes real code, the account cannot sign and its EntryPoint deposit is stuck.

## Evidence

- The [code](https://etherscan.io/address/0x3c35c20cd5c03dcbca1d0527164205288ca70b93#code) recovers the signer with the ECDSA precompile.
- The account's [deployment](https://etherscan.io/tx/0x0e52c1e657eba6f834ee13875de0029af2aab66b55711994df7f7fda6ab52d01), in January 2025, set this session up; no module was installed after it.

## Reviewer notes

### Mechanism

The address is a minimal clone of unverified code at 0x3c35c20c. Read from bytecode: validateUserOp and isValidSignatureWithSender check the session window, recover a 65-byte signature with one STATICCALL to the ecrecover precompile and compare the result with the stored subject 0x07c82970. initialize ran once (a second call reverts InvalidInitialization); nothing rewrites the subject. The smart account 0x695ea2c5 (accountId okx.v3) has it installed as a validator. Its Authentication Manager 0x14ebc920 (a clone of unverified 0x6b32ff88) names it defaultValidator and currentSession, and its session list has one entry. The manager obeys only the account (installValidator and recover revert 0xa48072d4 for anyone else); the account's execute and installModule run only for the EntryPoint or itself, so every new validator, executor or recovery module needs a user operation signed by this key. If the key's account takes real code, nothing can sign for the account, and its EntryPoint deposit (2,379,197,474,412,849 wei) and anything sent to it later cannot move.

### Checks

- Header facts: this address alone, at block 26,438,999; 987 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the runtime code has a single STATICCALL (to the precompile); 0x1626ba7e appears only as a return value.
- Ruled out: a fixed gas amount: the STATICCALL forwards GAS.
- Ruled out: a replay: the family's replay 0xe4274c73 is another clone's transaction and is not cited for this account.
- Ruled out: the session key already being a contract: the key 0x07c82970 has no code and nonce 0 at the block.
- Ruled out: another validator, executor or recovery module: from the account's deployment (block 21,687,030) to block 26,438,999 the account emitted no ModuleInstalled, RecoveryModuleInstalled or Recover event and the manager only its one Initialized; Xatu's mainnet logs show the three contracts emitted nothing but Initialized in that range, and its storage diffs show the account, the manager and this module changed storage only in the deployment block.
- Ruled out: a recovery module or executor set in the manager at deployment: the manager's storage written then holds the account, this module (twice), the session entry, the initializer flag, slot 8 = 1 and the fallback handler 0x66651103 (getFallbackHandler), which isRecoveryModule and executors report as neither.

### Questions

- Who holds the session key 0x07c829700924657e3021aaa262b0e525481a8086 (the user, OKX, or an app)?
- Does the account hold any token at the block? It holds 0 ETH and Etherscan's token lists are empty, but no balanceOf was read, so the card names only the EntryPoint deposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4943: covered by the amended EIP-8151, moved to fixed/.
