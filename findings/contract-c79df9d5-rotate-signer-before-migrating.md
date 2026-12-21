---
id: contract-c79df9d5-rotate-signer-before-migrating
format: 2
title: Weighted guardian keys stop counting once a guardian's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when a guardian's account takes real code; the wallet can renew the whole set
  first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xc79df9d5b229fef82d07bc06ff2a514f194ee022'
  name:
  project:
  label:
  code: decompiled
  code_url: code/cec6b4cbdb1f0865358a56a299f425038648794b9f53d973f60c96e81970e24a.sol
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
action: Have each wallet renew its guardian set with fresh keys before a guardian's account takes real
  code.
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
  claims: "f3a5dea851529ce4ec7d762012a5bd8e42d45e7ed78691e8941701559d6f4913"
related: []
unfixed: no-vouch
checks:
- id: installed
  call: "0x176f9d5cd42303f9bb0a1dfee5a36fe5eb2f1a9f"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0xc79df9d5b229fef82d07bc06ff2a514f194ee022", "0x"]
  is: true
  says: account 0x176f…1a9f has this module installed as a validator at the block
  for: [notes]
- id: recover
  bytecode: '0xc79df9d5b229fef82d07bc06ff2a514f194ee022'
  has: 6020600160805f825afa
  says: validation calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL, retSize 0x20) and credits
    only a guardian with weight
  for:
  - what
  - evidence-1
  - justification
- id: renew-selector
  selector: '0xc79df9d5b229fef82d07bc06ff2a514f194ee022'
  fn: renew(address[],uint24[],uint24,uint48)
  says: the calling wallet replaces the whole guardian set by its own call
  for:
  - justification
  - action
- id: validate-selector
  selector: '0xc79df9d5b229fef82d07bc06ff2a514f194ee022'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
- id: strings
  bytecode: '0xc79df9d5b229fef82d07bc06ff2a514f194ee022'
  has: 477561726469616e20616c726561647920656e61626c6564
  says: the same guardian errors as the verified build of this module family are in the deployed bytes
  for:
  - what
  - notes
---
## What happens

Wallets install this module to run a weighted guardian set: proposals pass when guardians with enough combined weight approve. Validation recovers each signature with plain ECDSA and counts it only for a guardian with weight. Once a guardian's account takes real code, its signatures stop counting.

## Evidence

- The [decompiled code](code/cec6b4cbdb1f0865358a56a299f425038648794b9f53d973f60c96e81970e24a.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xc79df9d5b229fef82d07bc06ff2a514f194ee022#code).

## Reviewer notes

### Mechanism

The decompiled validateUserOp reads a packed per-account word (threshold, weights, delay, first guardian), walks the
guardian flow with the same errors as the verified build ("Guardian already enabled", "Guardian cannot be self",
"Proposal not ongoing"), recovers signatures with the ecrecover precompile (the single staticcall) and credits the
recovered address only when the stored weight says so; renew(address[],uint24[],uint24,uint48) replaces the whole
set for the calling wallet. This build differs in bytes from the verified 0x1bbf48a9 (7,095 against 7,366 runtime
bytes), so it is carded on its own; the family read is the same. The check runs where the guardian's code cannot
have run first, so no vouch helps (`unfixed: no-vouch`).

### Checks

- eth_getCode at block 26,660,000: 7,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xc79df9d5b229fef82d07bc06ff2a514f194ee022: not verified; heimdall 0.9.2
  decompilation added under code/
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- open question: which guardian keys the wallets store (the weights read at the block); the rotation answer does not
  change with it

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 6 accounts by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0x176f9d5cd42303f9bb0a1dfee5a36fe5eb2f1a9f (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
