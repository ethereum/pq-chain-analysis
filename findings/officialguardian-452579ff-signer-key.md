---
id: officialguardian-452579ff-signer-key
format: 2
title: "Loopring guardian contract with no manager set yet"
status: confirmed
severity: LOW
justification: "It has no manager and never had one, so no signature passes and nobody relied on one; only its owner can add one."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x452579ff98fe4380b75956d548d09f044dd06737"
  name: "OfficialGuardian"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x452579ff98fe4380b75956d548d09f044dd06737#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move ownership from the key 0xfbbdec9b to a post-quantum account; add no manager here, use a guardian that checks such signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x452579ff98fe4380b75956d548d09f044dd06737"
  file: "OfficialGuardian.sol"
  line: 865
  has: "return isManager(_signHash.recoverECDSASigner(_signature))?"
  says: "isValidSignature approves only when the ECDSA-recovered signer is a manager"
  for:
  - evidence-1
  - what
- id: "ecdsa"
  source: "0x452579ff98fe4380b75956d548d09f044dd06737"
  file: "OfficialGuardian.sol"
  line: 635
  has: "return ecrecover(signHash, v, r, s);"
  says: "the signer is recovered with the ecrecover precompile"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x452579ff98fe4380b75956d548d09f044dd06737"
  file: "OfficialGuardian.sol"
  lines: [814, 819]
  has: "function addManager(address manager)"
  says: "the owner adds a manager"
  for:
  - evidence-2
- id: "remove"
  source: "0x452579ff98fe4380b75956d548d09f044dd06737"
  file: "OfficialGuardian.sol"
  lines: [823, 828]
  has: "removeAddressFromSet(MANAGER, manager);"
  says: "the owner removes a manager"
  for:
  - evidence-2
- id: "owner"
  call: "0x452579ff98fe4380b75956d548d09f044dd06737"
  fn: "owner()(address)"
  args: []
  is: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "nummgr"
  call: "0x452579ff98fe4380b75956d548d09f044dd06737"
  fn: "numManagers()(uint256)"
  args: []
  is: "0"
  says: "no manager is set at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "add-owner"
  call: "0x452579ff98fe4380b75956d548d09f044dd06737"
  data: "0x2d06177a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
  is: "0x"
  says: "the owner can add a manager"
  for: [justification, action]
- id: "add-other"
  call: "0x452579ff98fe4380b75956d548d09f044dd06737"
  data: "0x2d06177a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "never-manager"
  logs: "0x452579ff98fe4380b75956d548d09f044dd06737"
  topic: "0x3b4a40cccf2058c593542587329dd385be4f0b588db5471fbd9598e56dd7093a"
  from: 10916752
  to: 26700000
  count: 0
  says: "from its deployment to the block it never logged ManagerAdded"
  for: [justification, notes]
- id: "add-logs"
  source: "0x452579ff98fe4380b75956d548d09f044dd06737"
  file: "OfficialGuardian.sol"
  line: 835
  has: "emit ManagerAdded(manager);"
  says: "adding a manager always logs that event"
  for: [justification, notes]
- id: "owner-plain"
  code: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
  is: empty
  says: "the owner is an account with no code, one ECDSA key"
  for: [action, notes]
- id: "owner-key"
  nonce: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
  min: 502
  says: "it has sent transactions, so its public key is known"
  for: [action, notes]
- id: "owner-hand"
  call: "0x452579ff98fe4380b75956d548d09f044dd06737"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0xfbbdec9bd33324b960195d9ff951377d41a35980"
  is: "0x"
  says: "the owner can hand its role to another account"
  for: [action, notes]
- id: "owner-hand-other"
  call: "0x452579ff98fe4380b75956d548d09f044dd06737"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature approves only an ECDSA-recovered manager (865, 635); numManagers is 0, and the owner can add one"
  claims: "df6e2ed5be997f4c2f8eaa1a1f2c55c028c9ea9cc8cd6a3456a26ecace58d0bf"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds as a closed path: numManagers 0, only the owner adds (add-other reverts), never a manager since deployment (never-manager ok); add-logs could not run, claim stands on the others."
  claims: "e515d8785d79370277015a3f2386278251efe5d3351ece89a5a085709a1a2615"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds as a closed path: numManagers 0, ManagerAdded never logged since creation at 10,916,752, the only set write logs it, only the plain-key owner adds and can hand its role."
  claims: "64e7f2b1947415f635620018a0c09e7e47748d20161001a7d19ad5239f70b2ee"
related:
- officialguardian-452579ff-rotate-signer-before-migrating
---

## What happens

This contract signs as a guardian for wallets when one of its managers has signed with ECDSA. It has no manager at the block, so it approves nothing. Once its owner adds one, a quantum attacker who derives that key can approve for those wallets.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x452579ff98fe4380b75956d548d09f044dd06737#code) accepts a signature only if the ECDSA signer is a manager.
- The [owner](https://etherscan.io/address/0xfbbdec9bd33324b960195d9ff951377d41a35980) can add and remove managers; the manager list is empty.

## Reviewer notes

### Mechanism

transact (lines 879-894) lets a manager call whitelisted targets directly; it needs no signature. At the block numManagers is 0, so the signed path is dormant: the owner can reopen it by adding a manager. Rated LOW (exposure rubric; the three conditions for a closed path, the census on #5908): the manager list is empty, only the owner can add to it, and nobody is stranded: every added manager is logged (add-logs), and none was from the deployment in September 2020 to the block (never-manager). So it could never approve anything for a wallet, and the empty list takes nothing away.

Who can reopen it: the owner 0xfbbdec9b, a plain account that has sent 502 transactions. Whoever derives its key can add a manager of their own, so the action moves the ownership (owner-hand).

### Checks

- eth_getCode at block 26,700,000: 4,126 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xfbbdec9bd33324b960195d9ff951377d41a35980
- Sourcify for 0x452579ff98fe4380b75956d548d09f044dd06737: verified, name OfficialGuardian
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
- 2026-12-28: LOW kept under the three conditions for a closed path (the census on #5908): the reason now names the guard, who can lift it, and why nobody waits behind it.
- 2026-12-28: the owner's plain key added to the action, by the census's clarification of 05:04 UTC on #5908; the file name in add-logs corrected.
