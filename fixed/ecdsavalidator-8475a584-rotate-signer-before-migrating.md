---
id: ecdsavalidator-8475a584-rotate-signer-before-migrating
format: 2
title: A Kernel-style owner key stops validating once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the stored owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9'
  name: ECDSAValidator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9#code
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
action: Install this validator again with a new owner key before the old owner's account takes real code.
evidence_level: source
checks:
- id: installed
  call: "0xca01e3e249150d5b44f9b61d86073cc2de8732fa"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9", "0x"]
  is: true
  says: account 0xca01…32fa has this module installed as a validator at the block
  for: [notes]
- id: recover
  source: '0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9'
  file: ECDSAValidator.sol
  lines:
  - 55
  - 65
  has: address owner = ecdsaValidatorStorage[msg.sender].owner;
  says: validation recovers the signature with ECDSA and accepts only the owner stored for the calling
    account
  for:
  - what
  - evidence-1
  - justification
- id: no-1271
  source: '0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9'
  file: ECDSAValidator.sol
  lines:
  - 57
  - 63
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: the validation path compares the recovery with the stored owner and has no ERC-1271 branch for
    a key with code
  for:
  - what
- id: install
  source: '0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9'
  file: ECDSAValidator.sol
  lines:
  - 26
  - 35
  has: function onInstall(bytes calldata _data) external payable override {
  says: the calling account sets the owner at install, and onUninstall clears it, so it can replace the
    owner by uninstalling and installing again
  for:
  - justification
  - action
- id: validate-entry
  selector: '0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
- id: "account-code"
  storage: "0xca01e3e249150d5b44f9b61d86073cc2de8732fa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000a3b9a42afded3431193bd73012d44a26ca04a0a1"
  says: "that account runs the code at 0xa3b9a42a"
  for:
  - notes
- id: "entrypoint"
  bytecode: "0xa3b9a42afded3431193bd73012d44a26ca04a0a1"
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
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- who: skylenet:T-01a29136-bee6-748f-af52-d3fa5856667e
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: module installed as a validator on a live account (isModuleInstalled true at the block); the key is recovered with plain ECDSA inside validateUserOp, where no vouch can be set (unfixed: no-vouch); every check re-ran ok on the node; INFORMATIONAL migration notice per the protocol-change rubric; no duplicate card for this address and pattern"
  claims: "ad4b9f56f9a2f97e7bbbc8ce0947a96bf96316850212af3bf3a6b65c7c90a066"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The stored owner signs for its own account, which trusts EntryPoint v0.7; it can send handleOps itself, so its wallet vouches first: covered."
  claims: "3caf89814db6cfc85b99db672a6fc1d66b17aa984c2e8ecc73b82cd25047ada9"
related: []
---
## What happens

Kernel-style accounts install this validator so one stored owner key signs their operations. Validation accepts only that owner's ECDSA signature. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

The account calls the module's validateUserOp (ERC-7579), which reads the owner stored for `msg.sender` (the
account), tries the raw userOpHash and its eth-signed form with Solady `ECDSA.recover`, and accepts only the stored
owner. Solady's `recover` uses the precompile and never asks the key's contract, so an owner whose account takes
real code stops validating (lines 55–65). The same comparison covers the module's ERC-1271 answer
(`isValidSignatureWithSender`, lines 74–84). The owner can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches for its signature. The account can set a new owner only by uninstalling and installing the module
again (its own call through its module manager), so rotation exists but is all-or-nothing per install.

### Checks

- eth_getCode at block 26,660,000: 1,707 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x8475a58436667e02ea01ee0a2cbffe6d0d05cdb9: verified, name ECDSAValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- the same owner comparison covers the module's ERC-1271 path; no ERC-1271 branch for a key with code exists in
  validation
- ruled out: a second key path; the module holds no funds and no allowances

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 5 accounts by the block in
  the XATU log scan; the list on #3855 said 7 — the difference is not in the logs this scan reads).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0xca01e3e249150d5b44f9b61d86073cc2de8732fa (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23 and moved to fixed/: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches.
