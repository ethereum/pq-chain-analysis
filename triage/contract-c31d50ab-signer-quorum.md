---
id: contract-c31d50ab-signer-quorum
format: 2
title: "Three of six admins' forgeable signatures control this contract"
status: candidate
severity: MEDIUM
justification: "Three forged keys withdraw its ETH; the code is fixed, but the admins still sign and can move it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xe55bac87563faf1cbd97d7a0ea43c0b6ba67543a9b1e56b177403eaeeea2b185.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a contract that checks post-quantum admin signatures and withdraw the ETH to it."
evidence_level: bytecode
checks:
- id: "ecrecover"
  bytecode: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  has: "60019060a0016020604051602081039080840390855afa15"
  says: "the runtime calls the ecrecover precompile (address 1) with the standard 128-byte-in/32-byte-out layout"
  for: [what, evidence-1, justification, action]
- id: "admincount"
  call: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  fn: "adminCount()(uint256)"
  is: 6
  says: "six admins are stored"
  for: [what]
- id: "adminthresh"
  call: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  fn: "adminThreshold()(uint256)"
  is: 3
  says: "three admin signatures are required"
  for: [what, evidence-1, justification]
- id: "confignonce"
  call: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  fn: "configNonce()(uint256)"
  is: 3
  says: "the shared config nonce used by the signed admin/config/withdraw functions"
  for: [evidence-2, notes]
- id: "updatesel"
  bytecode: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  has: "8063f3bbde7514610a23"
  says: "selector 0xf3bbde75 is in the dispatcher"
  for: [evidence-1]
- id: "withdrawsel"
  bytecode: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  has: "806305ebeeb014610308"
  says: "selector 0x05ebeeb0 (ETH withdrawal) is in the dispatcher"
  for: [what, evidence-1, justification]
- id: "updatesstore"
  bytecode: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  has: "60028190556001859055600380549060"
  says: "the admin-update path writes storage slot 2 then slot 1 and reads/increments slot 3"
  for: [what]
- id: "adminupdated"
  bytecode: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  has: "6a0619980e382609595b29038833ee03e1236850b99e19ed6a345861627234be"
  says: "a log with topic keccak256('AdminUpdated(address,bool,uint256)') is emitted on that path"
  for: [what]
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc31d50abc481491a0b78ffb594a25322d2747792"]
  is: "1000000000000000"
  says: "the contract holds 0.001 ETH"
  for: [what]
- id: "recent"
  tx: "0x555345584347468debcf6332e50b0d4faa9548489484b7e59edb9d7214d94ad2"
  to: "0xc31d50abc481491a0b78ffb594a25322d2747792"
  ok: true
  says: "a change under the admins' signatures succeeded in block 25,682,184"
  for: [evidence-2, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-c31d50ab-rotate-signer-before-migrating
---

## What happens

This contract withdraws its ETH and changes its settings when three of its six admins sign with ECDSA. A quantum attacker who derives three of those keys can take the ETH and replace the admins.

## Evidence

- [The code](https://etherscan.io/address/0xc31d50abc481491a0b78ffb594a25322d2747792#code) recovers the admins' signatures with ecrecover before a withdrawal or an admin change.
- [A signed change](https://etherscan.io/tx/0x555345584347468debcf6332e50b0d4faa9548489484b7e59edb9d7214d94ad2) went through in August 2026.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode and a decompiler. 0x05ebeeb0 (withdraw ETH), 0xf3bbde75 (admin update: count, threshold and members) and 0x15730cad (feed setting) share one check: adminThreshold (3) signatures over the call and configNonce, recovered with the precompile and required to be admins. configNonce is 3. No proxy and no owner. Rated MEDIUM (exposure rubric, step 3): a new contract, which the admins can fund by a signed withdrawal.

### Checks

- eth_getCode at block 26,700,000: 14,888 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xc31d50abc481491a0b78ffb594a25322d2747792: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $2
- Ruled out: one signature being enough: adminThreshold is 3.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
