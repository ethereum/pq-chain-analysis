---
id: o2settler-00000000-solver-key
format: 2
title: "One forged solver key signs away this settler's USDC"
status: confirmed
severity: LOW
justification: "One forged solver key signs the USDC away; the admin Safe can take the solver off with one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x00000000046534fc66d46673efd54583bf8f38cd"
  name: "O2Settler"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000000046534fc66d46673efd54583bf8f38cd#code
  proxy_of: "0x000000005b9e4116edc618fea7235160fec4d2ad"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6577
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Remove the solver whose key is ECDSA, through removeSolver, and upgrade the settler to check post-quantum signatures."
evidence_level: executed
checks:
- id: recover
  source: "0x000000005b9e4116edc618fea7235160fec4d2ad"
  file: O2Settler.sol
  line: 135
  has: "address signer = ECDSA.tryRecoverCalldata(hash, signature);"
  says: "the signer is recovered with ECDSA"
  for: [what, evidence-1, justification]
- id: role
  source: "0x000000005b9e4116edc618fea7235160fec4d2ad"
  file: O2Settler.sol
  line: 141
  has: "hasRole(SOLVER_ROLE, signer)"
  says: "any solver is accepted"
  for: [what, evidence-1]
- id: pull-pay
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 247
  - 257
  has: SafeTransferLib.safeTransfer(
  says: a fill pulls tokenIn from the caller and pays tokenOut from the contract's own balance in the same call
  for:
  - whose
  - what
- id: withdraw
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 171
  - 181
  has: function withdrawErc20(
  says: the admin can withdraw any token the contract holds
  for:
  - whose
- id: impl
  storage: '0x00000000046534fc66d46673efd54583bf8f38cd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000000000005b9e4116edc618fea7235160fec4d2ad'
  says: the proxy runs the O2Settler implementation
  for:
  - proxy_of
- id: solver-role
  call: '0x00000000046534fc66d46673efd54583bf8f38cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ca87275d169c8ebebebf4aab9c6c710c7681b39422556e90b16a44c68ee4e46'
  - '0x705b622f58d542c0a67c89559a318eb54debe342'
  is: 'true'
  says: the initial solver still holds the solver role
  for:
  - what
- id: solver-eoa
  code: '0x705b622f58d542c0a67c89559a318eb54debe342'
  is: empty
  says: the solver has no code
  for:
  - what
- id: admin-safe
  call: '0x00000000046534fc66d46673efd54583bf8f38cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0'
  is: 'true'
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-3
- id: remove
  call: "0x00000000046534fc66d46673efd54583bf8f38cd"
  data: "0x8fd57b92000000000000000000000000705b622f58d542c0a67c89559a318eb54debe342"
  from: "0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0"
  is: "0x"
  says: "the admin Safe can take the solver off"
  for: [evidence-3, justification, action]
- id: remove-other
  call: "0x00000000046534fc66d46673efd54583bf8f38cd"
  data: "0x8fd57b92000000000000000000000000705b622f58d542c0a67c89559a318eb54debe342"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts: true
  says: "anyone else is refused"
  for: [evidence-3]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x00000000046534fc66d46673efd54583bf8f38cd"]
  is: 2240753119
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf09299500000000000000000000000000000000046534fc66d46673efd54583bf8f38cd00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000000858f2ddf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041aee678c5dd1b7b39bd35a50371690ad0834b2fa089b7b84fedd0846f966a1ef2268db4e716132094d99b97d7de090736add1b9551f8b73a6a7e190e50e400f101c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x00000000046534fc66d46673efd54583bf8f38cd":
      stateDiff:
        "0xa97c2cfdab8f5b948e1775e4aca710f96f94db85d5cbd7ebd8046bb5741356df": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000000000000000858f2ddf"
  says: "with a test key as solver, one signature moves the settler's whole USDC to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf09299500000000000000000000000000000000046534fc66d46673efd54583bf8f38cd00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000000858f2ddf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000411c7edc1bd8b9e2f9f92fcf84f10682e865f5119124beae57e07252a4bff791604baa7445805e84e80ba93b6ea8e965d47565eea7c2d4959d031d3acfe693a3841b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x00000000046534fc66d46673efd54583bf8f38cd":
      stateDiff:
        "0xa97c2cfdab8f5b948e1775e4aca710f96f94db85d5cbd7ebd8046bb5741356df": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf09299500000000000000000000000000000000046534fc66d46673efd54583bf8f38cd00000000000000000000000000000000000000000000000000000000000a77ac00000000000000000000000000000000000000000000000000000000858f2ddf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041aee678c5dd1b7b39bd35a50371690ad0834b2fa089b7b84fedd0846f966a1ef2268db4e716132094d99b97d7de090736add1b9551f8b73a6a7e190e50e400f101c0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key registered, the same transfer is refused"
  for: [notes]
- id: out
  call: "0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0"
  data: "0x00000000"
  override:
    "0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0":
      code: "0x62000024620000a75f395f5f620000245f5f7300000000046534fc66d46673efd54583bf8f38cd5af162000035573d5f5f3e3d5ffd5b62000064620000cb5f395f5f620000645f5f7300000000046534fc66d46673efd54583bf8f38cd5af16200006b573d5f5f3e3d5ffd5b620000246200012f5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a2573d5f5f3e3d5ffd5b60205ff38fd57b92000000000000000000000000705b622f58d542c0a67c89559a318eb54debe3421593dee1000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000abababababababababababababababababababab00000000000000000000000000000000000000000000000000000000858f2ddf70a08231000000000000000000000000abababababababababababababababababababab"
  is: "0x00000000000000000000000000000000000000000000000000000000858f2ddf"
  says: "the admin Safe takes the solver off, then withdraws all the USDC by a direct call"
  for: [evidence-3, justification, whose, notes]
- id: safe-threshold
  call: "0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0"
  fn: getThreshold()(uint256)
  is: 3
  says: "the Safe needs this many of its owners"
  for: [notes, action]
- id: safe-owners
  call: "0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0"
  fn: getOwners()(address[])
  is: ["0xbe83ce55ee335b0942237b58abcb69ca80f9bd98", "0xf60fe19ed7a9293ab1581884722f35373db8e8bd", "0x796c3f536c6bf5cb7661c9a0570da0e1ecd303dd", "0xfdfc45d3ff28670c140be2e1c42eb00a7eac0667", "0x958470a2ade72b7a01a2e160f3286767b9623ad7"]
  says: "the Safe's owners"
  for: [notes, action]
- id: stock-admin
  logs: "0x00000000046534fc66d46673efd54583bf8f38cd"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000e7dcfe1b21d4b9899a80dc67847e03830a88585e"]
  from: 25480941
  to: 25480941
  count: 1
  says: "0xe7dcfe1b, who sent the stock, was then made an administrator of this settler"
  for: [whose, notes]
- id: stock-order
  tx: "0xf40254a3654c48c956fc9de03c60a59b4668aa5afecdaf56cbf2c9279e380a48"
  to: "0x00000000f06f144f74cfcf1f821b9c02961608c8"
  ok: true
  says: "0xe7dcfe1b ordered the USDC payment, from an earlier settler of the operator"
  for: [whose, notes]
- id: stock-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000000000000f06f144f74cfcf1f821b9c02961608c8", "0x00000000000000000000000000000000046534fc66d46673efd54583bf8f38cd"]
  from: 25479744
  to: 25479744
  count: 1
  says: "the operator's earlier settler paid in the first 2,239.68 USDC"
  for: [whose, notes]
- id: stock-weth
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000000000000f06f144f74cfcf1f821b9c02961608c8", "0x00000000000000000000000000000000046534fc66d46673efd54583bf8f38cd"]
  from: 25479738
  to: 25479738
  count: 1
  says: "the operator's earlier settler paid in the first WETH"
  for: [whose, notes]
- id: stock-wbtc
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000000000000f06f144f74cfcf1f821b9c02961608c8", "0x00000000000000000000000000000000046534fc66d46673efd54583bf8f38cd"]
  from: 25479755
  to: 25479755
  count: 1
  says: "the operator's earlier settler paid in the first WBTC"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds: the 3-of-5 admin Safe (owners and threshold read) removes the one solver and still withdraws all USDC (`out`); I read one SOLVER_ROLE grant, none revoked. whose=operator."
  claims: "f22cb7b4bd2b836eb17f640e281baec2be57302129808919a1e91987613d5ce6"
related: [o2settler-00000000-rotate-signer-before-migrating, o2settler-00000000f06f-rotate-signer-before-migrating]
---

## What happens

This settler fills trades from its own inventory and tells other contracts whether a message is signed for it. It says yes when ECDSA recovers a solver. A quantum attacker who recovers a solver's key signs the settler's USDC over to itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x000000005b9e4116edc618fea7235160fec4d2ad#code) recovers the signer with ECDSA and accepts any holder of the solver role.
- In a simulation, one signature of a test solver moves all 2,241 USDC of [the settler](https://etherscan.io/address/0x00000000046534fc66d46673efd54583bf8f38cd) to the attacker through USDC's transfer by signature; another key is refused.
- [removeSolver](https://etherscan.io/address/0x000000005b9e4116edc618fea7235160fec4d2ad#code) lets the [admin Safe](https://etherscan.io/address/0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0) take a solver off; the Safe then still withdraws all the USDC by a direct call.

## Reviewer notes

### Mechanism

USDC's own transfer by signature asks a contract holder's isValidSignature, and pays when it says yes. Any account can submit it. isValidSignature (O2Settler.sol 131) puts no condition on what is signed.

The settler's WETH doesn't follow this route, because WETH has no transfer by signature. The settler has one solver. Removing it stops the signatures at once, one known operator changing a setting. The admin Safe (3 of 5) then still withdraws the tokens directly (check out): LOW.

### Checks

- eth_getCode at block 26,732,540: 130 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x000000005b9e4116edc618fea7235160fec4d2ad
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: no answer
- the verified source of 0x000000005b9e4116edc618fea7235160fec4d2ad can upgrade: _authorizeUpgrade in O2Settler does not always revert
- Sourcify for 0x00000000046534fc66d46673efd54583bf8f38cd: verified, name ERC1967Proxy
- Sourcify for 0x000000005b9e4116edc618fea7235160fec4d2ad: verified, name O2Settler
- value at block 26,732,540: 0.00 ETH + 3 priced tokens = $6,577
- Whose money: 0xe7dcfe1b sent in the first WETH, USDC and WBTC from an earlier settler, and was then made an administrator here; the admin Safe later took that role over. The only other transfers in are small fills by 0x094353a5.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the withdrawal after the solver is removed; LOW holds.
- 2026-12-30: `whose: operator` shown from where the stock came from (census on #6555 and #6544).
