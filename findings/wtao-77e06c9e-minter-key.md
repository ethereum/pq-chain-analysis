---
id: wtao-77e06c9e-minter-key
format: 2
title: wTAO mints from one bridge EOA key a quantum attacker could forge
status: confirmed
severity: LOW
justification: "One key mints without a cap; the owner, another plain key, can revoke it, name a new minter and hand the token over."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44"
  name: "wTAO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9dd3d2a9c296378528ad3fce51aa428d301b1f48"
value:
  usd: 17226573
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Name a minter with post-quantum authorisation, revoke the old one, and move the owner and its admin role to such an account."
evidence_level: source
primitive: ecrecover
checks:
- id: bridge-role
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: contracts/wTAO.sol
  lines: [48, 49]
  has: 'require(hasRole(BRIDGE_ROLE, _msgSender()), "Caller is not the bridge");'
  says: bridgedTo mints only for BRIDGE_ROLE
  for: [what, justification, evidence-1]
- id: set-bridge
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: contracts/wTAO.sol
  lines: [42, 45]
  has: '_setupRole(BRIDGE_ROLE, _bridge);'
  says: setBridge is onlyOwner and grants BRIDGE_ROLE to any address
  for: [what, justification, action]
- id: mint
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: contracts/wTAO.sol
  lines: [53, 54]
  has: '_mint(_tos[i], _amounts[i]);'
  says: each bridgedTo entry mints wTAO to the named recipient
  for: [what, evidence-2]
- id: owner
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: owner()(address)
  is: '0x9dd3d2a9c296378528ad3fce51aa428d301b1f48'
  says: the token owner is 0x9dd3d2a9c296378528ad3fce51aa428d301b1f48
  for: [what, justification, action]
- id: owner-eoa
  code: '0x9dd3d2a9c296378528ad3fce51aa428d301b1f48'
  is: empty
  says: the owner has no code
  for: [what, justification]
- id: bridge
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f', '0x446314fa405387e43bd265494094b497e3854cc3']
  is: true
  says: the bridge role is held by 0x446314fa405387e43bd265494094b497e3854cc3
  for: [what, justification, evidence-2]
- id: bridge-eoa
  code: '0x446314fa405387e43bd265494094b497e3854cc3'
  is: empty
  says: the bridge role holder has no code
  for: [what, justification]
- id: admin-role
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x9dd3d2a9c296378528ad3fce51aa428d301b1f48']
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE
  for: [action, justification]
- id: revoke
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: 'function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {'
  says: the role admin can revoke the EOA bridge's role
  for: [action]
- id: supply
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: totalSupply()(uint256)
  is: '115842186501523'
  says: 115,842.186501523 wTAO are outstanding
  for: [evidence-3, what]
- id: tao-price
  call: '0x1c88503c9a52ae6aae1f9bb99b3b7e9b8ab35459'
  data: '0xfeaf968c'
  is: '0x000000000000000000000000000000000000000000000002000000000000190100000000000000000000000000000000000000000000000000000003765d4070000000000000000000000000000000000000000000000000000000006b18af3a000000000000000000000000000000000000000000000000000000006b18af470000000000000000000000000000000000000000000000020000000000001901'
  says: the TAO/USD feed answers 929,420,295 ($9.29420295 at 8 decimals) at the block
  for: [justification, notes]
- id: mint-tx
  tx: '0x0e1368bebd56db6d0a281f9446ed746cb7ddedd13b19e4783a2281709020dc9e'
  to: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  ok: true
  says: a bridgedTo transaction to wTAO succeeded at block 26,570,795
  for: [evidence-2, what]
- id: mint-log
  logs: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x00000000000000000000000085d572495843d4d8cc1639e0e45abeb00eb79522']
  from: 26570795
  to: 26570795
  min: 1
  says: wTAO minted to 0x85d572495843d4d8cc1639e0e45abeb00eb79522 in that block
  for: [evidence-2, what]
- id: no-impl
  storage: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgradeTo function
  for: [upgradeable, action]
- id: paxg-price
  call: '0x9944d86ceb9160af5c5feb251fd671923323f8c3'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000010000000000000f28000000000000000000000000000000000000000000000000000000572284ce23000000000000000000000000000000000000000000000000000000006b18c609000000000000000000000000000000000000000000000000000000006b18c61b0000000000000000000000000000000000000000000000010000000000000f28'
  says: PAXG/USD is $3,742.41283619 at the block
  for: [notes]
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44']
  is: '0'
  says: the token holds no ETH
  for: [notes]
- id: paxg-balance
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args: ['0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44']
  is: '146834566213912907'
  says: the token holds 0.146834566213912907 PAXG
  for: [notes]
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44']
  is: '94319481'
  says: the token holds 94.319481 USDC
  for: [notes]
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44']
  is: '279425220'
  says: the token holds 279.425220 USDT
  for: [notes]
- id: self-balance
  call: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  fn: balanceOf(address)(uint256)
  args: ['0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44']
  is: '40140291949'
  says: the token holds 40.140291949 of its own wTAO, sent to it
  for: [notes]
- id: reclaim
  source: '0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44'
  file: contracts/wTAO.sol
  lines: [78, 82]
  has: 'public onlyOwner'
  says: the owner's reclaimToken sweeps any token's full balance and the contract's ETH to the owner
  for: [notes]
- id: owner-names-bridge
  call: "0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44"
  data: "0x8dd148020000000000000000000000006161616161616161616161616161616161616161"
  from: "0x9dd3d2a9c296378528ad3fce51aa428d301b1f48"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the owner can give the mint right to another account"
  for: [justification, action, notes]
