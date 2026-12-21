---
id: contract-e6baf179-rotate-signer-before-migrating
format: 2
title: A keeper-gated validator's key stops validating once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the recovered key's account takes real code; how the key is stored is
  not established.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe6baf1794013366a395f9f49145f7b7277903434'
  name:
  project:
  label:
  code: decompiled
  code_url: code/56dcbd6980569dcee70120b75cea4188115bd3d4b1d5dea5cb39da3087ab7838.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0x11b89263196047a04b9fab34024353668f8b3a16'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the stored key and re-check the keeper allowlist before the key's account takes real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a29136-bee6-748f-af52-d3fa5856667e
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: module installed as a validator on a live account (isModuleInstalled true at the block); the key is recovered with plain ECDSA inside validateUserOp, where no vouch can be set (unfixed: no-vouch); every check re-ran ok on the node; INFORMATIONAL migration notice per the protocol-change rubric; no duplicate card for this address and pattern"
  claims: "844718c2361ecd5472b56c486e5afb7a403d7ca4ffa30daf4549cf3fdd64f5ce"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: module installed as a validator on a live account (installed); the key is recovered with plain ECDSA inside validateUserOp, where no vouch can be set (unfixed: no-vouch); the account can uninstall it and install it again with a new key (reinstall, uninstall), which backs the action; every check re-ran ok; INFORMATIONAL migration notice"
  claims: "0246ae1b9eb46be2276e6fab29bfd933c73083e8984509974a40c6df8354d7a4"
related: []
unfixed: no-vouch
checks:
- id: installed
  call: "0x2e5f96e33303f9b830feb725359ceb33a233f836"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0xe6baf1794013366a395f9f49145f7b7277903434", "0x"]
  is: true
  says: account 0x2e5f…f836 has this module installed as a validator at the block
  for: [notes]
- id: recover
  bytecode: '0xe6baf1794013366a395f9f49145f7b7277903434'
  has: 60015afa
  says: the deployed code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) in its validation
  for:
  - what
  - evidence-1
  - justification
- id: allowlist
  bytecode: '0xe6baf1794013366a395f9f49145f7b7277903434'
  has: 361b9ddb37c457d1e56cd83cd669d134d9c4680d
  says: the deployed bytes name a fixed allowlist contract the account must pass to validate
  for:
  - what
  - notes
- id: validate-selector
  selector: '0xe6baf1794013366a395f9f49145f7b7277903434'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
- id: reinstall
  selector: '0xe6baf1794013366a395f9f49145f7b7277903434'
  fn: onInstall(bytes)
  says: the validator takes a new owner key when an account installs it again (onInstall)
  for:
  - action
- id: uninstall
  selector: '0xe6baf1794013366a395f9f49145f7b7277903434'
  fn: onUninstall(bytes)
  says: an account can uninstall the validator to clear its old key (onUninstall)
  for:
  - action
---
## What happens

An account installs this validator to let a stored key operate, with two extra gates: the operation must call the account's execute function, and the account must pass a fixed keeper contract's allowlist. Validation recovers the signature with plain ECDSA against a stored key.

## Evidence

- The [decompiled code](code/56dcbd6980569dcee70120b75cea4188115bd3d4b1d5dea5cb39da3087ab7838.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xe6baf1794013366a395f9f49145f7b7277903434#code).

## Reviewer notes

### Mechanism

validateUserOp (selector 0x97003203) requires `msg.sender == userOp.sender`, requires the operation's calldata to
call `execute(bytes32,bytes)`, reads the allowlist contract's `isAccountAllowed(msg.sender)` answer from
0x361b9ddb37c457d1e56cd83cd669d134d9c4680d, then recovers the signature with the ecrecover precompile and compares
it with a per-account value (the decompiler shows the comparison but not which stored field holds the key; the
module has no setKey-like function, so the key's storage and rotation path are open questions). The module is
Ownable with isKeeper/setPaymaster/setDeadlineWindow functions. The check runs where the key's code cannot have run
first, so no vouch helps (`unfixed: no-vouch`). One account installed it.

### Checks

- eth_getCode at block 26,660,000: 3,734 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xe6baf1794013366a395f9f49145f7b7277903434: not verified; heimdall 0.9.2
  decompilation added under code/
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- open questions: which stored field the recovery is compared with, and how that key is replaced

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 1 account by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0x2e5f96e33303f9b830feb725359ceb33a233f836 (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
