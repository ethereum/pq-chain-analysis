---
id: binancepeggytoken-9be89d2a-minter-key
format: 2
title: Binance's BBTC mints from one owner EOA a quantum attacker could forge
status: confirmed
severity: LOW
justification: One EOA owner mints without a cap; it and the proxy admin, also an EOA, can each move to a post-quantum account.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9be89d2a4cd102d8fecc6bf9da793be995c22541"
  name: "BinancePeggyToken"
  project: binance
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9be89d2a4cd102d8fecc6bf9da793be995c22541#code
  proxy_of: "0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a0b3611214d5001fa5efae91b7222a316c12b52"
value:
  usd: 135908353
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the token's ownership and its proxy admin role to accounts with post-quantum authorisation; both are plain keys today.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-owner
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  lines: [372, 375]
  has: require(msg.sender == owner);
  says: mint is limited to the owner
  for: [what, justification, evidence-1]
- id: mint
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  lines: [383, 397]
  has: hasMintPermission
  says: mint takes the hasMintPermission and canMint guards
  for: [what, evidence-1]
- id: not-finished
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  line: 364
  has: bool public mintingFinished = false;
  says: minting is not finished in the code
  for: [what, justification]
- id: owner
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: owner()(address)
  is: '0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b'
  says: the owner is 0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b
  for: [what, justification, evidence-2, action]
- id: owner-eoa
  code: '0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b'
  is: empty
  says: the owner has no code
  for: [what, justification, evidence-2]
- id: minting
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: mintingFinished()(bool)
  is: false
  says: minting is still open at the block
  for: [what, justification]
- id: supply
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: totalSupply()(uint256)
  is: '290000000000'
  says: 2,900 BBTC are outstanding
  for: [evidence-3, what]
- id: name
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: name()(string)
  is: 'Binance Wrapped BTC'
  says: the token's on-chain name is Binance Wrapped BTC
  for: [project]
- id: admin-eoa
  code: '0x6a0b3611214d5001fa5efae91b7222a316c12b52'
  is: empty
  says: the proxy admin has no code
  for: [admin, action]
- id: upgrade
  source: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  file: AdminUpgradeabilityProxy.sol
  line: 262
  has: 'function upgradeTo(address newImplementation) external ifAdmin {'
  says: the proxy admin can replace the implementation
  for: [admin, action]
- id: impl
  storage: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000009f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  says: the implementation slot holds BinancePeggyToken
  for: [proxy_of, what]
- id: admin-slot
  storage: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x0000000000000000000000006a0b3611214d5001fa5efae91b7222a316c12b52'
  says: the admin slot holds 0x6a0b3611
  for: [admin, notes]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006bcf0000000000000000000000000000000000000000000000000000044328ddbcd9000000000000000000000000000000000000000000000000000000006b18ca6c000000000000000000000000000000000000000000000000000000006b18cab30000000000000000000000000000000000000000000000070000000000006bcf'
  says: BTC/USD is $46,864.95 at the block
  for: [justification, notes]
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '0'
  says: the contract holds no ETH
  for: [notes]
- id: held-own
  call: '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '64435880'
  says: the contract's balance of its own token is 0.6443588 BBTC
  for: [notes]
- id: held-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '158640000'
  says: the contract holds 158.64 USDC
  for: [notes]
- id: held-cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '52141'
  says: the contract holds 0.00052141 cbBTC
  for: [notes]
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '10'
  says: the contract holds 0.00001 USDT
  for: [notes]
- id: held-wlfi
  call: '0xda5e1988097297dcdc1f90d4dfe7909e847cbef6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '458235325890000000000'
  says: the contract holds 458.23532589 WLFI
  for: [notes]
- id: held-pepe
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '637320000000000000000'
  says: the contract holds 637.32 PEPE
  for: [notes]
- id: held-hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '100000000'
  says: the contract holds 1.0 HEX
  for: [notes]
