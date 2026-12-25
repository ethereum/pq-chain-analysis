---
id: waymontsafepolicyguardiansigner-5b34e701-owner-ecdsa-keys
format: 2
title: "Waymont co-signs Safes with one policy guardian ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged guardian key plus one owner key moves a Safe's funds; a 3-of-5 Safe can replace the guardian."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  name: "WaymontSafePolicyGuardianSigner"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5b34e701393b197d267e6619d01711121f3e87ce#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the Safes a co-signer that checks post-quantum signatures."
evidence_level: source
checks:
- id: "rec"
  source: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  file: "src/WaymontSafePolicyGuardianSigner.sol"
  line: 291
  has: "address signer = ecrecover(dataHash, v, r, s);"
  says: "the signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "cmp"
  source: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  file: "src/WaymontSafePolicyGuardianSigner.sol"
  line: 295
  has: "if (signer == _policyGuardian || (signer == secondaryPolicyGuardian && signer != address(0)) || _policyGuardian == address(0) || policyGuardianPermanentlyDisabled || policyGuardianDisabled[Safe(payable(msg.sender))]) return bytes4(0x20c13b0b);"
  says: "it passes for the stored guardian keys or when the guardian is disabled"
  for:
  - evidence-1
  - what
- id: "revert"
  source: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  file: "src/WaymontSafePolicyGuardianSigner.sol"
  line: 301
  has: "revert(\"Invalid policy guardian signature.\");"
  says: "otherwise it refuses"
  for:
  - evidence-1
- id: "refuse"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  data: "0x20c13b0b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae"
  reverts_with: "Invalid policy guardian signature."
  says: "a signature that does not recover to the guardian key is refused for the Safe"
  for:
  - evidence-1
- id: "sowners"
  call: "0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae"
  fn: "getOwners()(address[])"
  is: ["0x93684d94d5e149a99b8e6027e029da5631ec0564", "0x5b34e701393b197d267e6619d01711121f3e87ce"]
  says: "this contract is an owner of Safe 0x7c97...48ae"
  for:
  - evidence-2
- id: "sth"
  call: "0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs both owners"
  for:
  - evidence-2
- id: "seth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae"]
  is: "2982586485162696806"
  says: "that Safe holds 2.98 ETH"
  for:
  - evidence-2
- id: "rowners"
  call: "0x67d7f935116f6482c6ecfa15384e3646a19f8a62"
  fn: "getOwners()(address[])"
  is: ["0x49faa6e8dbb373887a3b1268db3cdf8e3ec9f15c", "0x5b34e701393b197d267e6619d01711121f3e87ce"]
  says: "this contract is an owner of Safe 0x67d7...8a62"
  for:
  - evidence-2
- id: "pg"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  fn: "policyGuardian()(address)"
  is: "0xcb9400b032daf2d0b08dc6c4de16123f7567e510"
  says: "the stored guardian key is 0xcb94...e510"
  for:
  - what
- id: "mgr"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  fn: "policyGuardianManager()(address)"
  is: "0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a"
  says: "the manager is 0x6716...f61a"
  for:
  - justification
  - action
- id: "mth"
  call: "0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of them must confirm"
  for:
  - justification
  - action
- id: "setok"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  data: "0xeda2f3dc0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x67161d9ad1478ae44b35d24985f2d7c4cb88f61a"
  is: "0x"
  says: "setPolicyGuardian called by the manager succeeds"
  for:
  - justification
  - action
- id: "rth"
  call: "0x67d7f935116f6482c6ecfa15384e3646a19f8a62"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the second Safe also needs both owners"
  for:
  - evidence-2
- id: "reth"
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67d7f935116f6482c6ecfa15384e3646a19f8a62"]
  is: 124116460000000000000
  says: "the second Safe holds 124.1 rETH"
  for:
  - evidence-2
- id: "r-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x67d7f935116f6482c6ecfa15384e3646a19f8a62"]
  is: 1445800538614575563
  says: "and 1.45 ETH"
  for:
  - evidence-2
- id: "secondary"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  fn: "secondaryPolicyGuardian()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no secondary guardian is set"
  for:
  - notes
- id: "not-off"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  fn: "policyGuardianPermanentlyDisabled()(bool)"
  is: false
  says: "the guardian is not switched off for good"
  for:
  - what
  - notes
- id: "on-for-a"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  fn: "policyGuardianDisabled(address)(bool)"
  args: ["0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae"]
  is: false
  says: "the guardian is on for the first Safe"
  for:
  - evidence-2
- id: "on-for-b"
  call: "0x5b34e701393b197d267e6619d01711121f3e87ce"
  fn: "policyGuardianDisabled(address)(bool)"
  args: ["0x67d7f935116f6482c6ecfa15384e3646a19f8a62"]
  is: false
  says: "and for the second"
  for:
  - evidence-2
- id: "pg-live"
  nonce: "0xcb9400b032daf2d0b08dc6c4de16123f7567e510"
  min: 1797
  says: "the guardian key has sent 1,797 transactions"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature passes for the stored guardian's ECDSA signature and the guardian is on for the Safes named; each Safe's owners must replace this co-owner for a post-quantum fix: MEDIUM fits."
  claims: "01ffd6d30ebd022d40c8f348545eea791a15bb71a29cb60197b8f0db9987bbe1"
related:
- waymontsafepolicyguardiansigner-5b34e701-rotate-signer-before-migrating
---

## What happens

This contract is a co-owner of users' Safes and approves what its policy guardian key has signed with ECDSA. A quantum attacker who derives that key and one owner's key can move the funds of a 2-of-2 Safe that relies on it.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x5b34e701393b197d267e6619d01711121f3e87ce#code) recovers the signature with ECDSA and passes only for the stored guardian key, unless the guardian is disabled.
- It co-owns [this Safe](https://etherscan.io/address/0x7c9735521ad7d81f57bc56bc85b5bc885d4748ae) (2.98 ETH) and [another](https://etherscan.io/address/0x67d7f935116f6482c6ecfa15384e3646a19f8a62) (124.1 rETH, 1.45 ETH), both with threshold 2 of 2 owners.

## Reviewer notes

### Mechanism

Safes on singleton 0xc962e67d9490e154d81181879ddf4cd3b65d2132 list this contract as an owner and ask it with v=0 through the legacy isValidSignature(bytes,bytes). isValidSignature (lines 274-302) recovers one 65-byte signature with ecrecover over keccak256(_data) and passes if the signer is policyGuardian (0xcb94...e510) or a nonzero secondaryPolicyGuardian (zero at the block), or if the guardian is off: policyGuardian zero, permanently disabled, or policyGuardianDisabled[msg.sender]. Otherwise it passes only for _tempApprovedDataHash, set inside _validateSignatures. The manager (Safe 0x6716...f61a, threshold 3 of 5) can setPolicyGuardian, setSecondaryPolicyGuardian, disablePolicyGuardianGlobally or disablePolicyGuardianPermanently, and hand the role on in two steps. Rated MEDIUM (exposure rubric, step 3): each Safe's owners have to replace this co-owner, or the manager has to switch the guardian off.

### Checks

- eth_getCode at block 26,700,000: 5,972 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x5b34e701393b197d267e6619d01711121f3e87ce: verified, name WaymontSafePolicyGuardianSigner
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: no secondary guardian, not permanently disabled, and the guardian on for both Safes named; the second Safe holds 124.1 rETH and 1.45 ETH with threshold 2. The guardian key has sent 1,797 transactions; the manager Safe has five owners.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the second Safe's holdings and the guardian state checks.
