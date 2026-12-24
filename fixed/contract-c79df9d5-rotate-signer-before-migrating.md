---
id: contract-c79df9d5-rotate-signer-before-migrating
format: 2
title: Weighted guardian keys stop counting once a guardian's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a guardian with real code; it can approve directly and bundle the operation itself, vouching first.'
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: each guardian can approve by a direct call and bundle the wallet's operation itself, so its wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A guardian approves by a direct call (approve-direct) and can send the operation itself on EntryPoint v0.7, so its wallet vouches for the last signature: covered."
  claims: "d21c6413772242697ae13a83ec07a58646c2477ffb99f66fbd53d7ce8a65cec7"
related: []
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
- id: "account-code"
  storage: "0x176f9d5cd42303f9bb0a1dfee5a36fe5eb2f1a9f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000654f12417cb258e73d4a87aa71b24adac5490f94"
  says: "that account runs the code at 0x654f1241"
  for:
  - notes
- id: "entrypoint"
  bytecode: "0x654f12417cb258e73d4a87aa71b24adac5490f94"
  has: "71727de22e5e9d8baf0edac6f37da032"
  says: "the account's code names EntryPoint v0.7"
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
- id: "approve-direct"
  call: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  data: "0xb2e2c99b1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000176f9d5cd42303f9bb0a1dfee5a36fe5eb2f1a9f"
  from: "0xd00ec6b2b2450007e07864e718b6b3dac7ee9626"
  is: "0x"
  says: "a guardian approves a proposal by a direct call, with no signature"
  for:
  - what
  - justification
- id: "approve-other"
  call: "0xc79df9d5b229fef82d07bc06ff2a514f194ee022"
  data: "0xb2e2c99b1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000176f9d5cd42303f9bb0a1dfee5a36fe5eb2f1a9f"
  from: "0x7777777777777777777777777777777777777777"
  reverts: true
  says: "an account that is no guardian cannot approve"
  for:
  - notes
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
---
## What happens

Wallets install this module to run a weighted guardian set. Validation counts an ECDSA signature only for a guardian with weight. A guardian whose account takes real code can still approve by a direct call, and can send the wallet's operation itself, so its own wallet runs first and vouches.

## Evidence

- The [decompiled code](code/cec6b4cbdb1f0865358a56a299f425038648794b9f53d973f60c96e81970e24a.sol) recovers with the ecrecover precompile and accepts only the key stored for the calling account; the deployed bytes are on [Etherscan](https://etherscan.io/address/0xc79df9d5b229fef82d07bc06ff2a514f194ee022#code).

## Reviewer notes

### Mechanism

The decompiled validateUserOp reads a packed per-account word (threshold, weights, delay, first guardian), walks the
guardian flow with the same errors as the verified build ("Guardian already enabled", "Guardian cannot be self",
"Proposal not ongoing"), recovers signatures with the ecrecover precompile (the single staticcall) and credits the
recovered address only when the stored weight says so; renew(address[],uint24[],uint24,uint48) replaces the whole
set for the calling wallet. This build differs in bytes from the verified 0x1bbf48a9 (7,095 against 7,366 runtime
bytes), so it is carded on its own; the family read is the same. A guardian can approve a proposal by a direct call, `approve(bytes32,address)`, with no signature; the one who then sends handleOps on EntryPoint v0.7 has its own wallet run first and vouch for the last signature.

### Checks

- eth_getCode at block 26,660,000: 7,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xc79df9d5b229fef82d07bc06ff2a514f194ee022: not verified; heimdall 0.9.2
  decompilation added under code/
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The account named in the checks has one guardian, 0xd00ec6b2b2450007e07864e718b6b3dac7ee9626, whose weight meets the threshold alone.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 6 accounts by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0x176f9d5cd42303f9bb0a1dfee5a36fe5eb2f1a9f (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: each guardian can approve by a direct call and bundle the wallet's operation itself, so its wallet runs first and vouches.
