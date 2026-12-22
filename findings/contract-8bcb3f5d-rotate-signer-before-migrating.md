---
id: contract-8bcb3f5d-rotate-signer-before-migrating
format: 2
title: A policy session key stops validating once that key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the session key's account takes real code; the account can set a new key
  first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7'
  name:
  project:
  label:
  code: decompiled
  code_url: code/3af9ab779d3e84d5db4d6368b27ab66ed9cc65ba95af4b2d4ac239c0c8f73728.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh session key on the account before the old session key's account takes real code.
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
  claims: "10980187c03b3d4ea6fd4289920db79eb748dcf9fb236f45eecd8f1b7e8b567d"
related: []
unfixed: no-vouch
checks:
- id: installed
  call: "0xe4cd29455d6a684658e5e5471a9a98950e2b8d3c"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7", "0x"]
  is: true
  says: account 0xe4cd…8d3c has this module installed as a validator at the block
  for: [notes]
- id: recover
  bytecode: '0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7'
  has: 600160805f825afa
  says: validation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) and accepts only the stored
    session key
  for:
  - what
  - evidence-1
  - justification
- id: set-selector
  bytecode: '0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7'
  has: b8d14337
  says: the function whose selector is 0xb8d14337 stores the session key and its spending policy keyed
    by the calling account (its name is not ve...
  for:
  - justification
  - action
- id: validate-selector
  selector: '0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
---
## What happens

Accounts install this validator to let a session key act within a spending policy. Validation recovers the operation's signature with plain ECDSA and accepts only the session key stored for the calling account. Once that key's account takes real code, the account's session-key operations stop.

## Evidence

- The [decompiled code](code/3af9ab779d3e84d5db4d6368b27ab66ed9cc65ba95af4b2d4ac239c0c8f73728.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7#code).

## Reviewer notes

### Mechanism

validateUserOp (selector 0x97003203) requires the signature to carry a policy header plus a 65-byte ECDSA
signature, checks the policy hash stored for the calling account, recovers with the ecrecover precompile (the one
staticcall) and requires the recovered address to equal the stored session key. The key and its policy are stored
keyed by `msg.sender` (the account) with a session-id event, so the account sets and rotates the key by its own
call. The check runs where the key's code cannot have run first, so no vouch helps (`unfixed: no-vouch`). The
module's error strings carry a KSV prefix (a session-key validator with policies); no verified source for this
address is on the public sites, so the name is not established.

### Checks

- eth_getCode at block 26,660,000: 5,711 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x8bcb3f5d855f5b2a1f1398690daaa7866992bde7: not verified; heimdall 0.9.2
  decompilation added under code/
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- the setPolicy selector is named from its four arguments in the decompilation; the human-readable name is not
  verified anywhere, so only the selector is cited

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 4 accounts by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0xe4cd29455d6a684658e5e5471a9a98950e2b8d3c (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
