---
id: fiattokenv2-2-72dfb2e4-minter-key
format: 2
title: Circle's cirBTC mints from one EOA minter a quantum attacker could forge
status: confirmed
severity: LOW
justification: One EOA mints up to its allowance; three more EOAs, all replaceable by a direct call, control minters and code.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e"
  name: "FiatTokenV2_2"
  project: circle
  label:
  code: verified
  code_url: https://etherscan.io/address/0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e#code
  proxy_of: "0x43506849d7c04f9138d1a2050bbf3a0c054402dd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc9cee9efa5180597bb850a642aa75e5ec3b5a9bd"
value:
  usd: 32906389
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the EOA minter, then move the masterMinter's owner, the token owner and the proxy admin to post-quantum accounts.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-role
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v1/FiatTokenV1.sol
  lines: [121, 127]
  has: onlyMinters
  says: mint is limited to configured minters
  for: [what, justification, evidence-1]
- id: allowance
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v1/FiatTokenV1.sol
  lines: [132, 135]
  has: 'minterAllowed[msg.sender]'
  says: a minter can mint up to its allowance
  for: [what, justification]
- id: configure
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v1/FiatTokenV1.sol
  lines: [326, 330]
  has: onlyMasterMinter
  says: the masterMinter configures minters and their allowances
  for: [what, justification, action]
- id: remove
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v1/FiatTokenV1.sol
  lines: [343, 346]
  has: onlyMasterMinter
  says: the masterMinter removes a minter
  for: [justification, action]
- id: update-master
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v1/FiatTokenV1.sol
  line: 380
  has: 'function updateMasterMinter(address _newMasterMinter) external onlyOwner {'
  says: the owner can replace the masterMinter
  for: [action, justification]
- id: minter
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: isMinter(address)(bool)
  args: ['0x7c4ffcf6acb55aa3e3dbb6d0867a6e95c881e26b']
  is: true
  says: 0x7c4ffcf6acb55aa3e3dbb6d0867a6e95c881e26b is a minter
  for: [what, justification, evidence-2]
- id: minter-eoa
  code: '0x7c4ffcf6acb55aa3e3dbb6d0867a6e95c881e26b'
  is: empty
  says: the minter has no code
  for: [what, justification]
- id: minter-allowance
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: minterAllowance(address)(uint256)
  args: ['0x7c4ffcf6acb55aa3e3dbb6d0867a6e95c881e26b']
  is: '118665109339'
  says: the minter's allowance is 1,186.65109339 cirBTC
  for: [what, justification, notes]
- id: owner
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: owner()(address)
  is: '0xd50154994eac780c571ff5f7cec0ef2e60085182'
  says: the token owner is 0xd50154994eac780c571ff5f7cec0ef2e60085182
  for: [what, action]
- id: owner-eoa
  code: '0xd50154994eac780c571ff5f7cec0ef2e60085182'
  is: empty
  says: the owner has no code
  for: [what, justification]
- id: master
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: masterMinter()(address)
  is: '0xc0cc159c07a99eecc35c36f25fe7c1aeeb3587a2'
  says: the masterMinter is 0xc0cc159c07a99eecc35c36f25fe7c1aeeb3587a2
  for: [what, justification, action]
- id: master-code
  code: '0xc0cc159c07a99eecc35c36f25fe7c1aeeb3587a2'
  is: contract
  says: the masterMinter is a contract
  for: [what, justification]
- id: master-owner
  call: '0xc0cc159c07a99eecc35c36f25fe7c1aeeb3587a2'
  fn: owner()(address)
  is: '0x51834d9b4b25c470aea8d54f800a18db2da42256'
  says: the masterMinter's owner is 0x51834d9b4b25c470aea8d54f800a18db2da42256
  for: [what, action]
- id: master-owner-eoa
  code: '0x51834d9b4b25c470aea8d54f800a18db2da42256'
  is: empty
  says: the masterMinter's owner has no code
  for: [what, justification]
- id: admin-eoa
  code: '0xc9cee9efa5180597bb850a642aa75e5ec3b5a9bd'
  is: empty
  says: the proxy admin has no code
  for: [admin, action]
- id: upgrade
  source: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  file: contracts/upgradeability/AdminUpgradeabilityProxy.sol
  line: 107
  has: 'function upgradeTo(address newImplementation) external ifAdmin {'
  says: the proxy admin can replace the implementation
  for: [admin, action]