- id: held-1
  call: '0x33cf519030235f75a13f29afcff5d6ff4fd10350'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '31235698900000000000'
  says: the contract holds 31235698900000000000 raw units of this airdropped token
  for: [notes]
- id: held-2
  call: '0x13bdc60131d849f30d3d1e4efb804ebb0abe1f60'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '485384142592500000000000000'
  says: the contract holds 485384142592500000000000000 raw units of this airdropped token
  for: [notes]
- id: held-3
  call: '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '14209936'
  says: the contract holds 14209936 raw units of this airdropped token
  for: [notes]
- id: held-4
  call: '0xd4419c2d3daa986dc30444fa333a846be44fd1eb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '124001909010199191000'
  says: the contract holds 124001909010199191000 raw units of this airdropped token
  for: [notes]
- id: held-5
  call: '0xfb62ae373aca027177d1c18ee0862817f9080d08'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '15857182937905103788'
  says: the contract holds 15857182937905103788 raw units of this airdropped token
  for: [notes]
- id: held-6
  call: '0x19a90cabc4b46641a2724702093a9dc81db46f80'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '1400000'
  says: the contract holds 1400000 raw units of this airdropped token
  for: [notes]
- id: held-7
  call: '0x00e2b6d170740c15bf9fb01d0b6e77c0d4510e32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '1000000000000000000'
  says: the contract holds 1000000000000000000 raw units of this airdropped token
  for: [notes]
- id: held-8
  call: '0x73e0c0d45e048d25fc26fa3159b0aa04bfa4db98'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '2556'
  says: the contract holds 2556 raw units of this kBTC airdrop
  for: [notes]
- id: held-9
  call: '0xe84a9f07c4adba43c53f6aca9f516325ebcf99dc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9be89d2a4cd102d8fecc6bf9da793be995c22541'
  is: '300000'
  says: the contract holds 300000 raw units of this airdropped token
  for: [notes]
- id: reclaim-token
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  lines: [643, 645]
  has: 'function reclaimToken(ERC20Basic _token) external onlyOwner'
  says: reclaimToken lets the owner sweep any token the contract holds to itself
  for: [notes]
- id: transfer-ownership
  source: '0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9'
  file: BinancePeggyToken.sol
  lines: [338, 339]
  has: 'function transferOwnership(address _newOwner) public onlyOwner {'
  says: the owner can hand ownership, and with it the mint, to any account
  for: [justification]
- id: sell-supply
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x9be89d2a4cd102d8fecc6bf9da793be995c22541", "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599", 3000, "290000000000", 0]
  is: "64995720"
  says: "Uniswap v3's pool 0x83b486a0ca1c32f642e54b6f031ad346067f82b9 would pay 0.65 WBTC for as many BBTC as exist"
  for: [evidence-3, notes]
- id: admin-moves
  call: "0x9be89d2a4cd102d8fecc6bf9da793be995c22541"
  data: "0x8f283970000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0x6a0b3611214d5001fa5efae91b7222a316c12b52"
  is: "0x"
  says: "the proxy admin can hand its role to another account"
  for: [action, notes]
