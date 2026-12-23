---
id: contract-e7f8264a-rotate-signer-before-migrating
format: 2
title: A two-step owner validator stops validating once its owner's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the stored owner's account takes real code; the owner can hand over first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd'
  name:
  project:
  label:
  code: decompiled
  code_url: code/05ec9c6b09825b24317935387d33958726212ced71289dc24f68d06818769916.sol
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
action: Propose a new owner and have it accept before the old owner's account takes real code.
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
  claims: "b33c78439f4f7682a012db22723fca776785dd1915ce74f43bbb4948bba57f0a"
related: []
unfixed: no-vouch
checks:
- id: installed
  call: "0xcbe9eb8377d3c4e6a1cddebc4f4beefa63cbb9ab"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd", "0x"]
  is: true
  says: account 0xcbe9…b9ab has this module installed as a validator at the block
  for: [notes]
- id: recover
  bytecode: '0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd'
  has: 60015afa
  says: validation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) and accepts only the stored
    owner
  for:
  - what
  - evidence-1
  - justification
- id: selector-validate
  selector: '0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
- id: selector-propose
  selector: '0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd'
  fn: proposeOwner(address)
  says: the two-step owner change starts with proposeOwner
  for:
  - action
  - justification
- id: selector-accept
  selector: '0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd'
  fn: acceptOwner(address)
  says: the proposed owner completes the change with acceptOwner
  for:
  - action
  - justification
---
## What happens

Accounts install this minimal validator so one stored owner key signs their user operations; the owner changes only by a two-step handover. Validation recovers the signature with plain ECDSA and accepts only the stored owner. Once that owner's account takes real code, the account stops validating.

## Evidence

- The [decompiled code](code/05ec9c6b09825b24317935387d33958726212ced71289dc24f68d06818769916.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd#code).

## Reviewer notes

### Mechanism

The runtime bytes are identical to the carded 0xcb32b54f (same keccak of the code), so the mechanism is the same:
validateUserOp requires `msg.sender == userOp.sender`, recovers `ecrecover(userOpHash, v, r, s)` and accepts only
the owner stored for the calling account; proposeOwner and acceptOwner hand the owner role over in two steps. The
check runs where the owner's code cannot have run first, so no vouch helps (`unfixed: no-vouch`). Carded on its own
because each installed address is its own finding; the checks were read at this address.

### Checks

- eth_getCode at block 26,660,000: 1,938 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xe7f8264a0ac82a842beaa79c3b33144a542bdcbd: not verified; heimdall 0.9.2
  decompilation added under code/
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- the runtime code equals 0xcb32b54f's byte for byte (same code hash), each address carded on its own

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 1 account by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0xcbe9eb8377d3c4e6a1cddebc4f4beefa63cbb9ab (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