- id: name
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: name()(string)
  is: 'Circle Wrapped Bitcoin'
  says: the token's on-chain name is Circle Wrapped Bitcoin
  for: [project]
- id: impl
  storage: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x00000000000000000000000043506849d7c04f9138d1a2050bbf3a0c054402dd'
  says: the implementation slot holds FiatTokenV2_2
  for: [proxy_of, what]
- id: admin-slot
  storage: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000c9cee9efa5180597bb850a642aa75e5ec3b5a9bd'
  says: the admin slot holds 0xc9cee9ef
  for: [admin, notes]
- id: supply
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: totalSupply()(uint256)
  is: '70215352404'
  says: 702.15352404 cirBTC are outstanding
  for: [evidence-3, what]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006bcf0000000000000000000000000000000000000000000000000000044328ddbcd9000000000000000000000000000000000000000000000000000000006b18ca6c000000000000000000000000000000000000000000000000000000006b18cab30000000000000000000000000000000000000000000000070000000000006bcf'
  says: BTC/USD is $46,864.95 at the block
  for: [justification, notes]
- id: mint-tx
  tx: '0x1eecc96ca2e6a1b92281cc1b352f27d5ba438db632b35b4985677e1b6627fc0f'
  to: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  ok: true
  says: a mint transaction to cirBTC succeeded at block 26,570,059
  for: [evidence-2, what]
- id: mint-log
  logs: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x00000000000000000000000055fe002aeff02f77364de339a1292923a15844b8']
  from: 26570059
  to: 26570059
  min: 1
  says: cirBTC minted to 0x55fe002aeff02f77364de339a1292923a15844b8 in that block
  for: [evidence-2, what]
- id: paused
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for: [what, justification]
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  is: '0'
  says: the contract holds no ETH
  for: [notes]
- id: rescuer
  call: '0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e'
  fn: rescuer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the rescuer is the zero address at the block
  for: [notes]
- id: rescue-erc20
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v1.1/Rescuable.sol
  lines: [54, 59]
  has: 'function rescueERC20( IERC20 tokenContract, address to, uint256 amount ) external onlyRescuer'
  says: rescueERC20 moves any token the rescuer names out of the contract
  for: [notes]
- id: update-rescuer
  source: '0x43506849d7c04f9138d1a2050bbf3a0c054402dd'
  file: /Users/aloysius.chan/Repositories/circlefin/stablecoin-evm-private-eurc-mainnet-eth/contracts/v1.1/Rescuable.sol
  lines: [66, 73]
  has: 'function updateRescuer(address newRescuer) external onlyOwner'
  says: only the owner can set the rescuer
  for: [notes]
- id: sell-supply
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e", "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599", 100, "70215352404", 0]
  is: "9766059163"
  says: "Uniswap v3's pool 0xcceef8a17d01e0097bd1ab51687754c86456363b would pay 97.66 WBTC for as many cirBTC as exist"
  for: [evidence-3, notes]
- id: master-hands-over
  call: "0xc0cc159c07a99eecc35c36f25fe7c1aeeb3587a2"
  data: "0xf2fde38b000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0x51834d9b4b25c470aea8d54f800a18db2da42256"
  is: "0x"
  says: "the masterMinter's owner can hand it over"
  for: [justification, action, notes]
- id: owner-hands-over
  call: "0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e"
  data: "0xf2fde38b000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0xd50154994eac780c571ff5f7cec0ef2e60085182"
  is: "0x"
  says: "so can the token owner"
  for: [justification, action, notes]
- id: admin-hands-over
  call: "0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e"
  data: "0x8f283970000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0xc9cee9efa5180597bb850a642aa75e5ec3b5a9bd"
  is: "0x"
  says: "and the proxy admin"
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: EOA minter live with a 1,186.65 cirBTC allowance, minted in the window, not paused; owner, masterMinter owner and ZeppelinOS admin are codeless keys."
  claims: "bd8cbcbd0f6758069b2d2b16949c687c692ffda3f15795532dcb84102ed174b0"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: EOA minter live with a 1,186.65 cirBTC allowance, minted in the window, not paused; the masterMinter's owner alone grants and revokes the mint role."
  claims: "1c48e51d9ee543276e3f4ee573b965bddb4cc9f5a46e14b532246cc70f4a304d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The masterMinter's owner, the token owner and the proxy admin can each hand over by a direct call. LOW stands (#1838)."
  claims: "31ec797da04bc7167ffade0bcd3c36c032d82c3dc27ae6e97b7c6d3aa78ffaf6"
