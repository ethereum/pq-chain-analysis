---
id: generalerc721v1-97b23fe3-signer-upgrade-only
format: 2
title: Signed mints stop if the Caliverse hot wallet's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the hot wallet takes real code; minters cannot make it vouch, and a new key needs an upgrade.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x97b23fe3137ad082c645631f760db518498b49fe"
  name: "GeneralERC721V1"
  project: caliverse
  label:
  code: verified
  code_url: https://etherscan.io/address/0x97b23fe3137ad082c645631f760db518498b49fe#code
  proxy_of: "0x849164940fe3b6311899f5ef22c2e6ddf154db1d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that trusts a new key before the hot wallet's account takes real code.
evidence_level: source
checks:
- id: public-sig
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  line: 223
  has: require(recoverSig(walletPair, sig) == address(caliverseHotwallet), 'wrong signature');
  says: publicMint reverts unless the recovered address is the hot wallet
  for:
  - evidence-1
  - justification
  - what
- id: allow-sig
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  line: 251
  has: require(recoverSig(walletPair, sig) == address(caliverseHotwallet), 'wrong signature');
  says: allowMint reverts unless the recovered address is the hot wallet
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  line: 211
  has: return ecrecover(messageHash, _v, _r, _s);
  says: the voucher is recovered with a plain ecrecover, with no question to the signer's account
  for:
  - evidence-1
  - justification
  - what
- id: public-caller
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  line: 222
  has: require(msg.sender == address(externalWallet), 'wrong external wallet');
  says: the minter named in the voucher sends publicMint, not the hot wallet
  for:
  - justification
  - what
- id: allow-caller
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  line: 250
  has: require(msg.sender == address(externalWallet), 'wrong external wallet');
  says: the minter named in the voucher sends allowMint, not the hot wallet
  for:
  - justification
  - what
- id: public-payable
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  lines:
  - 214
  - 219
  has: external payable onSale
  says: the minter pays in publicMint
  for:
  - notes
- id: price-to-owner
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  lines:
  - 238
  - 246
  has: payable(owner()).transfer(totalPrice);
  says: the minter's payment goes to the owner in the same call
  for:
  - notes
- id: init-set
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  lines:
  - 36
  - 52
  has: caliverseHotwallet = caliverseHotwallet_;
  says: the one-time initialize function stores the hot wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialized
  call: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: initialize(string,string,uint256,string,address,address)
  args:
  - a
  - b
  - 1
  - c
  - '0x97b23fe3137ad082c645631f760db518498b49fe'
  - '0x97b23fe3137ad082c645631f760db518498b49fe'
  from: '0xa951873ed85fd1b7ee1d43c8e8598afc73c1d7d1'
  reverts_with: 'Initializable: contract is already initialized'
  says: setup has already run and cannot run again, even for the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key
  call: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: caliverseHotwallet()(address)
  is: '0x3c438085bbea3abd86a6d4b0be8c09ac71e92b4d'
  says: the hot wallet the mints check
  for:
  - evidence-2
  - what
- id: key-eoa
  code: '0x3c438085bbea3abd86a6d4b0be8c09ac71e92b4d'
  is: empty
  says: the hot wallet has no code at the block
  for:
  - evidence-2
- id: key-live
  nonce: '0x3c438085bbea3abd86a6d4b0be8c09ac71e92b4d'
  is: 40
  says: the hot wallet has sent 40 transactions
  for:
  - notes
- id: admin-slot
  storage: '0x97b23fe3137ad082c645631f760db518498b49fe'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000009f974ab02dc473ba87a4c1ff73de6bdc6c0a115'
  says: the proxy's admin is the admin contract 0x09f9...a115
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-manages
  call: '0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x97b23fe3137ad082c645631f760db518498b49fe'
  is: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  says: the admin contract manages this proxy and reads its implementation
  for:
  - action
  - evidence-2
- id: admin-upgrade
  selector: '0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115'
  fn: upgrade(address,address)
  says: the admin contract has the function that upgrades a proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-upgrade
  selector: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: upgradeTo(address)
  says: the proxy has the function that replaces its implementation
  for:
  - action
- id: supply
  call: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: totalSupply()(uint256)
  is: 7
  says: 7 tokens exist at the block
  for:
  - what
