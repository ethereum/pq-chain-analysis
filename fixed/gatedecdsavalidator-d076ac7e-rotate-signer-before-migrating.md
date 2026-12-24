---
id: gatedecdsavalidator-d076ac7e-rotate-signer-before-migrating
format: 2
title: A gated root validator's owner key stops validating once its account takes code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; the owner can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  name: GatedECDSAValidator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd076ac7e59b0d79442bbc2b478d9843b7a55db62#code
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
  claims: "2679aadbe78bce08eda69cca2625bbce45b53ecc08015ccc57db48fe852c89a3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner can bundle its own operation on EntryPoint v0.7, so its wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. One stored owner key signs for its own account, and it can send handleOps itself on EntryPoint v0.7, so its wallet runs first and vouches: covered."
  claims: "3464d28c917368ff526236c71754de5c92a4976110b8bdc3f43a94f21321880f"
related: []
checks:
- id: installed
  call: "0x2b4a35b624cdd10be7558d391dfd51f760fbc8c8"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0xd076ac7e59b0d79442bbc2b478d9843b7a55db62", "0x"]
  is: true
  says: account 0x2b4a…c8c8 has this module installed as a validator at the block
  for: [notes]
- id: recover
  source: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  file: GatedECDSAValidator.sol
  lines:
  - 135
  - 142
  has: if (owner == ECDSA.recover(hash, sig)) return true;
  says: the owner check recovers the signature with plain ECDSA against the owner stored for the calling
    account
  for:
  - what
  - evidence-1
  - justification
- id: validate-entry
  source: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  file: GatedECDSAValidator.sol
  lines:
  - 70
  - 83
  has: function validateUserOp(PackedUserOperation calldata userOp, bytes32 userOpHash)
  says: validation runs in the account's user-operation validation and calls the plain-recover owner check
  for:
  - what
- id: install
  source: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  file: GatedECDSAValidator.sol
  lines:
  - 43
  - 47
  has: function onInstall(bytes calldata data) external payable override {
  says: the calling account sets the owner at install, and can replace it by uninstalling and installing
    again
  for:
  - justification
  - action
- id: validate-selector
  selector: '0xd076ac7e59b0d79442bbc2b478d9843b7a55db62'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code
  for:
  - what
- id: "account-code"
  storage: "0x2b4a35b624cdd10be7558d391dfd51f760fbc8c8"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000bac849bb641841b44e965fb01a4bf5f074f84b4d"
  says: "that account runs the code at 0xbac849bb"
  for:
  - notes
- id: "entrypoint"
  bytecode: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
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
---
## What happens

Kernel-style accounts install this validator as their root: one stored owner key signs their operations, and validation accepts only its ECDSA signature. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xd076ac7e59b0d79442bbc2b478d9843b7a55db62#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

validateUserOp (line 70) gates on `RootBinding.isRootOf(msg.sender, address(this))` and then calls `_isOwner`
(lines 135–142), which tries the raw hash and the eth-signed hash with Solady `ECDSA.recover` against
`ecdsaValidatorStorage[msg.sender]` (the precompile, no ERC-1271 branch). The same comparison covers the module's
ERC-1271 answer (line 112). An owner whose account takes real code stops validating; the owner can send handleOps itself on EntryPoint v0.7, so its wallet runs first and vouches. The account replaces the owner by
uninstalling (which the root-binding guard allows only when the account is not a root of another module) and
installing again. The module's comment says it is deployed immutably by CREATE2 with the address in the salt, so
the fix is per-account rotation, not an upgrade.

### Checks

- eth_getCode at block 26,660,000: 4,971 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xd076ac7e59b0d79442bbc2b478d9843b7a55db62: verified, name GatedECDSAValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 branch in the owner check; the recoveries are plain precompile calls

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 1 account by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0x2b4a35b624cdd10be7558d391dfd51f760fbc8c8 (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the owner can bundle its own operation on EntryPoint v0.7, so its wallet runs first and vouches.