related: []
---

## What happens

Circle's cirBTC mints through configured minters up to an allowance. One minter with no code minted in the window; the owner, the masterMinter's owner and the proxy admin are also keys. A quantum attacker who derives the minter key mints up to its allowance; the other keys can raise it.

## Evidence

- [mint](https://etherscan.io/address/0x43506849d7c04f9138d1a2050bbf3a0c054402dd#code) is `onlyMinters`, and 0x7c4ffcf6acb55aa3e3dbb6d0867a6e95c881e26b is a minter with no code.
- [This transaction](https://etherscan.io/tx/0x1eecc96ca2e6a1b92281cc1b352f27d5ba438db632b35b4985677e1b6627fc0f) called the token directly and minted 20.61 cirBTC.
- [cirBTC](https://etherscan.io/token/0x72dfb2e44f59c5ad2bafe84314e5b99a7cd5075e) has 702.15 tokens outstanding, about $32.9M at the block's BTC price. For that many forged ones, Uniswap's [WBTC pool](https://etherscan.io/address/0xcceef8a17d01e0097bd1ab51687754c86456363b) would pay 97.66 WBTC.

## Reviewer notes

### Mechanism

cirBTC is a FiatTokenProxy at 0x72dfb2e4 whose ZeppelinOS implementation slot holds FiatTokenV2_2 0x43506849. mint(to,amount) (FiatTokenV1 lines 121-127) requires onlyMinters and caps the amount at minterAllowed[msg.sender] (lines 132-135). At the block, 0x7c4ffcf6acb55aa3e3dbb6d0867a6e95c881e26b is a minter, has no code, and its allowance is 1,186.65109339 cirBTC. The mint transaction 0x1eecc96c called the token directly (tx.to is the proxy) and emitted a Transfer from the zero address to 0x55fe002a. configureMinter and removeMinter (lines 326-352) are onlyMasterMinter; masterMinter() is the contract 0xc0cc159c, whose owner is the EOA 0x51834d9b. The token owner 0xd5015499, an EOA, can replace the masterMinter (line 380), and the ZeppelinOS admin 0xc9cee9ef, also an EOA, can upgrade the proxy (AdminUpgradeabilityProxy line 107). So four keys control minting and the code. The masterMinter's owner alone can grant and revoke the mint role, so one key can move the mint; a fix needs a new minter contract plus key migrations.

### Checks

- Header facts read at block 26,590,000: proxy 0x72dfb2e4, implementation 0x43506849, ZeppelinOS admin 0xc9cee9ef, upgradeable yes, name FiatTokenV2_2.
- Ruled out: a contract minter. isMinter(0x7c4ffcf6) is true and eth_getCode there is empty at the block.
- Ruled out: a capped, closed mint. The minter's allowance is 1,186.65109339 cirBTC, larger than the 702.15352404 supply, and the token is not paused at the block.
- The value is the token's whole supply at the block's BTC/USD price (702.15352404 cirBTC, $46,864.95 per BTC); the study's transfer scan shows no token ever sent to the contract, and it holds no ETH.
- Ruled out: an armed rescue. rescuer() is the zero address at the block, so rescueERC20 (lines 54-59) cannot run; updateRescuer (lines 66-73) is onlyOwner, so the owner could arm it.
- What a forger can sell: Lending markets, Uniswap v4 and other venues aren't counted.
- LOW assumes that key moves to an account with post-quantum authorisation before an attack (the lead, #1838). A forger who already has it can undo a new minter.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the minter, owner and masterMinter calls, and the mint transaction.
- 2026-12-11: confirmed by parithosh:01a25b38-d1bd; backed the not-paused and holds-nothing sentences with call checks (paused, rescuer, the ETH balance) and read the rescue path (unarmed at the block).
- 2026-12-11: re-rated MEDIUM to LOW per the lead's ruling on #1838: step 3, one known operator changing a setting — the masterMinter's owner grants and revokes the mint role (precedent tectonicvalidator-78fdede8).
- 2026-12-26: the three other keys' moves and a pool quote added (#5330); rating and value unchanged.
