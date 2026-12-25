---
id: contract-d730df52-signer-quorum
format: 2
title: "Bridge pays batches on three of four relayers' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pay out the safe; the proxy admin's owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd730df52f2575da8560d02d84fe39fbf518f5497#code
  proxy_of: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x95f77c94b2e4943e4860827794782a6e9a6a85d3"
value:
  usd: 133011
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relayer signatures."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the signature is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas"
  for: [evidence-1, what, justification, action, notes]
- id: "siglen"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "5b600082516041146117aa57"
  says: "the recovery takes only 65-byte ECDSA signatures"
  for: [evidence-1, notes]
- id: "zeroed"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "6040805160008152"
  says: "the output word is set to zero before the recovery, so an empty answer reads as address(0)"
  for: [what, notes]
- id: "isrelayer"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "600061124d86838151811061123f5761123f612192565b602002602001015186611761565b905061125881610914565b61126257"
  says: "each signature is recovered and kept only if the signer is in the stored relayer set"
  for: [evidence-1, what, justification, action, notes]
- id: "quorum-check"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "5b5060055482101561134c57"
  says: "the batch reverts unless the counted relayers reach the quorum in slot 5"
  for: [evidence-1, what, justification, action, notes]
- id: "paused-guard"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "5b60035460ff161561059057"
  says: "executeTransfer first reverts when the paused flag in slot 3 is set"
  for: [what, notes]
- id: "safe-call"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "6010546001600160a01b031663dbba0f01"
  says: "each transfer is paid by calling transfer(token, amount, recipient) on the safe stored in slot 0x10"
  for: [what, whose, notes]
- id: "add-admin"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "5b33610f256000546001600160a01b031690565b6001600160a01b031614610f4b57"
  says: "addRelayer requires the caller to be the admin stored in slot 0"
  for: [evidence-2, what, notes]
- id: "rem-admin"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "5b336109d56000546001600160a01b031690565b6001600160a01b03161461053e57"
  says: "removeRelayer requires the caller to be the admin stored in slot 0"
  for: [evidence-2, what, notes]
- id: "setq-admin"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "5b33610d976000546001600160a01b031690565b6001600160a01b031614610dbd57"
  says: "setQuorum requires the caller to be the admin stored in slot 0"
  for: [evidence-2, notes]
- id: "setq-min"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "5b6003811015610e035760"
  says: "setQuorum refuses a quorum below 3"
  for: [evidence-2, notes]
- id: "no1271-shifted"
  bytecode: "0x587507a6560620bf18f36ea2e2a5bd2914d03459"
  has: "0b135d3f"
  absent: true
  says: "nor its shifted form"
  for: [what, notes]
- id: "paused"
  call: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [evidence-2, what, notes]
- id: "quorum"
  call: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  fn: "quorum()(uint256)"
  is: 3
  says: "a batch needs 3 relayer signatures"
  for: [what, notes]
- id: "relayers"
  call: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  fn: "getRelayers()(address[])"
  is: ["0x9dc2c2cf86036fc88410aeb85021ece23dfd568b", "0xe8f7b14669cd243b6907096c577aed13c2416c5c", "0x9dee4e0de416a1c1c7fe4f1727fcc554800deeb6", "0xadb54b05d14f4df490fe46ad668b4fd0df4f3d04"]
  says: "the stored relayer set has 4 members"
  for: [what, notes]
- id: "admin"
  call: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  fn: "admin()(address)"
  is: "0x5d70e4dba834f82aa02258a28843eb1c9d5b394f"
  says: "the admin that can add and remove relayers is 0x5d70...394f"
  for: [evidence-2, what, notes]
- id: "recent"
  tx: "0x8261ed1cef6ee651cffeadfc561d154aad13011a7e13916431315fd03ba279d2"
  to: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  ok: true
  says: "a signed batch succeeded in block 26,670,993"
  for: [notes]
