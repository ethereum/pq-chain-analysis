---
id: contract-f0b9fe84-fixed-signer
format: 2
title: Signed upgrades of this contract stop if its admin key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin key takes real code; the admin still upgrades and freezes it by a direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf0b9fe845a62af2ce023ccce32717e43cc96df09#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xbb772866ceedb937b6be19a1dedd733e9f54ee1a"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Once the admin's account takes real code, upgrade or freeze by a direct call, or have its code answer ERC-1271.
evidence_level: bytecode
checks:
- id: admin
  call: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  fn: admin()(address)
  is: "0xbb772866ceedb937b6be19a1dedd733e9f54ee1a"
  says: admin() is 0xbb77...ee1a
  for: [what, evidence-2]
- id: entry
  selector: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  fn: "upgradeToWithSig(address,bytes)"
  says: upgradeToWithSig(address,bytes) is in the runtime
  for: [what, evidence-1]
- id: prec
  bytecode: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for: [evidence-1]
- id: to-checker
  bytecode: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  has: "bb772866ceedb937b6be19a1dedd733e9f54ee1a9586610ab856"
  says: upgradeToWithSig passes the embedded admin to the signature checker at pc 0xab8
  for: [what, evidence-1]
- id: erc1271
  bytecode: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  has: "630b135d3f60e11b"
  says: the checker calls isValidSignature (0x1626ba7e, built by a shift) on a signer with code
  for: [what, evidence-1]
- id: up-admin
  call: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  data: "0x3659cfe6000000000000000000000000db8e9a751465e4e60eb35877b9c83446fbdee001"
  from: "0xbb772866ceedb937b6be19a1dedd733e9f54ee1a"
  is: "0x"
  says: upgradeTo from the admin goes through at the block
  for: [justification, action, evidence-2]
- id: up-other
  call: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  data: "0x3659cfe6000000000000000000000000db8e9a751465e4e60eb35877b9c83446fbdee001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x47556579"
  says: upgradeTo from anyone else reverts 0x47556579
  for: [justification, evidence-2]
- id: freeze-admin
  call: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  data: "0x62a5af3b"
  from: "0xbb772866ceedb937b6be19a1dedd733e9f54ee1a"
  is: "0x"
  says: freeze from the admin goes through at the block
  for: [justification, action, evidence-2]
- id: not-frozen
  call: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  fn: frozen()(bool)
  is: "false"
  says: the contract is not frozen at the block
  for: [evidence-3, notes]
- id: sig-nonce
  call: "0xf0b9fe845a62af2ce023ccce32717e43cc96df09"
  fn: nonce()(uint256)
  is: "0"
  says: nonce() is 0
  for: [notes]
- id: admin-code
  code: "0xbb772866ceedb937b6be19a1dedd733e9f54ee1a"
  is: empty
  says: the admin has no code
  for: [evidence-3]
- id: admin-nonce
  nonce: "0xbb772866ceedb937b6be19a1dedd733e9f54ee1a"
  is: 276
  says: the admin has sent 276 transactions
  for: [evidence-3]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: upgradeToWithSig checks the immutable admin with ecrecover then ERC-1271; upgradeTo and freeze run for the admin directly at the block, so PQ-19 fits"
  claims: "bd61b5a5b3cba4d9c738991a06c4b4bbf76db1843e74e48ddbd661e909956234"
related: []
---

## What happens

This contract stores an implementation address that its fixed admin changes by a direct call or by a signature, checked with ecrecover first and the admin's ERC-1271 second. If the admin's account takes code that does not answer ERC-1271, signed upgrades stop; direct upgradeTo and freeze still work.

## Evidence

- [upgradeToWithSig](https://etherscan.io/address/0xf0b9fe845a62af2ce023ccce32717e43cc96df09#code) checks the admin's signature with ecrecover, then asks an admin with code through ERC-1271.
- [upgradeTo and freeze](https://etherscan.io/address/0xf0b9fe845a62af2ce023ccce32717e43cc96df09#code) go through for the admin 0xbb77...ee1a by a direct call; any other caller reverts 0x47556579.
- The [admin](https://etherscan.io/address/0xbb772866ceedb937b6be19a1dedd733e9f54ee1a) has no code and has sent 276 transactions; the contract is not frozen.

## Reviewer notes

### Mechanism

The admin is an immutable. upgradeTo(address) and freeze() require CALLER to be the admin (else 0x47556579) and the contract not frozen. upgradeToWithSig(address,bytes) builds a digest and calls a Solady-style checker with the admin (pc 0xab8): for a 65-byte signature it calls the ecrecover precompile (pc 0xbda) and accepts when the result equals the admin (pc 0xc09 to 0xc14); otherwise, for an admin with code, it calls isValidSignature and accepts the magic value. Every entry requires address(this) to be the address it was deployed at. Under EIP-8151 an admin with code recovers nothing and keeps only ERC-1271 and the direct calls.

### Checks

- Header facts at block 26,590,000, from the scaffold; read with sevm 0.7 and the disassembly at the pcs named.
- Live: not frozen; nonce() is 0, so no signed upgrade has been used yet.
- The direct twins were run at the block: upgradeTo to the current implementation and freeze both go through for the admin.
- Pattern changed from PQ-17: the key's holder keeps the same act by a direct call.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): the signer is the admin, with a direct upgradeTo and freeze; moved to PQ-19; confirmed.
