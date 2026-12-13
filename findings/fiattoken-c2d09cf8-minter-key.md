---
id: fiattoken-c2d09cf8-minter-key
format: 2
title: Gate's GTBTC mints from one owner EOA a quantum attacker could forge
status: confirmed
severity: LOW
justification: One EOA owner can mint without an allowance up to the 2,000 BTC cap; the owner can grant and revoke the mint role.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3"
  name: "FiatToken"
  project: gate
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3#code
  proxy_of: "0x093551042c7a789ce7a820be586bcaf589b7325a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x540c589c4e532bf25d8b909cf2b7fa93ef9644a7"
value:
  usd: 42172176
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Remove the owner's mint path, add a contract that verifies post-quantum signatures, and move ownership to a PQ account.
evidence_level: source
primitive: ecrecover
checks:
- id: only-minters
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/base/BaseFiatToken.sol
  lines: [118, 119]
  has: 'require(minters[msg.sender] || msg.sender == owner(), "FiatToken: caller is not a minter or owner");'
  says: mint accepts the owner or a configured minter
  for: [what, justification, evidence-1]
- id: owner-no-cap
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/base/BaseFiatToken.sol
  lines: [142, 150]
  has: if (msg.sender != owner()) {
  says: the owner mints without a minter allowance
  for: [what, justification]
- id: is-minter
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/base/BaseFiatToken.sol
  lines: [179, 180]
  has: return minters[account] || account == owner();
  says: isMinter counts the owner as a minter
  for: [what, evidence-2]
- id: upgrade
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/FiatToken.sol
  line: 266
  has: 'function _authorizeUpgrade(address) internal override onlyOwner {'
  says: the owner authorises implementation upgrades
  for: [action, admin]
- id: owner
  call: '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  fn: owner()(address)
  is: '0x540c589c4e532bf25d8b909cf2b7fa93ef9644a7'
  says: the owner is 0x540c589c4e532bf25d8b909cf2b7fa93ef9644a7
  for: [what, justification, evidence-2, action]
- id: owner-eoa
  code: '0x540c589c4e532bf25d8b909cf2b7fa93ef9644a7'
  is: empty
  says: the owner has no code
  for: [what, justification, evidence-2]
- id: owner-minter
  call: '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  fn: isMinter(address)(bool)
  args: ['0x540c589c4e532bf25d8b909cf2b7fa93ef9644a7']
  is: true
  says: the owner is a minter
  for: [what, justification]
- id: cap
  call: '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  fn: maxSupply()(uint256)
  is: '200000000000'
  says: the supply cap is 2,000 BTC
  for: [justification, notes]
- id: supply
  call: '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  fn: totalSupply()(uint256)
  is: '89986603373'
  says: 899.86603373 gtBTC are outstanding
  for: [evidence-3, what]
- id: paused
  call: '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for: [what, justification]
- id: configure-minter
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/base/BaseFiatToken.sol
  lines: [336, 348]
  has: 'function configureMinter(address minter, uint256 minterAllowedAmount)'
  says: the owner can grant the mint role, with an allowance, to any account
  for: [justification]
- id: remove-minter
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/base/BaseFiatToken.sol
  lines: [354, 362]
  has: 'function removeMinter(address minter)'
  says: the owner can revoke a granted mint role
  for: [justification]
- id: name
  call: '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  fn: name()(string)
  is: 'Gate Wrapped BTC'
  says: the token's on-chain name is Gate Wrapped BTC
  for: [project]
- id: impl
  storage: '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000093551042c7a789ce7a820be586bcaf589b7325a'
  says: the implementation slot holds FiatToken 0x09355104
  for: [proxy_of, what]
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
  - '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  is: '0'
  says: the contract holds no ETH
  for: [notes]
- id: held-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  is: '1000000000000'
  says: the contract holds 0.000001 DAI
  for: [notes]
- id: held-hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3'
  is: '100000000'
  says: the contract holds 1.0 HEX
  for: [notes]
- id: rescue-erc20
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/FiatToken.sol
  lines: [241, 246]
  has: 'function rescueERC20( IERC20 tokenContract, address to, uint256 amount ) external onlyOwner'
  says: rescueERC20 moves any token the owner names out of the contract
  for: [notes]
- id: refund-native
  source: '0x093551042c7a789ce7a820be586bcaf589b7325a'
  file: contracts/FiatToken.sol
  lines: [249, 250]
  has: 'function refundNativeToken(address fundAddress) external payable onlyOwner'
  says: refundNativeToken sends the contract's whole ETH balance where the owner names
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: codeless owner EOA mints without an allowance up to the 2,000 BTC cap (not paused, not capped out) and authorises UUPS upgrades; exits are owner-only."
  claims: "1353a926049679ff5f87d21ca2a191d149027505596b57ae170f413f81ac0f05"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: codeless owner EOA mints without an allowance up to the 2,000 BTC cap (not paused) and can grant and revoke the mint role; exits are owner-only."
  claims: "ff7d570b83a0feb8a8f0cc89aa859cb3aaa28de82325786c6edb83cb2a1a17ff"
related: []
---

## What happens

GTBTC is Gate's wrapped BTC. Its mint accepts calls from the owner and from configured minters; the owner is an EOA with no code and can mint without an allowance up to a 2,000 BTC cap. A quantum attacker who derives the owner key mints GTBTC and can upgrade the token.

## Evidence

- [mint](https://etherscan.io/address/0x093551042c7a789ce7a820be586bcaf589b7325a#code) accepts the owner, and the owner bypasses the minter allowance.
- [The owner](https://etherscan.io/address/0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3) is 0x540c589c4e532bf25d8b909cf2b7fa93ef9644a7, an account with no code that also authorises upgrades.
- [GTBTC](https://etherscan.io/token/0xc2d09cf86b9ff43cb29ef8ddca57a4eb4410d5f3) has 899.86603373 tokens outstanding, an upper bound of about $42.2M at the block's BTC price, not funds held.

## Reviewer notes

### Mechanism

GTBTC is an ERC1967Proxy at 0xc2d09cf8 whose implementation slot holds FiatToken 0x09355104. mint(to,amount) (BaseFiatToken lines 130-163) carries onlyMinters, which accepts minters[msg.sender] or msg.sender == owner() (lines 118-121); the owner also skips the minter allowance (lines 142-150) and is counted by isMinter (lines 179-181). The supply is capped at maxSupply 2,000 BTC, of which 899.86603373 is outstanding. configureMinter and removeMinter (BaseFiatToken lines 336-348, 354-362) are onlyOwner, so the owner can grant the mint role to any contract and revoke it. owner() at the block is 0x540c589c4e532bf25d8b909cf2b7fa93ef9644a7, an account with no code; the implementation is UUPS and _authorizeUpgrade is onlyOwner (FiatToken line 266), so the same key can replace the code. A quantum attacker needs the owner's public key, which is known because the address has sent transactions. No mint appears in the 90-day window, but the path is open.

### Checks

- Header facts read at block 26,590,000: proxy 0xc2d09cf8, implementation 0x09355104, upgradeable yes, admin 0x540c589c, name FiatToken.
- Ruled out: a contract owner. owner() answers 0x540c589c and eth_getCode there is empty at the block.
- Ruled out: a paused or closed mint. paused() is false, isMinter(owner) is true, and the cap leaves 1,100.13396627 BTC of headroom.
- The value is the token's whole supply at the block's BTC/USD price (899.86603373 gtBTC, $46,864.95 per BTC). The contract itself holds 0.000001 DAI, 1.0 HEX and no ETH.
- Ruled out: another exit for the contract's balances. rescueERC20 (lines 241-246) moves any token the owner names and refundNativeToken (lines 249-256) sends the contract's ETH, both onlyOwner.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the owner and minter calls, and the supply.
- 2026-12-11: confirmed by parithosh:01a25b38-d1bd; corrected the holdings sentence (the contract holds 0.000001 DAI, not nothing) and backed it with balanceOf reads of both tokens the transfer scan shows received, the ETH balance, and the exits (rescueERC20, refundNativeToken).
- 2026-12-11: re-rated MEDIUM to LOW per the lead's ruling on #1838: step 3, one known operator changing a setting — the owner's configureMinter and removeMinter grant and revoke the mint role (precedent tectonicvalidator-78fdede8).