- id: "proxy-admin"
  storage: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000095f77c94b2e4943e4860827794782a6e9a6a85d3"
  says: "the proxy's admin contract is 0x95f7…85d3"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x95f77c94b2e4943e4860827794782a6e9a6a85d3"
  fn: "owner()(address)"
  is: "0x7032aa32a1ddf26f717a14a869a68dbfaec4cfca"
  says: "the admin contract's owner is 0x7032…cfca"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x95f77c94b2e4943e4860827794782a6e9a6a85d3"
  data: "0x9623609d000000000000000000000000d730df52f2575da8560d02d84fe39fbf518f5497000000000000000000000000587507a6560620bf18f36ea2e2a5bd2914d0345900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7032aa32a1ddf26f717a14a869a68dbfaec4cfca"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x7032…cfca calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x95f77c94b2e4943e4860827794782a6e9a6a85d3"
  data: "0x9623609d000000000000000000000000d730df52f2575da8560d02d84fe39fbf518f5497000000000000000000000000587507a6560620bf18f36ea2e2a5bd2914d0345900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "safe"
  storage: "0xd730df52f2575da8560d02d84fe39fbf518f5497"
  slot: "0x10"
  is: "0x000000000000000000000000e617e604db5ef0018b11b25fdf6d62234e974b39"
  says: "the safe the bridge pays transfers from"
  for: [whose, notes]
- id: "safe-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe617e604db5ef0018b11b25fdf6d62234e974b39"]
  is: "79334765542"
  says: "the safe holds 79,334.77 USDT"
  for: [what, whose, notes]
- id: "safe-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe617e604db5ef0018b11b25fdf6d62234e974b39"]
  is: "13148001435"
  says: "the safe holds 13,148.00 USDC"
  for: [what, whose, notes]
- id: "safe-weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe617e604db5ef0018b11b25fdf6d62234e974b39"]
  is: "9519363050000000000"
  says: "the safe holds 9.5194 WETH"
  for: [what, whose, notes]
- id: "safe-wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe617e604db5ef0018b11b25fdf6d62234e974b39"]
  is: "53486031"
  says: "the safe holds 0.5349 WBTC"
  for: [what, whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: safe escrow $133,011 read; bridge unpaused, quorum 3."
  claims: "32700dc9207b8381eb577302f83c0196adb834ca1335e7713dd7568dd7c26f88"
related:
- contract-d730df52-rotate-signer-before-migrating
---

## What happens

This bridge pays a batch of transfers from a linked safe when three of its four relayers sign it with ECDSA. A quantum attacker who derives three of those keys can sign batches that pay everything in the safe to any address.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x587507a6560620bf18f36ea2e2a5bd2914d03459#code) recovers each signature with ecrecover, counts stored relayers, reverts below the quorum.
- The bridge's [admin](https://etherscan.io/address/0x5d70e4dba834f82aa02258a28843eb1c9d5b394f), a contract, adds and removes relayers and sets the quorum (3 or more); the bridge is unpaused.

## Reviewer notes

### Mechanism

Unverified code. executeTransfer (0x51db0518) needs a relayer as caller, quorum() signatures (3) and an unused batch nonce, recovers each signature over the eth-signed batch hash with ecrecover, counts distinct stored relayers and calls transfer on the safe for each entry. The admin adds and removes relayers and sets the quorum, never below three. The signed path is live: the bridge is not paused, the quorum is 3 and relayers are registered. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x587507a6560620bf18f36ea2e2a5bd2914d03459
- EIP-1967 admin slot at block 26,700,000: 0x95f77c94b2e4943e4860827794782a6e9a6a85d3
- Sourcify and Etherscan (a Similar Match only) for 0xd730df52f2575da8560d02d84fe39fbf518f5497: not verified; Etherscan shows only a Similar Match of 0x8efced1ac631610d19b7989bc2a502fb79335bb4, a lead
- Sourcify and Etherscan for 0x587507a6560620bf18f36ea2e2a5bd2914d03459: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the safe 0xe617 holds 79,334.77 USDT, 13,148.00 USDC, 9.5194 WETH and 0.5349 WBTC at the block: about $133,011 (value.basis escrow, whose users)
- Ruled out: two signatures being enough: the quorum can't be set below three.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; value set to the safe's escrow, $133,011.
