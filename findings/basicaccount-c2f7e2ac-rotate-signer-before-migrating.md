---
id: basicaccount-c2f7e2ac-rotate-signer-before-migrating
format: 2
title: "An account's owner loses signed orders if it takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the recovery account can take the ownership over by direct calls."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"
  name: "BasicAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed#code
  proxy_of: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  copies: 1
  family:
  upgradeable:
  admin: "0xa8088ad31bcd1459d12ae6355119d3f4bf37d751"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Hand the ownership to the recovery account before the owner's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  file: "contracts/core/lib/EngineBlox.sol"
  line: 1985
  has: "address signer = ecrecover(messageHash, v, r, s);"
  says: "a signed order is recovered with ecrecover"
  for: [what, evidence-1, justification, notes]
- id: match
  source: "0x3500b5a7b73d691b32cec7bb7346dc16e78808a3"
  file: "contracts/core/lib/EngineBlox.sol"
  lines: [1849, 1868]
  has: "recoveredSigner != metaTx.params.signer"
  says: "the result must be the signer the order names"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: owner
  call: "0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"
  fn: "owner()(address)"
  is: "0xa8088ad31bcd1459d12ae6355119d3f4bf37d751"
  says: "the owner"
  for: [what, evidence-2, notes]
- id: owner-key
  code: "0xa8088ad31bcd1459d12ae6355119d3f4bf37d751"
  is: "empty"
  says: "the owner has no code"
  for: [what, evidence-2, notes]
- id: owner-key-live
  nonce: "0xa8088ad31bcd1459d12ae6355119d3f4bf37d751"
  min: 18
  says: "it has sent transactions"
  for: [notes]
- id: recovery
  call: "0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"
  fn: "getRecovery()(address)"
  is: "0xcf66aeac8db621dd9e1d4b388eec69a116ceddfc"
  says: "the recovery account"
  for: [what, evidence-2, notes]
- id: recovery-key
  code: "0xcf66aeac8db621dd9e1d4b388eec69a116ceddfc"
  is: "empty"
  says: "the recovery account has no code"
  for: [notes]
- id: request
  call: "0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"
  data: "0x538cdba8"
  from: "0xcf66aeac8db621dd9e1d4b388eec69a116ceddfc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the recovery account starts a transfer of the ownership to itself by a direct call"
  for: [what, evidence-2, justification, action, notes]
- id: request-other
  call: "0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"
  data: "0x538cdba8"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "a stranger can not"
  for: [notes]
- id: to-recovery
  source: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  file: "contracts/core/security/SecureOwnable.sol"
  line: 121
  has: "abi.encode(getRecovery())"
  says: "the new owner is the recovery account"
  for: [justification, notes]
- id: approve
  source: "0xcd82b509a099b69e612ebc8c20bbe9f900b17402"
  file: "contracts/core/security/SecureOwnable.sol"
  lines: [136, 139]
  has: "SharedValidation.validateOwnerOrRecovery(owner(), getRecovery());"
  says: "the owner or the recovery account completes it by a direct call"
  for: [justification, action, notes]
- id: delay
  call: "0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"
  fn: "getTimeLockPeriodSec()(uint256)"
  is: 86400
  says: "after a delay of one day"
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"]
  is: 0
  says: "the contract holds no ETH"
  for: [what, notes]
- id: clone
  bytecode: "0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed"
  has: "cd82b509a099b69e612ebc8c20bbe9f900b17402"
  says: "the address is a minimal proxy of the account code"
  for: [proxy_of, upgradeable, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed orders recover with ecrecover (EngineBlox 1849-1868, 1985), no ERC-1271; the recovery account can start and finish an ownership transfer by direct calls after a day; INFORMATIONAL fits."
  claims: "6749c51ba05a1add1072e2af5cc5c9a9e026340e88929392aab4cf34ddf0d2b7"
related: []
---

## What happens

The owner of this smart account orders its instant actions by ECDSA signatures that a broadcaster submits. If the owner's account takes real code, those orders are refused; an EIP-7702 delegation keeps working. The recovery account can take the ownership over by direct calls. It holds no ETH.

## Evidence

- Signed orders in [the engine it links](https://etherscan.io/address/0x3500b5a7b73d691b32cec7bb7346dc16e78808a3#code) count only when ecrecover returns the signer they name.
- [The account](https://etherscan.io/address/0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed) has a separate recovery account, which can start an ownership transfer to itself at this block.

## Reviewer notes

### Mechanism

A minimal proxy of BasicAccount, 0xcd82b509a099b69e612ebc8c20bbe9f900b17402, which links the EngineBlox library 0x3500b5a7b73d691b32cec7bb7346dc16e78808a3. The functions ending in WithMetaTx or RequestAndApprove check the named signer's role, then recover the signature with ecrecover and compare (lines 1849 to 1868 and 1985). Under EIP-8151 an owner with real code recovers to nothing. transferOwnershipRequest (SecureOwnable.sol, line 110) and transferOwnershipDelayedApproval (line 136) need no signature and make the recovery account the owner after one day.

### Checks

- eth_getCode at block 26,732,540: 45 bytes
- EIP-1167 clone of 0xcd82b509a099b69e612ebc8c20bbe9f900b17402 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,732,540: 0xa8088ad31bcd1459d12ae6355119d3f4bf37d751
- Etherscan for 0xc2f7e2ac8283ee9cff8d484acba0b91ade3f64ed: verified, name BasicAccount
- Etherscan for 0xcd82b509a099b69e612ebc8c20bbe9f900b17402: verified, name BasicAccount
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The account code's own address has an entry, `contract-cd82b509-rotate-signer-before-migrating`; it is locked against set-up, and each account is a proxy like this one.
- Set up in block 26,542,517 and not used since.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
