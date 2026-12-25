---
id: inceptionbridge-c00cd559-signer-key
format: 2
title: "Inception's bridge pays withdrawals on one notary's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any withdrawal; the bridge's owner can upgrade the code."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac"
  name: "InceptionBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac#code
  proxy_of: "0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x65ab69857c23cb65e713efdaac930a892b161a67"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum notary signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf"
  file: "contracts/bridge/InceptionBridge.sol"
  line: 184
  has: "if (ECDSA.recover(proofHash, proofSignature) != notary)"
  says: "the recovered signer is compared with the stored notary"
  for: [evidence-1, what, justification, action, notes]
- id: "guards"
  source: "0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf"
  file: "contracts/bridge/InceptionBridge.sol"
  line: 149
  has: "nonReentrant whenNotPaused"
  says: "withdraw carries the whenNotPaused modifier"
  for: [what, notes]
- id: "setter"
  source: "0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf"
  file: "contracts/bridge/InceptionBridge.sol"
  line: 256
  has: "function setNotary(address notaryAddress) external onlyOwner"
  says: "setNotary is restricted to the owner"
  for: [evidence-2, notes]
- id: "paused"
  call: "0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac"
  fn: "paused()(bool)"
  args: []
  is: "false"
  says: "the bridge is not paused"
  for: [what, notes]
- id: "owner"
  call: "0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac"
  fn: "owner()(address)"
  args: []
  is: "0x8e6C8799B542E507bfDDCA1a424867e885D96e79"
  says: "the owner is this address"
  for: [evidence-2, notes]
- id: "notary"
  call: "0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac"
  fn: "notary()(address)"
  args: []
  is: "0x4d5F4cAEe7f51670A4c3a9f6C93D4B42418E3d90"
  says: "the stored notary is this address"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000065ab69857c23cb65e713efdaac930a892b161a67"
  says: "the proxy's admin contract is 0x65ab…1a67"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x65ab69857c23cb65e713efdaac930a892b161a67"
  fn: "owner()(address)"
  is: "0x650bd9dee50e3ee15cbb49749ff6abcf55a8fb1e"
  says: "the admin contract's owner is 0x650b…fb1e"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x65ab69857c23cb65e713efdaac930a892b161a67"
  data: "0x99a88ec4000000000000000000000000c00cd5599f7e128fc5ed5563147a45b12e83b3ac0000000000000000000000001f696f13dcdb2cd0f1927ad598613c7c95a33eaf"
  from: "0x650bd9dee50e3ee15cbb49749ff6abcf55a8fb1e"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x650b…fb1e calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x65ab69857c23cb65e713efdaac930a892b161a67"
  data: "0x99a88ec4000000000000000000000000c00cd5599f7e128fc5ed5563147a45b12e83b3ac0000000000000000000000001f696f13dcdb2cd0f1927ad598613c7c95a33eaf"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: inception's bridge pays withdrawals on one notary's forgeable signature."
  claims: "d3ab2389d5bd070869d895ceb7d64bb72b169de09290dd7cf9b01b97ac11402d"
related:
- inceptionbridge-c00cd559-rotate-signer-before-migrating
---

## What happens

This bridge pays or mints tokens on a withdrawal proof that one stored notary signed with ECDSA. A quantum attacker who derives that key can sign withdrawals of any amount to itself.

## Evidence

- [withdraw](https://etherscan.io/address/0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf#code) compares the ECDSA-recovered signer with the stored notary.
- The [owner](https://etherscan.io/address/0x8e6c8799b542e507bfddca1a424867e885d96e79) can store another notary, who still signs with ECDSA.

## Reviewer notes

### Mechanism

withdraw runs when not paused (149), rebuilds the proof's hash, recovers its signer with ECDSA and requires notary() (184), then releases the token. setNotary (256) is the owner's. The last withdrawal was in block 26,189,269. The signed path is live: the bridge is not paused and notary is set; withdraw is open to any account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,554 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf
- EIP-1967 admin slot at block 26,700,000: 0x65ab69857c23cb65e713efdaac930a892b161a67
- Sourcify for 0xc00cd5599f7e128fc5ed5563147a45b12e83b3ac: verified, name InitializableTransparentUpgradeableProxy
- Sourcify for 0x1f696f13dcdb2cd0f1927ad598613c7c95a33eaf: verified, name InceptionBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a second signature being needed: the notary's alone passes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