- id: next
  call: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: nextTokenId()(uint256)
  is: 7
  says: the next token id is 7
  for:
  - notes
- id: start
  call: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: startTime()(uint32)
  is: 1701097200
  says: the sale started at 1701097200 (27 November 2023)
  for:
  - evidence-3
  - what
- id: end
  call: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: endTime()(uint32)
  is: 1701356400
  says: the sale ended at 1701356400 (30 November 2023), so no sale is open
  for:
  - evidence-3
  - what
- id: window
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  line: 98
  has: require(saleInfo.startTime <= block.timestamp && saleInfo.endTime >= block.timestamp, 'not opened');
  says: both signed mints need the time to be inside the sale window
  for:
  - what
- id: set-sale
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  lines:
  - 155
  - 167
  has: ) external onlyOwner {
  says: the owner sets the sale window with setSaleInfo
  for:
  - evidence-3
  - what
- id: owner
  call: '0x97b23fe3137ad082c645631f760db518498b49fe'
  fn: owner()(address)
  is: '0xa951873ed85fd1b7ee1d43c8e8598afc73c1d7d1'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xa951873ed85fd1b7ee1d43c8e8598afc73c1d7d1'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0xa951873ed85fd1b7ee1d43c8e8598afc73c1d7d1'
  is: 20
  says: the owner has sent 20 transactions
  for:
  - what
- id: owner-mint
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  lines:
  - 271
  - 276
  has: function mintTo(address[] memory addresses, uint256[] memory amounts) public onlyOwner {
  says: the owner can mint to any address without a voucher
  for:
  - evidence-3
- id: admin-mint
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  lines:
  - 318
  - 326
  has: function adminMint(address to, uint256 amount) public isAdmin {
  says: a listed admin can mint without a voucher
  for:
  - notes
- id: team
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: 'project:/contracts/GeneralERC721/GeneralERC721V1.sol'
  line: 34
  has: address public caliverseHotwallet;
  says: the verified source names the trusted key as Caliverse's hot wallet
  for:
  - project
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Minters send both mints; the hot wallet is stored once and only the proxy admin's upgrade changes it; the sale window has ended and the owner's one call sets a new one: dormant, as the card says"
  claims: "52b57d0fe22b711eee8fc926665acce069c629cafedb0819ad8e934da3dd2603"
related:
- generalerc721v1-212b33db-signer-upgrade-only
---

## What happens

Minters need a voucher signed by the Caliverse hot wallet, a key set once at setup. If that account takes real code, signed mints revert; minters cannot make it vouch, and a new key needs an upgrade. At the block 7 tokens exist and the sale closed in November 2023; the owner can open a new one.

## Evidence

- [Both signed mints](https://etherscan.io/address/0x849164940fe3b6311899f5ef22c2e6ddf154db1d#code) revert unless the recovered address is the hot wallet.
- The [hot wallet](https://etherscan.io/address/0x3c438085bbea3abd86a6d4b0be8c09ac71e92b4d) is set in a one-time setup; the proxy's [admin contract](https://etherscan.io/address/0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115) can upgrade the code.
- The [owner](https://etherscan.io/address/0xa951873ed85fd1b7ee1d43c8e8598afc73c1d7d1) sets the sale window, which closed in November 2023, and can mint without a voucher.

## Reviewer notes

### Mechanism

Same code as the card generalerc721v1-212b33db-signer-upgrade-only; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: supply 7; next 7; start 1701097200; end 1701356400; owner 0xa951873ed85fd1b7ee1d43c8e8598afc73c1d7d1; owner-live 20.

### Checks

- eth_getCode at block 26,690,000: 2,029 bytes
- EIP-1967 implementation slot at block 26,690,000: 0x849164940fe3b6311899f5ef22c2e6ddf154db1d
- EIP-1967 admin slot at block 26,690,000: 0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115
- Routescan for 0x97b23fe3137ad082c645631f760db518498b49fe: verified, name MccProxy
- Sourcify for 0x849164940fe3b6311899f5ef22c2e6ddf154db1d: verified, name GeneralERC721V1
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of generalerc721v1-212b33db-signer-upgrade-only, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142).