- id: owner-hands-over
  call: "0x9be89d2a4cd102d8fecc6bf9da793be995c22541"
  data: "0xf2fde38b000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  from: "0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b"
  is: "0x"
  says: "the owner can start handing the token over; the new owner then claims it"
  for: [action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: codeless owner EOA mints (mintingFinished false), codeless admin can upgrade; the scan-covered holdings and the onlyOwner reclaimToken sweep are read."
  claims: "0ee6bf2b0c7e0c24827370aab86fedc7178a2ae1800644bfd1707d6112bbfa61"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: codeless owner EOA mints (mintingFinished false) and can transferOwnership to any account; holdings and the reclaimToken sweep are read."
  claims: "59b735f0b934b71919fccbe9319c22c83e7375289a1ca7200124986314847484"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The owner and the proxy admin are two plain keys, and both hand-over calls pass. LOW stands (#1838)."
  claims: "e11066a7bee059fa59b2316e9c231a2d98ebfbedff71ed023297cb71a856a7e3"
related: []
---

## What happens

BBTC is Binance's wrapped BTC. Its mint accepts calls only from the owner, and the owner and the proxy admin are EOAs with no code. The owner has not finished minting. A quantum attacker who derives the owner key mints BBTC without limit and can upgrade the token.

## Evidence

- [mint](https://etherscan.io/address/0x9f344834752cb3a8c54c3ddcd41da4042b10d0b9#code) requires `msg.sender == owner` and `mintingFinished` is false.
- [The owner](https://etherscan.io/address/0x9be89d2a4cd102d8fecc6bf9da793be995c22541) is 0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b, an account with no code; the proxy admin is also an EOA.
- [BBTC](https://etherscan.io/token/0x9be89d2a4cd102d8fecc6bf9da793be995c22541) has 2,900 tokens outstanding, about $136M at the block's BTC price. For that many forged ones, Uniswap's [largest pool](https://etherscan.io/address/0x83b486a0ca1c32f642e54b6f031ad346067f82b9) would pay 0.65 WBTC.

## Reviewer notes

### Mechanism

BBTC is a ZeppelinOS AdminUpgradeabilityProxy at 0x9be89d2a whose implementation slot holds BinancePeggyToken 0x9f344834. mint(to,amount) (BinancePeggyToken lines 383-397) carries hasMintPermission, which requires msg.sender == owner (lines 372-375), and canMint, which reads mintingFinished (line 364). owner() at the block is 0xd183f2bbf8b28d9fec8367cb06fe72b88778c86b, an account with no code; mintingFinished() is false. The proxy admin slot holds 0x6a0b3611, also an account with no code, and AdminUpgradeabilityProxy.upgradeTo is ifAdmin (line 262). So one secp256k1 key mints without a cap and a second key can replace the implementation. transferOwnership (lines 338-339) lets the owner hand ownership, and with it the mint, to any account. A quantum attacker needs the owner's public key, which is known because the address has sent transactions. No mint appears in the 90-day window, but the path is open and the owner has not finished minting.

### Checks

- Header facts read at block 26,590,000: proxy 0x9be89d2a, implementation 0x9f344834, ZeppelinOS admin 0x6a0b3611, upgradeable yes, name BinancePeggyToken.
- Ruled out: a contract owner or admin. owner() answers 0xd183f2bb and the admin slot answers 0x6a0b3611; eth_getCode is empty at both at the block.
- Ruled out: a closed mint. mintingFinished() is false and there is no other guard on mint beyond the owner and the flag.
- The value is the token's whole supply at the block's BTC/USD price (2,900 BBTC, $46,864.95 per BTC). The contract itself holds 0.6443588 BBTC of its own token, 158.64 USDC, 0.00052141 cbBTC, 0.00001 USDT, 458.23532589 WLFI, 1.0 HEX and ten more airdropped tokens the study's transfer scan shows arrived, and no ETH.
- Ruled out: another exit for the contract's balances. reclaimToken (lines 643-645) lets the owner sweep any token it holds to itself.
- What a forger can sell: Lending markets, Uniswap v4 and other venues aren't counted.
- LOW assumes that key moves to an account with post-quantum authorisation before an attack (the lead, #1838). A forger who already has it can undo a new minter.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner and admin calls, and the supply.
- 2026-12-11: confirmed by parithosh:01a25b38-d1bd; corrected the holdings sentence (the contract holds 158.64 USDC and other priced dust, not nothing) and backed it with balanceOf reads of every token the transfer scan shows received, the ETH balance, and the exit (reclaimToken).
- 2026-12-11: re-rated MEDIUM to LOW per the lead's ruling on #1838: step 3, one known operator changing a setting — the owner's transferOwnership moves the mint (precedent tectonicvalidator-78fdede8).
- 2026-12-26: the second key and a pool quote added (#5330); rating and value unchanged.
