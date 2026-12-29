---
id: flockrewardpool-81e741f9-rotate-signer-before-migrating
format: 2
title: "Reward claims stop if the admin's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the admin's account takes real code; it can name another signer by a direct call, even afterwards."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x81e741f9a342604af36b00365c1add26163ad626"
  name: "FlockRewardPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81e741f9a342604af36b00365c1add26163ad626#code
  proxy_of: "0x22754dad1b54ce707997afce9a78a3413045f784"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb6523d5d33d29a7e6573330310e3f0e6157e9f06"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another admin with addAdmin before the current admin's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x22754dad1b54ce707997afce9a78a3413045f784"
  file: "contracts/reward/FlockRewardPool.sol"
  line: 193
  has: "address recovered = hash.toEthSignedMessageHash().recover(reward.signature);"
  says: "claim recovers the signer of a reward with ECDSA"
  for: [what, evidence-1, justification, notes]
- id: match
  source: "0x22754dad1b54ce707997afce9a78a3413045f784"
  file: "contracts/reward/FlockRewardPool.sol"
  line: 194
  has: "require(isAdmin(recovered), \"Invalid signature\");"
  says: "the signer must be an admin"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0x22754dad1b54ce707997afce9a78a3413045f784"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x22754dad1b54ce707997afce9a78a3413045f784"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signed
  call: "0x81e741f9a342604af36b00365c1add26163ad626"
  data: "0x638ac63000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000007e57000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ea495f960243a846304f4f77af725c4214ba6c9114d328a29b6712ce7c4dcd7e30c21a0ee4dcfeebd4793e8458633cad08118e4956d68748433658906561c4391c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0x0000000000000000000000000000000000007e57":
      code: "0x60015f5260205ff3"
    "0x81e741f9a342604af36b00365c1add26163ad626":
      stateDiff:
        "0xec506dfa273b51989632259ed9c63e160e61bff5202e6a55d2c8927ffef177ed": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc78bf0fb1936b98101d7cdaa1e3d9e5fe8802eefa2b5202ec6a6a3680d866965": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "a reward signed by a test key is paid once that key is an admin"
  for: [evidence-1, notes]
- id: signed-other
  call: "0x81e741f9a342604af36b00365c1add26163ad626"
  data: "0x638ac63000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000007e57000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ea495f960243a846304f4f77af725c4214ba6c9114d328a29b6712ce7c4dcd7e30c21a0ee4dcfeebd4793e8458633cad08118e4956d68748433658906561c4391c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0x0000000000000000000000000000000000007e57":
      code: "0x60015f5260205ff3"
    "0x81e741f9a342604af36b00365c1add26163ad626":
      stateDiff:
        "0xec506dfa273b51989632259ed9c63e160e61bff5202e6a55d2c8927ffef177ed": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "Invalid signature"
  says: "the same reward is refused while it is not"
  for: [evidence-1, justification, notes]
- id: admin-role
  call: "0x81e741f9a342604af36b00365c1add26163ad626"
  fn: "isAdmin(address)(bool)"
  args: ["0xb145d95d3408dcb602d4bcc03a42e45be8724816"]
  is: true
  says: "this account is an admin"
  for: [admin, what, evidence-2, notes]
- id: admin-key
  code: "0xb145d95d3408dcb602d4bcc03a42e45be8724816"
  is: "empty"
  says: "it has no code"
  for: [what, evidence-2, notes]
- id: admin-key-live
  nonce: "0xb145d95d3408dcb602d4bcc03a42e45be8724816"
  min: 24
  says: "it has sent transactions"
  for: [notes]
- id: replace
  call: "0x81e741f9a342604af36b00365c1add26163ad626"
  data: "0x7048027500000000000000000000000000000000000000000000000000000000000000bb"
  from: "0xb145d95d3408dcb602d4bcc03a42e45be8724816"
  is: "0x"
  says: "the admin names another signer by a direct call to addAdmin"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0x81e741f9a342604af36b00365c1add26163ad626"
  data: "0x7048027500000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: unstake
  source: "0x22754dad1b54ce707997afce9a78a3413045f784"
  file: "contracts/reward/FlockRewardPool.sol"
  line: 126
  has: "require(block.timestamp >= stakedAt[msg.sender] + lockPeriod, \"Tokens are locked\");"
  says: "stakers take their stake out by a direct call, with no signature"
  for: [what, notes]
- id: logic
  storage: "0x81e741f9a342604af36b00365c1add26163ad626"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000022754dad1b54ce707997afce9a78a3413045f784"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims need an admin's ECDSA signature; the proxy's slot, the plain-key admin and its direct addAdmin (others refused) are read, so only the admin's own migration matters. INFORMATIONAL, covered."
  claims: "cb6203799d621f094d8ad2ed526d63569bbe10fcf029ba3b418d3527bb7dea3e"
related: []
---

## What happens

Users claim task rewards from this pool only with a reward an admin signed by ECDSA. Its admin is one account; if that takes real code, claims are refused until it names another admin. An EIP-7702 delegation keeps working, and stakes come out without a signature.

## Evidence

- claim in [the code](https://etherscan.io/address/0x22754dad1b54ce707997afce9a78a3413045f784#code) pays a reward only when ECDSA recovers an admin.
- [The admin](https://etherscan.io/address/0xb145d95d3408dcb602d4bcc03a42e45be8724816) has no code and can name another with addAdmin by a direct call.

## Reviewer notes

### Mechanism

The proxy runs 0x22754dad1b54ce707997afce9a78a3413045f784. claim (line 180) hashes the reward and requires the recovered signer to hold the admin role (lines 193 and 194). Under EIP-8151 an admin with real code recovers to nothing, so claims revert. addAdmin asks only that the caller be an admin, so the account can name another after it has taken code too. unstake (line 121) needs no signature.

### Checks

- eth_getCode at block 26,732,540: 2,227 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x22754dad1b54ce707997afce9a78a3413045f784
- EIP-1967 admin slot at block 26,732,540: 0xb6523d5d33d29a7e6573330310e3f0e6157e9f06
- Sourcify for 0x81e741f9a342604af36b00365c1add26163ad626: verified, name TransparentUpgradeableProxy
- Sourcify for 0x22754dad1b54ce707997afce9a78a3413045f784: verified, name FlockRewardPool
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `flockrewardpool-22754dad-rotate-signer-before-migrating`; the admin here is this address's own.
- The reward was signed with a key made for the test, for a stub token and a task set by the override. The contract's only role event is the grant to this admin at deployment, in block 23,170,262.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
