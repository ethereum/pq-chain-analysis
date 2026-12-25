---
id: weightedecdsasigner-d83c4488-owner-keys
format: 2
title: "Smart accounts act on weighted guardians' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys take an account; the account can replace them by its own call."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  name: "WeightedECDSASigner"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd83c448854838d4f50b9df1fa1afafb1f5483fee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Install a module that checks post-quantum signatures and uninstall this one."
evidence_level: source
checks:
- id: "rec-op"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  line: 213
  has: "signer = ECDSA.tryRecoverCalldata(proposalHash, sig[i * 65:(i + 1) * 65]);"
  says: "each guardian signature but the last is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "rec-last"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  line: 232
  has: "signer = ECDSA.tryRecoverCalldata(userOpHash, sig[sig.length - 65:]);"
  says: "the last signature is recovered with ECDSA over the userOpHash"
  for: [what, notes]
- id: "weight"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  line: 220
  has: "uint24 guardianWeight = guardian[signer][id][account].weight;"
  says: "the recovered address is looked up in the account's stored guardian list"
  for: [evidence-1, what, justification, action, notes]
- id: "lastzero"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  lines: [234, 238]
  has: "if (lastWeight == 0) { return SIG_VALIDATION_FAILED_UINT;"
  says: "a last signer with no stored weight fails validation"
  for: [what, notes]
- id: "threshold"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  line: 254
  has: "if (totalWeight >= threshold) {"
  says: "the summed weight must reach the stored threshold"
  for: [evidence-1, what, notes]
- id: "mapping"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  line: 50
  has: "mapping(address guardian => mapping(bytes32 id => mapping(address kernel => GuardianStorage))) public guardian;"
  says: "guardians are stored per smart account"
  for: [what, whose, notes]
- id: "install"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  lines: [75, 76]
  has: "guardian[_guardians[i]][id][msg.sender] = GuardianStorage({weight: _weights[i], nextGuardian: weightedStorage[id][msg.sender].firstGuardian});"
  says: "installing writes the calling account's guardian list"
  for: [evidence-2, justification, notes]
- id: "uninstall"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  line: 91
  has: "delete guardian[currentGuardian][id][msg.sender];"
  says: "uninstalling deletes the calling account's guardians"
  for: [evidence-2, justification, notes]
- id: "noreinstall"
  source: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  file: "lib/kernel-7579-plugins/src/signers/WeightedECDSASigner.sol"
  line: 61
  has: "if (_isInitialized(id, msg.sender)) revert AlreadyInitialized(msg.sender);"
  says: "a new list can be installed only after the old one is uninstalled"
  for: [evidence-2, justification, notes]
- id: "ws"
  call: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  fn: "weightedStorage(bytes32,address)(uint24,uint24,address)"
  args: ["0x81880b0600000000000000000000000000000000000000000000000000000000", "0x23971e3758fbcee92403cdf2f76d8b474a2ee971"]
  is: [2, 2, "0xd5e16e617311ac46a4c59e7e1d5da05e07d7211c"]
  says: "the account has total weight 2 and threshold 2"
  for: [evidence-3, whose]
- id: "g1"
  call: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  fn: "guardian(address,bytes32,address)(uint24,address)"
  args: ["0xd5e16e617311ac46a4c59e7e1d5da05e07d7211c", "0x81880b0600000000000000000000000000000000000000000000000000000000", "0x23971e3758fbcee92403cdf2f76d8b474a2ee971"]
  is: [1, "0x31b76a6c1ae08f336a0994d477f5fd6f7e4a7643"]
  says: "the first guardian has weight 1 and links to the second"
  for: [evidence-3]
- id: "g2"
  call: "0xd83c448854838d4f50b9df1fa1afafb1f5483fee"
  fn: "guardian(address,bytes32,address)(uint24,address)"
  args: ["0x31b76a6c1ae08f336a0994d477f5fd6f7e4a7643", "0x81880b0600000000000000000000000000000000000000000000000000000000", "0x23971e3758fbcee92403cdf2f76d8b474a2ee971"]
  is: [1, "0x23971e3758fbcee92403cdf2f76d8b474a2ee971"]
  says: "the second guardian has weight 1 and ends the list"
  for: [evidence-3]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkUserOpSignature recovers each guardian with ECDSA and adds stored weight to the threshold; an account changes guardians by uninstalling and reinstalling; one account needs its two guardians"
  claims: "97da0920272ad0706ca4263c05647bfba0fe5e0fff286a06094744eee8d3a2db"
related:
- weightedecdsasigner-d83c4488-rotate-signer-before-migrating
---

## What happens

Smart accounts that install this module act when guardians with enough weight sign with ECDSA. A quantum attacker who derives those guardians' keys can sign operations that move everything the account holds.

## Evidence

- The [verified source](https://etherscan.io/address/0xd83c448854838d4f50b9df1fa1afafb1f5483fee#code) recovers each guardian's signature with ECDSA and adds its stored weight up to the threshold.
- In the [verified source](https://etherscan.io/address/0xd83c448854838d4f50b9df1fa1afafb1f5483fee#code), an account changes its guardians by uninstalling this signer and installing it again with a new list.
- At the block, [one account](https://etherscan.io/address/0x23971e3758fbcee92403cdf2f76d8b474a2ee971) needs both of its two guardians, whose accounts hold no code.

## Reviewer notes

### Mechanism

checkUserOpSignature (106) recovers every signature but the last over a proposal hash (213) and the last over the operation's hash (232), adds stored weights and needs the threshold (254); checkSignature does the same for ERC-1271. An account changes its guardians by uninstalling the signer and installing it again. Rated MEDIUM (exposure rubric, step 3): each account acts for itself.

### Checks

- eth_getCode at block 26,700,000: 6,974 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xd83c448854838d4f50b9df1fa1afafb1f5483fee: verified, name WeightedECDSASigner
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one guardian being enough where the threshold asks for more weight.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
