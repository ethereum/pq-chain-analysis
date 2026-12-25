---
id: bridgecommittee-ee2d5247-signer-quorum
format: 2
title: "The Sui bridge pays out on forgeable signatures of a third of its members"
status: candidate
severity: MEDIUM
justification: "Forged keys pay out the vault; the committee itself can sign an upgrade, and it still signs transfers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  name: "BridgeCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f#code
  proxy_of: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Sign an upgrade of the committee that checks post-quantum member signatures."
evidence_level: source
checks:
- id: "sui-src"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/BridgeCommittee.sol"
  line: 9
  has: "This contract manages the committee members of the SuiBridge"
  says: "the verified source says it holds the committee of the Sui bridge"
  for: [what]
- id: "bridge-committee"
  call: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  fn: "committee()(address)"
  is: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  says: "the live Sui bridge asks this committee"
  for: [evidence-3, what, whose]
- id: "impl"
  storage: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  says: "the committee runs the verified BridgeCommittee code"
  for: [evidence-2]
- id: "ecdsa"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/BridgeCommittee.sol"
  line: 92
  has: "(signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);"
  says: "each signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action]
- id: "no-stake"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/BridgeCommittee.sol"
  line: 95
  has: "require(committeeStake[signer] > 0, \"BridgeCommittee: Signer has no stake\");"
  says: "a recovered address without stake makes the whole check revert"
  for: [what]
- id: "stake-sum"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/BridgeCommittee.sol"
  lines: [102, 105]
  has: "require(approvalStake >= requiredStake, \"BridgeCommittee: Insufficient stake amount\");"
  says: "the signers' stake is summed and must reach the threshold"
  for: [evidence-1, what, justification, action]
- id: "transfer-threshold"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/utils/BridgeUtils.sol"
  line: 56
  has: "uint32 public constant TRANSFER_STAKE_REQUIRED = 3334;"
  says: "a transfer needs 3,334 stake units"
  for: [what]
- id: "set-once"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/BridgeCommittee.sol"
  lines: [30, 51]
  has: "committeeStake[committee[i]] = stake[i];"
  says: "members and their stake are written in initialize, the only place that writes them"
  for: [evidence-1, what, justification]
- id: "initialized"
  storage: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  slot: "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "initialize has run and cannot run again"
  for: [what, justification]
- id: "upgrade-path"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  lines: [45, 58]
  has: "_upgradeAuthorized = true;"
  says: "upgradeWithSignatures verifies an UPGRADE message signed by the committee and authorizes the upgrade"
  for: [evidence-2, what, justification]
- id: "authorize"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/utils/CommitteeUpgradeable.sol"
  line: 71
  has: "require(_upgradeAuthorized, \"CommitteeUpgradeable: Unauthorized upgrade\");"
  says: "no upgrade goes through without that signed authorization"
  for: [evidence-2, what, justification]
- id: "upgrade-threshold"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "contracts/utils/BridgeUtils.sol"
  line: 59
  has: "uint32 public constant UPGRADE_STAKE_REQUIRED = 5001;"
  says: "an upgrade needs signatures worth 5,001 stake units"
  for: [evidence-2, what, justification]
- id: "tx-transfer"
  tx: "0x042a71b7e6aba6fb743c2654f3915935de99c466559c4664156b0f789966b48e"
  to: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  ok: true
  says: "a signed transfer sent to the bridge succeeded"
  for: [evidence-3]
- id: "tryrecover-zero"
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: "dependencies/@openzeppelin-contracts-5.0.1/utils/cryptography/ECDSA.sol"
  lines: [142, 145]
  has: "return (address(0), RecoverError.InvalidSignature, bytes32(0));"
  says: "an empty ecrecover result is returned as address(0), not skipped"
  for: [what]
- id: "zero-no-stake"
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "committeeStake(address)(uint16)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: 0
  says: "address 0 has no stake, so the stake check reverts"
  for: [what]
- id: "zero-not-blocklisted"
  call: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  fn: "blocklist(address)(bool)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: false
  says: "address 0 passes the blocklist test and reaches the no-stake revert"
  for: [what]
- id: "weth-now"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x312e67b47a2a29ae200184949093d92369f80b53"]
  is: "2586908813216922083478"
  says: "the bridge's vault holds 2,586.9 WETH"
  for: [what]
- id: "vault"
  call: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  fn: "vault()(address)"
  is: "0x312e67b47a2a29ae200184949093d92369f80b53"
  says: "the vault the bridge pays from"
  for: [whose]
- id: "vault-owner"
  call: "0x312e67b47a2a29ae200184949093d92369f80b53"
  fn: "owner()(address)"
  is: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  says: "the bridge owns the vault"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridgecommittee-ee2d5247-signer-upgrade-only
---

## What happens

The Sui bridge asks this committee whether members with enough stake signed a transfer with ECDSA. Its vault holds users' WETH and other tokens. A quantum attacker who derives keys worth a third of the stake can sign transfers of all of it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xa470ca92126bd6b6f6e98f3010c7e384f223b63b#code) recovers each signature with ECDSA and adds the stake that initialize gave the recovered member.
- [upgradeWithSignatures](https://etherscan.io/address/0xa470ca92126bd6b6f6e98f3010c7e384f223b63b#code) is the only way to change the code and needs member signatures worth 5,001 stake units.
- The live bridge asks this committee, and [a signed transfer](https://etherscan.io/tx/0x042a71b7e6aba6fb743c2654f3915935de99c466559c4664156b0f789966b48e) went through the bridge at block 26,375,407.

## Reviewer notes

### Mechanism

verifySignatures (BridgeCommittee) recovers each signature with ECDSA.tryRecover, requires a member that has stake and is not blocklisted, refuses duplicates and sums the stake: 3,334 of 10,000 for a transfer, 5,001 for an upgrade. initialize wrote the members once. upgradeWithSignatures is the only way to change the code. The bridge 0xda3b takes the committee's word and pays from its vault. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade that the live members sign.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa470ca92126bd6b6f6e98f3010c7e384f223b63b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0xa470ca92126bd6b6f6e98f3010c7e384f223b63b can upgrade: _authorizeUpgrade in CommitteeUpgradeable does not always revert
- Sourcify for 0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f: verified, name ERC1967Proxy
- Sourcify for 0xa470ca92126bd6b6f6e98f3010c7e384f223b63b: verified, name BridgeCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an owner that could replace members: none exists.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
