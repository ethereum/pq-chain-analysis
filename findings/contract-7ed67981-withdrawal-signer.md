---
id: contract-7ed67981-withdrawal-signer
format: 2
title: "Two forged keys pay this vault's USDT out"
status: confirmed
severity: LOW
justification: "Two forged keys take everything; the owner can switch the signer off and withdraw the money."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x7ed67981362846fe5c49f90c2f8c54ab1147a41d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7ed67981362846fe5c49f90c2f8c54ab1147a41d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe848e0cb822f17be8b0df5d376946af81f08a87f"
value:
  usd: 53269
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Set the signer to an unusable address and withdraw the tokens to a post-quantum wallet."
evidence_level: executed
checks:
- id: cmp
  bytecode: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  has: 5050604051601f1901516002546001600160a01b039081169116149d
  says: after the ecrecover call the recovered address is compared with the signer in slot 2
  for:
  - evidence-1
  - what
  - justification
- id: signer
  storage: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  slot: '0x2'
  is: '0x00000000000000000000000090fde08c111e0ffa728a87047e0b16418b23bd5f'
  says: the stored signer is 0x90fd...bd5f
  for:
  - what
  - evidence-1
- id: signer-eoa
  code: '0x90fde08c111e0ffa728a87047e0b16418b23bd5f'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: withdrawer
  storage: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  slot: '0x3'
  is: '0x0000000000000000000000005c7f5f73203fbe233943e27210be919cb2f5a2d2'
  says: the withdrawer is 0x5c7f...a2d2 and the withdrawals-blocked bit is clear
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  has: 600280546001600160a01b031916
  says: setSignerAddresses overwrites slot 2 after the owner check
  for:
  - evidence-3
  - justification
  - action
- id: owner
  call: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  fn: owner()(address)
  is: '0xe848e0cb822f17be8b0df5d376946af81f08a87f'
  says: the owner is 0xe848...87f
  for:
  - evidence-3
- id: owner-live
  nonce: '0xe848e0cb822f17be8b0df5d376946af81f08a87f'
  min: 166
  says: the owner key has sent 166 transactions
  for:
  - notes
- id: withdrawer-eoa
  code: "0x5c7f5f73203fbe233943e27210be919cb2f5a2d2"
  is: empty
  says: "the withdrawer is a plain account, so its key can be recovered too"
  for: [what, justification]
- id: switch-off
  call: "0x7ed67981362846fe5c49f90c2f8c54ab1147a41d"
  data: "0xfaa156cf000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe848e0cb822f17be8b0df5d376946af81f08a87f"
  is: "0x"
  says: "the owner can point the signer at an address nobody has a key for"
  for: [justification, action, evidence-3]
- id: new-withdrawer
  call: "0x7ed67981362846fe5c49f90c2f8c54ab1147a41d"
  data: "0xc796e2bb000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe848e0cb822f17be8b0df5d376946af81f08a87f"
  is: "0x"
  says: "the owner can change the withdrawer"
  for: [evidence-3]
- id: owner-exit
  call: "0x7ed67981362846fe5c49f90c2f8c54ab1147a41d"
  data: "0x6b63d697000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0xe848e0cb822f17be8b0df5d376946af81f08a87f"
  is: "0x"
  says: "the owner withdraws the USDT without a signature"
  for: [justification, action, evidence-3]
- id: held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x7ed67981362846fe5c49f90c2f8c54ab1147a41d"]
  is: 53327353598
  says: "the contract's USDT, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x5c7f5f73203fbe233943e27210be919cb2f5a2d2"
  data: "0x00000000"
  override:
    "0x5c7f5f73203fbe233943e27210be919cb2f5a2d2":
      code: "0x36600557005b62000104620000775f395f5f620001045f5f737ed67981362846fe5c49f90c2f8c54ab1147a41d5af16200003b573d5f5f3e3d5ffd5b620000246200017b5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff39003afee00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000c6a8ed6fe000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b2e19e100213b93e07d971ad176843677a13c69f4bade965f35dbb94e353de503d6376a5323a80e38dbd5492cd277f6b88a73c9c348c629937c240fdb8b178041b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x7ed67981362846fe5c49f90c2f8c54ab1147a41d":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  is: "0x0000000000000000000000000000000000000000000000000000000c6a8ed6fe"
  says: "with a test key as signer, its signature sends the vault's whole USDT to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x5c7f5f73203fbe233943e27210be919cb2f5a2d2"
  data: "0x00000000"
  override:
    "0x5c7f5f73203fbe233943e27210be919cb2f5a2d2":
      code: "0x36600557005b62000104620000775f395f5f620001045f5f737ed67981362846fe5c49f90c2f8c54ab1147a41d5af16200003b573d5f5f3e3d5ffd5b620000246200017b5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff39003afee00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000c6a8ed6fe000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041cbe52354e5192f924312871f050dc27f1f32609d9a121959c569a11dc4b188c0182ebd6e16ed17e25d648ed4b0157134ca3db78a694a74b78a537797d9d244601c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x7ed67981362846fe5c49f90c2f8c54ab1147a41d":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x5c7f5f73203fbe233943e27210be919cb2f5a2d2"
  data: "0x00000000"
  override:
    "0x5c7f5f73203fbe233943e27210be919cb2f5a2d2":
      code: "0x36600557005b62000104620000775f395f5f620001045f5f737ed67981362846fe5c49f90c2f8c54ab1147a41d5af16200003b573d5f5f3e3d5ffd5b620000246200017b5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af162000072573d5f5f3e3d5ffd5b60205ff39003afee00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000c6a8ed6fe000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b2e19e100213b93e07d971ad176843677a13c69f4bade965f35dbb94e353de503d6376a5323a80e38dbd5492cd277f6b88a73c9c348c629937c240fdb8b178041b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
