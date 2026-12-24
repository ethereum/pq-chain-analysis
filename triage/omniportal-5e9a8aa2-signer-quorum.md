---
id: omniportal-5e9a8aa2-signer-quorum
format: 2
title: "Omni's portal runs cross-chain messages on forgeable validator signatures"
status: candidate
severity: MEDIUM
justification: "Forged keys for two thirds of the power fake any message; the proxy admin's owner can upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  name: "OmniPortal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1#code
  proxy_of: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xec03e683d276845b1eab28b41ccde1615769c457"
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the portal to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/libraries/Quorum.sol"
  line: 52
  has: "return ECDSA.recover(digest, sig.signature) == sig.validatorAddr;"
  says: "each signature is recovered with ECDSA and must equal the validator address given"
  for: [what, evidence-1, action]
- id: "power"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/libraries/Quorum.sol"
  line: 42
  has: "votedPower += validators[sig.validatorAddr];"
  says: "the signer's power in the stored set is added to the vote"
  for: [what, evidence-1]
- id: "quorum"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/libraries/Quorum.sol"
  line: 61
  has: "return votedPower * uint256(denominator) > totalPower * uint256(numerator);"
  says: "the voted power must exceed the threshold fraction of the total"
  for: [what, evidence-1, justification]
- id: "num"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/xchain/OmniPortalConstants.sol"
  line: 12
  has: "uint8 public constant XSubQuorumNumerator = 2;"
  says: "the threshold numerator is 2"
  for: [what, evidence-1]
- id: "den"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/xchain/OmniPortalConstants.sol"
  line: 17
  has: "uint8 public constant XSubQuorumDenominator = 3;"
  says: "the threshold denominator is 3"
  for: [what, evidence-1]
- id: "verify"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/xchain/OmniPortal.sol"
  lines: [189, 199]
  has: "Quorum.verify("
  says: "xsubmit requires the attestation root to carry a quorum of the chosen set's signatures before executing messages"
  for: [what, evidence-1, justification]
- id: "addvs"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/xchain/OmniPortal.sol"
  lines: [380, 385]
  has: "require(_xmsg.sender == CChainSender, \"OmniPortal: only cchain sender\");"
  says: "addValidatorSet runs only for a message from the consensus chain's sender"
  for: [notes]
- id: "syscall"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/xchain/OmniPortal.sol"
  lines: [281, 287]
  has: "selector == this.addValidatorSet.selector"
  says: "a syscall carried in a signed submission can add a validator set"
  for: [notes]
- id: "fees"
  source: "0x709e7db90d1960f3b000feac67f397a329327e8a"
  file: "src/xchain/OmniPortal.sol"
  lines: [514, 519]
  has: "function collectFees(address to) external onlyOwner {"
  says: "the owner takes the collected xcall fees"
  for: [evidence-2]
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"]
  is: "11319867073154916"
  says: "the portal holds about 0.0113 ETH"
  for: [evidence-2]
- id: "paused"
  call: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  fn: "isPaused()(bool)"
  is: "false"
  says: "not all actions are paused"
  for: [evidence-2]
- id: "pausedx"
  call: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  fn: "isPaused(bytes32)(bool)"
  args: ["0xfeccba1cfc4544bf9cd83b76f36ae5c464750b6c43f682e26744ee21ec31fc1e"]
  is: "false"
  says: "xsubmit is not paused for all chains"
  for: [evidence-2]
- id: "latest"
  call: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  fn: "latestValSetId()(uint64)"
  is: "1677"
  says: "the latest validator set is 1677"
  for: [evidence-2]
- id: "cutoff"
  call: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  fn: "xsubValsetCutoff()(uint8)"
  is: "10"
  says: "the 10 latest sets are accepted"
  for: [notes]
- id: "power1677"
  call: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  fn: "valSetTotalPower(uint64)(uint64)"
  args: ["1677"]
  is: "2280340"
  says: "set 1677 has a total power of 2,280,340"
  for: [evidence-2]
- id: "owner"
  call: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  fn: "owner()(address)"
  is: "0xd09dd1126385877352d24b669fd68f462200756e"
  says: "the portal's owner"
  for: [notes]
- id: "proxy-admin"
  storage: "0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000ec03e683d276845b1eab28b41ccde1615769c457"
  says: "the proxy's admin contract is 0xec03…c457"
  for: [evidence-3, justification, action, notes]
- id: "upgrader"
  call: "0xec03e683d276845b1eab28b41ccde1615769c457"
  fn: "owner()(address)"
  is: "0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360"
  says: "the admin contract's owner is 0xf874…2360"
  for: [evidence-3, justification, action, notes]
- id: "upgrade"
  call: "0xec03e683d276845b1eab28b41ccde1615769c457"
  data: "0x9623609d0000000000000000000000005e9a8aa213c912bf54c86bf64adb8ed6a79c04d1000000000000000000000000709e7db90d1960f3b000feac67f397a329327e8a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xf874…2360 calls the admin contract"
  for: [evidence-3, justification, action, notes]
- id: "upgrade-other"
  call: "0xec03e683d276845b1eab28b41ccde1615769c457"
  data: "0x9623609d0000000000000000000000005e9a8aa213c912bf54c86bf64adb8ed6a79c04d1000000000000000000000000709e7db90d1960f3b000feac67f397a329327e8a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- omniportal-5e9a8aa2-rotate-signer-before-migrating
---

## What happens

This portal executes messages from other chains when validators with more than two thirds of the voting power sign them with ECDSA. A quantum attacker who derives those keys can fake any message, such as one that releases tokens from an app that trusts the portal.

## Evidence

- [xsubmit](https://etherscan.io/address/0x709e7db90d1960f3b000feac67f397a329327e8a#code) recovers each validator's signature with ECDSA and needs more than two thirds of the set's power.
- The portal still [collects fees and runs](https://etherscan.io/address/0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1#code); its latest validator set has a total power of 2,280,340.
- The [proxy admin's owner](https://etherscan.io/address/0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360) can upgrade the portal.

## Reviewer notes

### Mechanism

xsubmit (OmniPortal.sol 174-211) takes an attestation root, requires a set no older than the latest minus the cutoff, and calls Quorum.verify (Quorum.sol 21-48): ECDSA.recover for each signature, the address's power added, more than 2/3 of the total needed. It then executes each message at the app it names. A new validator set arrives the same way, so forged signatures also install one. The ETH held is fees that collectFees sends where the owner picks. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the proxy admin's owner.

### Checks

- eth_getCode at block 26,700,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x709e7db90d1960f3b000feac67f397a329327e8a
- EIP-1967 admin slot at block 26,700,000: 0xec03e683d276845b1eab28b41ccde1615769c457
- Sourcify for 0x5e9a8aa213c912bf54c86bf64adb8ed6a79c04d1: verified, name TransparentUpgradeableProxy
- Sourcify for 0x709e7db90d1960f3b000feac67f397a329327e8a: verified, name OmniPortal
- value at block 26,700,000: 0.01 ETH + 0 priced tokens = $18
- Ruled out: a single signature being enough: the summed power is checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
