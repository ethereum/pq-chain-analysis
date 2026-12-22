---
id: generalerc721v1-212b33db-signer-upgrade-only
format: 2
title: Signed mints stop if the Caliverse hot wallet's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the hot wallet takes real code; minters cannot make it vouch, and a new key needs
  an upgrade.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  name: GeneralERC721V1
  project: caliverse
  code: verified
  code_url: https://etherscan.io/address/0x849164940fe3b6311899f5ef22c2e6ddf154db1d#code
  proxy_of: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that trusts a new key before the hot wallet's account takes real code.
evidence_level: source
checks:
- id: public-sig
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  line: 223
  has: require(recoverSig(walletPair, sig) == address(caliverseHotwallet), 'wrong signature');
  says: publicMint reverts unless the recovered address is the hot wallet
  for:
  - evidence-1
  - justification
  - what
- id: allow-sig
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  line: 251
  has: require(recoverSig(walletPair, sig) == address(caliverseHotwallet), 'wrong signature');
  says: allowMint reverts unless the recovered address is the hot wallet
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  line: 211
  has: return ecrecover(messageHash, _v, _r, _s);
  says: the voucher is recovered with a plain ecrecover, with no question to the signer's account
  for:
  - evidence-1
  - justification
  - what
- id: public-caller
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  line: 222
  has: require(msg.sender == address(externalWallet), 'wrong external wallet');
  says: the minter named in the voucher sends publicMint, not the hot wallet
  for:
  - justification
  - what
- id: allow-caller
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  line: 250
  has: require(msg.sender == address(externalWallet), 'wrong external wallet');
  says: the minter named in the voucher sends allowMint, not the hot wallet
  for:
  - justification
  - what
- id: public-payable
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  lines:
  - 214
  - 219
  has: external payable onSale
  says: the minter pays in publicMint
  for:
  - whose
- id: price-to-owner
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  lines:
  - 238
  - 246
  has: payable(owner()).transfer(totalPrice);
  says: the minter's payment goes to the owner in the same call
  for:
  - whose
- id: init-set
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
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
  call: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  fn: initialize(string,string,uint256,string,address,address)
  args:
  - a
  - b
  - 1
  - c
  - '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  - '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  from: '0x1445385c6e4f0d570730e824562d96db9d3b955f'
  reverts_with: 'Initializable: contract is already initialized'
  says: setup has already run and cannot run again, even for the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key
  call: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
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
  storage: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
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
  - '0x212b33db52314c051674d7d3b7871b3e4a03feed'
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
  selector: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  fn: upgradeTo(address)
  says: the proxy has the function that replaces its implementation
  for:
  - action
- id: supply
  call: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: next
  call: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  fn: nextTokenId()(uint256)
  is: 0
  says: neither the sale nor mintTo has numbered a token
  for:
  - notes
- id: start
  call: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  fn: startTime()(uint32)
  is: 0
  says: the sale start is unset
  for:
  - evidence-3
  - what
- id: end
  call: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  fn: endTime()(uint32)
  is: 0
  says: the sale end is unset, so no sale is open
  for:
  - evidence-3
  - what
- id: window
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  line: 98
  has: require(saleInfo.startTime <= block.timestamp && saleInfo.endTime >= block.timestamp, 'not opened');
  says: both signed mints need the time to be inside the sale window
  for:
  - what
