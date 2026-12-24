---
id: nervemultisigwalletii-6758d4c4-signer-quorum
format: 2
title: "Retired bridge pays out on ten of 15 managers' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Ten forged keys pay out what is left; the owner can send the ETH to the successor."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  name: "NerveMultiSigWalletII"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6758d4c4734ac7811358395a8e0c3832ba6ac624#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x3250dabb584f7fea1bafaff6000ffbbd2f419a15"
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Send what is left to the successor contract."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  line: 1019
  has: "address mAddress = ecrecovery(hash, sign);"
  says: "each signature is recovered with the ecrecover precompile"
  for: [what, evidence-1, justification, action]
- id: "count"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [1022, 1024]
  has: "if (managers[mAddress] == 1) {"
  says: "a recovered address counts only when it is a stored manager"
  for: [evidence-1, what]
- id: "quorum"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  line: 1008
  has: "return sManagersCount >= current_min_signatures;"
  says: "the count of manager signatures must reach current_min_signatures"
  for: [what, evidence-1, justification]
- id: "withdraw"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [928, 944]
  has: "require(validSignature(vHash, signatures), \"Valid signatures fail\");"
  says: "withdrawals require the managers' signatures"
  for: [what, evidence-1]
- id: "change"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [960, 973]
  has: "removeManager(removes);"
  says: "createOrSignManagerChange adds and removes managers once the quorum signs"
  for: [notes]
- id: "minsig"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  fn: "current_min_signatures()(uint8)"
  is: 10
  says: "10 manager signatures are required at the block"
  for: [what, evidence-1, justification]
- id: "mcount"
  storage: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  slot: "0x8"
  is: 15
  says: "managerArray holds 15 managers"
  for: [what]
- id: "upgraded"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  fn: "upgrade()(bool)"
  is: true
  says: "the upgrade flag is set"
  for: [what, evidence-2, justification]
- id: "upaddr"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  fn: "upgradeContractAddress()(address)"
  is: "0xc707e0854da2d72c90a7453f8dc224dd937d7e82"
  says: "the successor contract is recorded"
  for: [evidence-2, action]
- id: "sweep"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [1190, 1194]
  has: "address(uint160(upgradeContractAddress)).transfer(address(this).balance);"
  says: "the owner can send all ETH to the successor once upgrade is set"
  for: [evidence-2, justification, action]
- id: "ownerlive"
  nonce: "0x3250dabb584f7fea1bafaff6000ffbbd2f419a15"
  is: 232
  says: "the owner is a live account"
  for: [notes]
- id: "crossout"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [1231, 1251]
  has: "emit CrossOutFunds(from, to, amount, ERC20);"
  says: "users deposit ETH and tokens here to cross them to another chain"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- nervemultisigwalletii-6758d4c4-rotate-signer-before-migrating
---

## What happens

This bridge wallet moved to a successor in 2021 but still holds some ETH. It still pays withdrawals when ten of its 15 managers sign with ECDSA. A quantum attacker who derives ten of those keys can sign the rest to any address.

## Evidence

- [createOrSignWithdraw](https://etherscan.io/address/0x6758d4c4734ac7811358395a8e0c3832ba6ac624#code) recovers each signature with ecrecover and needs ten stored managers.
- [The successor](https://etherscan.io/address/0xc707e0854da2d72c90a7453f8dc224dd937d7e82) is recorded, and the owner can send the ETH there.

## Reviewer notes

### Mechanism

createOrSignWithdraw (NerveMultiSigWalletII 928-957) calls validSignature: getManagerFromSignatures (1011-1033) recovers each signature with the precompile, counts it when managers[recovered] == 1, and needs current_min_signatures (10). It doesn't look at the upgrade flag, so the path stays open. Manager changes take the same signatures. With the flag set, the owner sends all ETH to the successor (1190-1194). Rated MEDIUM (exposure rubric, step 3): the owner moves the funds.

### Checks

- eth_getCode at block 26,700,000: 14,708 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x3250dabb584f7fea1bafaff6000ffbbd2f419a15
- Sourcify for 0x6758d4c4734ac7811358395a8e0c3832ba6ac624: verified, name NerveMultiSigWalletII
- value at block 26,700,000: 0.01 ETH + 0 priced tokens = $14
- Ruled out: the upgrade flag closing withdrawals: they don't check it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
