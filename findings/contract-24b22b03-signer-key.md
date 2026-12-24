---
id: contract-24b22b03-signer-key
format: 2
title: "Token bridge releases tokens on one authority's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the tokens; the owner, a 2-of-3 multisig, can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6#code
  proxy_of: "0xfbccab8bf6c874db3b7591a292063f3987d86a13"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6e3ee03b880a4f1399971e4c0b696ae5b2c289c0"
value:
  usd: 36592
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature of its authority."
evidence_level: bytecode
checks:
- id: "auth"
  call: "0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6"
  fn: "waxAuthority()(address)"
  is: "0xa85bb41096bbdb725994dfaa996e3451610a5250"
  says: "the stored authority key is 0xa85b...5250, the address recovered in recent releases"
  for:
  - what
  - evidence-2
  - justification
- id: "auth-slot"
  storage: "0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6"
  slot: "0xcc"
  is: "0x000000000000000000000001a85bb41096bbdb725994dfaa996e3451610a5250"
  says: "slot 0xcc holds the authority key and the active flag set to 1"
  for:
  - what
  - evidence-2
- id: "withdraw-sel"
  bytecode: "0xfbccab8bf6c874db3b7591a292063f3987d86a13"
  has: "0x353a25c0"
  says: "the implementation has the signed release function"
  for:
  - what
  - evidence-2
- id: "rotate-sel"
  selector: "0xfbccab8bf6c874db3b7591a292063f3987d86a13"
  fn: "updateAuthority(address)"
  says: "the implementation has updateAuthority, owner-only, which writes the authority key"
  for:
  - evidence-2
  - evidence-3
- id: "auth-sel"
  selector: "0xfbccab8bf6c874db3b7591a292063f3987d86a13"
  fn: "waxAuthority()"
  says: "the implementation exposes the authority key"
  for:
  - evidence-2
- id: "owner"
  call: "0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6"
  fn: "owner()(address)"
  is: "0x6e3ee03b880a4f1399971e4c0b696ae5b2c289c0"
  says: "the owner is a multisig contract"
  for:
  - evidence-3
  - justification
  - admin
- id: "safe-threshold"
  call: "0x6e3ee03b880a4f1399971e4c0b696ae5b2c289c0"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "the owner multisig needs 2 of its 3 owners"
  for:
  - evidence-3
  - justification
- id: "safe-owners"
  call: "0x6e3ee03b880a4f1399971e4c0b696ae5b2c289c0"
  fn: "getOwners()(address[])"
  is: ["0xdf9af67cfea093d32ef7398b375b291f9934cd34", "0xdd7d7872a4c6e1e798411eca1a87a28351b8cb7e", "0x73215ad8d1b7646f7114519165d8df8e6d165e1b"]
  says: "the owner multisig has three owners"
  for:
  - evidence-3
- id: "tx-recent"
  tx: "0x99a4e8d06a93564f1685cf41f12a72cf94868bf838000416fcbf20c7a5963696"
  to: "0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6"
  ok: true
  says: "a signed release succeeded at block 26,351,932"
  for:
  - whose
  - what
  - evidence-1
  - justification
- id: "up-admin"
  storage: "0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000008a6344d2b0a0d80763cde48281ff06d2845004ce"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0x8a6344d2b0a0d80763cde48281ff06d2845004ce"
  fn: "owner()(address)"
  is: "0x6e3ee03b880a4f1399971e4c0b696ae5b2c289c0"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: slot 0xcc holds the one authority key that the real release recovered, updateAuthority is the owner's, and the 2-of-3 multisig owns the proxy's admin contract"
  claims: "333a2b43a4652bd70d9f06b9e013f571add0480f16c31c7d1610b7c21992257e"
related:
- contract-24b22b03-rotate-signer-before-migrating
---

## What happens

This bridge releases the tokens it holds when one stored authority key signs with ECDSA. A quantum attacker who derives that key can sign releases of every token and NFT in it to any address.

## Evidence

- [A release](https://etherscan.io/tx/0x99a4e8d06a93564f1685cf41f12a72cf94868bf838000416fcbf20c7a5963696) signed by the authority key succeeded in block 26,351,932.
- [The contract](https://etherscan.io/address/0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6) stores one authority key; its code has the signed release function and a setter for the key.
- The owner is a [2-of-3 multisig](https://etherscan.io/address/0x6e3ee03b880a4f1399971e4c0b696ae5b2c289c0); a new key would still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified. Function 0x353a25c0 checks the token is approved, recovers a 65-byte signature with ecrecover, compares it with slot 0xcc (waxAuthority()), marks the id used and transfers the token. 0x94fbd02b does the same for NFTs. updateAuthority is the owner's. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,240 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xfbccab8bf6c874db3b7591a292063f3987d86a13
- EIP-1967 admin slot at block 26,700,000: 0x8a6344d2b0a0d80763cde48281ff06d2845004ce
- Sourcify for 0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6: verified, name AdminUpgradeabilityProxy
- Sourcify and Etherscan for 0xfbccab8bf6c874db3b7591a292063f3987d86a13: not verified
- value at block 26,700,000: 0.00 ETH + 6 priced tokens = $36,592
- Ruled out: a second signature or a delay: the function pays in the same call.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; whose set to users (a bridge's releases pay its users); MEDIUM kept (exposure rubric, step 3: the multisig upgrades through the admin contract).