- id: set-sale
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  lines:
  - 155
  - 167
  has: ) external onlyOwner {
  says: the owner sets the sale window with setSaleInfo
  for:
  - evidence-3
  - what
- id: owner
  call: '0x212b33db52314c051674d7d3b7871b3e4a03feed'
  fn: owner()(address)
  is: '0x1445385c6e4f0d570730e824562d96db9d3b955f'
  says: the owner at the block
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x1445385c6e4f0d570730e824562d96db9d3b955f'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0x1445385c6e4f0d570730e824562d96db9d3b955f'
  is: 21
  says: the owner has sent 21 transactions
  for:
  - what
- id: owner-mint
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  lines:
  - 271
  - 276
  has: function mintTo(address[] memory addresses, uint256[] memory amounts) public onlyOwner {
  says: the owner can mint to any address without a voucher
  for:
  - evidence-3
- id: admin-mint
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  lines:
  - 318
  - 326
  has: function adminMint(address to, uint256 amount) public isAdmin {
  says: a listed admin can mint without a voucher
  for:
  - notes
- id: team
  source: '0x849164940fe3b6311899f5ef22c2e6ddf154db1d'
  file: project:/contracts/GeneralERC721/GeneralERC721V1.sol
  line: 34
  has: address public caliverseHotwallet;
  says: the verified source names the trusted key as Caliverse's hot wallet
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-212b33db, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to signer-upgrade-only (same pattern): a GeneralERC721V1 proxy whose mints need a signature
    of a hot wallet set once at initialization. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19
    ruling): minters submit it, and only an upgrade replaces the key. Dormant: no token exists and no sale is set,
    but the owner can open one. Refuter agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. moved to signer-upgrade-only (same pattern): a GeneralERC721V1 proxy whose mints need a signature of a hot wallet set once at initialization. PQ-17 INF"
  claims: "90be27092ff36c2c195234e9558b38c907ece7db0bc84dfdc1412d4c4d5c13c7"
related: []
---

## What happens

Minters need a voucher signed by the Caliverse hot wallet, a key set once at setup. If that account takes real code, signed mints revert; minters cannot make it vouch, and a new key needs an upgrade. At the block no token exists and no sale is open, but the owner can open one.

## Evidence

- [Both signed mints](https://etherscan.io/address/0x849164940fe3b6311899f5ef22c2e6ddf154db1d#code) revert unless the recovered address is the hot wallet.
- The [hot wallet](https://etherscan.io/address/0x3c438085bbea3abd86a6d4b0be8c09ac71e92b4d) is set in a one-time setup; the proxy's [admin contract](https://etherscan.io/address/0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115) can upgrade the code.
- The [owner](https://etherscan.io/address/0x1445385c6e4f0d570730e824562d96db9d3b955f) sets the sale window, which is unset at the block, and can mint without a voucher.

## Reviewer notes

### Mechanism

The address is a transparent proxy in front of GeneralERC721V1. publicMint (lines 214-236) and allowMint (lines 248-262) split walletPair into the minter's wallet and a staking contract, require msg.sender to be that wallet, and require recoverSig(walletPair, sig) to equal caliverseHotwallet. recoverSig (lines 207-212) returns the plain ecrecover result with all gas forwarded; under EIP-8151 it is the zero address when the hot wallet has real code, so the comparison fails with 'wrong signature'. An EIP-7702 delegation keeps working. caliverseHotwallet is written in initialize (line 51), which has already run. The minter sends the transaction and pays; the hot wallet is another account, so the one who loses the mint cannot make it vouch: unfixed third-party. Upgrade path: the proxy's admin contract 0x09f974ab02dc473ba87a4c1ff73de6bdc6c0a115. The signed path is dormant: startTime and endTime are 0, so onSale reverts, no token exists, and the owner, an account without code, can open a sale with setSaleInfo. The owner (mintTo) and the listed admins (adminMint, adminBulkMint) mint without a voucher; a minter has no such path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A setter for the key: the implementation's source writes caliverseHotwallet in initialize alone (line 51), and calling initialize again reverts.
- Ruled out: An ERC-1271 path for a hot wallet with code: recoverSig is a plain ecrecover and neither mint asks the signer's account.
- Ruled out: An unset key: it is an account without code that has sent 40 transactions.
- Ruled out: A path closed for good: the sale window is unset, not expired in code; setSaleInfo is open to the owner, an account without code that has sent 21 transactions.
- Ruled out: A mint without a voucher for a minter: mintTo is for the owner, adminMint and adminBulkMint are for the listed admins.
- Ruled out: A signature acted on earlier and checked later: the voucher is checked in the same call that mints.
- Ruled out: A fixed gas amount: ecrecover is the Solidity built-in, which forwards the gas left.
- Ruled out: Real use of the signed path: no token has been minted through the sale counters (nextTokenId and totalSupply are 0).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