- id: owner-revokes
  call: "0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44"
  data: "0xd547741f52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f000000000000000000000000446314fa405387e43bd265494094b497e3854cc3"
  from: "0x9dd3d2a9c296378528ad3fce51aa428d301b1f48"
  is: "0x"
  says: "and take it from the old one, which naming a new one does not do"
  for: [justification, action, notes]
- id: stranger-names-bridge
  call: "0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44"
  data: "0x8dd148020000000000000000000000006161616161616161616161616161616161616161"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: owner-hands-over
  call: "0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44"
  data: "0xf2fde38b0000000000000000000000006161616161616161616161616161616161616161"
  from: "0x9dd3d2a9c296378528ad3fce51aa428d301b1f48"
  is: "0x"
  says: "the owner can hand the token over"
  for: [action, notes]
- id: sell-supply
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", 10000, "115842186501523", 0]
  is: 404009168703451781529
  says: "Uniswap v3's 1% pool would pay 404.0 WETH for as many wTAO as exist"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran clean on the node at the block: an EOA bridge holds BRIDGE_ROLE and minted in the window, an EOA owner can replace it, and the value documents its market price against the mis-scaled feed"
  claims: "af0f91dd0feded9e482f3449db93bf3d7188094af6a056566da98710a725cc00"
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26,590,000 and the LOW rating matches the rubric as re-rated: setBridge is onlyOwner and the owner EOA holds DEFAULT_ADMIN_ROLE, so one known operator can grant BRIDGE_ROLE to a PQ-controlled account or contract and revoke the EOA bridge (step 3; the lead's ruling on #1838, precedent tectonicvalidator-78fdede8)."
  claims: "f0473b577dd8a4371a921e569dd070c627209ff9a4e9713dc1ef8ebddd140f9a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one key without code mints; the owner's calls name a new minter, revoke the old one and hand the token over, and a stranger's are refused; the pool quote re-ran: LOW"
  claims: "0922add706898eaf6dfc037be21a1e7783a387d3842b7b04cb20ea69786ca22f"
related: []
---

## What happens

wTAO is a wrapped TAO token. Its mint, bridgedTo, accepts calls only from BRIDGE_ROLE, which an address with no code holds and used in the window; the owner, another key with no code, can grant that role to any address. A quantum attacker who derives either key mints wTAO without limit.

## Evidence

- [bridgedTo](https://etherscan.io/address/0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44#code) requires BRIDGE_ROLE, and setBridge is onlyOwner.
- [This transaction](https://etherscan.io/tx/0x0e1368bebd56db6d0a281f9446ed746cb7ddedd13b19e4783a2281709020dc9e) called the token directly and minted 12.933806 wTAO.
- [wTAO](https://etherscan.io/token/0x77e06c9eccf2e797fd462a92b6d7642ef85b0a44) has 115,842.186501523 tokens outstanding, about $17.2M at the block's TAO price. For that many forged ones, Uniswap's 1% WETH pool would pay 404.0 WETH.

## Reviewer notes

### Mechanism

wTAO is a plain ERC20 with AccessControl and Ownable. bridgedTo(string[],address[],uint256[]) (lines 48-60) requires hasRole(BRIDGE_ROLE, msg.sender) and calls _mint for each entry. At the block, BRIDGE_ROLE is held by 0x446314fa405387e43bd265494094b497e3854cc3, an account with no code, and owner() is 0x9dd3d2a9c296378528ad3fce51aa428d301b1f48, also without code. setBridge (lines 42-45) is onlyOwner and grants BRIDGE_ROLE to any address; the owner also holds DEFAULT_ADMIN_ROLE, so it can revoke the old bridge with revokeRole. The mint transaction 0x0e1368be called the token directly (tx.to is wTAO) and emitted a Transfer from the zero address to 0x85d57249; the guard means its caller was the bridge role holder. The token is not a proxy and has no upgrade function, so the fix is a new bridge and a new owner. setBridge leaves the old bridge its role: run on a fork at block 26,700,000, the old key still minted until the owner revoked it. A quantum attacker needs the bridge's public key, which is known because the address has sent transactions.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, owner 0x9dd3d2a9, name wTAO.
- Ruled out: a contract bridge. hasRole(BRIDGE_ROLE, 0x446314fa) is true and eth_getCode there is empty at the block.
- Ruled out: a contract owner. owner() answers 0x9dd3d2a9 and eth_getCode there is empty.
- The value is the token's whole supply at the block's TAO market price (115,842.186501523 wTAO; about $148.71 per TAO on 2026-12-09 on bittensor.ai, CoinLore and CoinMarketCap), not funds held. The official Chainlink TAO/USD feed 0x1c88503c answers $9.29420295 at the block, exactly 1/16 of the market price, and answers the market scale ($142.12) in the rounds checked on 2026-12-11, so the feed was mis-scaled at the block and the value uses the market price. The token holds 0 ETH and three priced tokens (0.146834566 PAXG, 94.319481 USDC, 279.425220 USDT, about $923 at the block's feed prices), 40.140291949 of its own wTAO, and no other priced token; of the rest it ever received (the ERC-20 transfer list with to_address = the token, checked 2026-12-11), nothing resembles a TAO backing. The owner sweeps any of it with reclaimToken.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the role and owner calls, and the mint transaction.
- 2026-12-11: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): corrected the price check (the Chainlink TAO/USD feed answers 1/16 of the market price at the block; the value keeps the market price from three market sources), and backed the holdings claim with the priced-token balances and the owner's reclaimToken sweep.
- 2026-12-11: MEDIUM, re-rated LOW by step 3 (#1838): one known operator can move the mint (precedent tectonicvalidator-78fdede8).
- 2026-12-26: the old key keeps its role until it is revoked, and the pool quote, added (#5330). LOW kept.