- id: off-then-out
  call: "0xe848e0cb822f17be8b0df5d376946af81f08a87f"
  data: "0x00000000"
  override:
    "0xe848e0cb822f17be8b0df5d376946af81f08a87f":
      code: "0x62000024620000a75f395f5f620000245f5f737ed67981362846fe5c49f90c2f8c54ab1147a41d5af162000035573d5f5f3e3d5ffd5b62000024620000cb5f395f5f620000245f5f737ed67981362846fe5c49f90c2f8c54ab1147a41d5af16200006b573d5f5f3e3d5ffd5b62000024620000ef5f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af1620000a2573d5f5f3e3d5ffd5b60205ff3faa156cf000000000000000000000000000000000000000000000000000000000000dead6b63d697000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec770a08231000000000000000000000000e848e0cb822f17be8b0df5d376946af81f08a87f"
  is: "0x0000000000000000000000000000000000000000000000000000000c6a9c4af4"
  says: "after the owner switches the signer off, it still withdraws all the USDT"
  for: [justification, action, notes]
- id: own-money
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 21465946
  to: 21465946
  topics: ["0x000000000000000000000000e848e0cb822f17be8b0df5d376946af81f08a87f", "0x0000000000000000000000007ed67981362846fe5c49f90c2f8c54ab1147a41d"]
  has: "0x000000000000000000000000000000000000000000000000000000012a05f200"
  says: "the owner itself paid in 5,000 USDT at once"
  for: [whose]
- id: others-money
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 20921376
  to: 20921376
  topics: ["0x00000000000000000000000069925f289f664e5ad1e3e06267e398d402520d5d", "0x0000000000000000000000007ed67981362846fe5c49f90c2f8c54ab1147a41d"]
  has: "0x000000000000000000000000000000000000000000000000000000012a05f200"
  says: "so did another account"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the owner (no code) points the signer at 0xdead and still withdraws all USDT (switch-off, off-then-out); two keys are needed, as the title says"
  claims: "bc4a6a4c8d2225f6b6ef171d5a289dd71931195fd3a60e91157981660be3d75e"
related: [contract-7ed67981-rotate-signer-before-migrating]
---

## What happens

This vault pays tokens out when its withdrawer account sends a withdrawal that one stored key signed with ECDSA. A quantum attacker who recovers both keys sends the vault's 53,327 USDT to itself.

## Evidence

- [withdraw](https://etherscan.io/address/0x7ed67981362846fe5c49f90c2f8c54ab1147a41d#code) accepts one caller, the withdrawer, and compares the recovered address with one stored signer.
- In a simulation, a test key as signer sends all 53,327 USDT of [the vault](https://etherscan.io/address/0x7ed67981362846fe5c49f90c2f8c54ab1147a41d) to the attacker; another key is refused.
- The [owner](https://etherscan.io/address/0xe848e0cb822f17be8b0df5d376946af81f08a87f) can change the signer and the withdrawer, and withdraw any token without a signature.

## Reviewer notes

### Mechanism

Unverified code. withdraw(address,uint256,address,bytes) (0x9003afee) requires the caller to be the address in slot 3, recovers the signature and requires slot 2. The withdrawer is a plain account, so its key can be recovered like the signer's; the run calls from that address.

setSignerAddresses and ownerWithdrawERC20 check only the owner. With the signer at an address nobody has a key for, a forged signature counts for nothing and the owner still takes the tokens out: LOW.

### Checks

- eth_getCode at block 26,732,540: 4,855 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,732,540: 0xe848e0cb822f17be8b0df5d376946af81f08a87f
- Sourcify and Etherscan for 0x7ed67981362846fe5c49f90c2f8c54ab1147a41d: not verified
- value at block 26,732,540: 0.00 ETH + 2 priced tokens = $53,269

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the switch and the withdrawal in one sequence; LOW holds.
