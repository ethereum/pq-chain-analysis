---
id: hyperminterc721a-2-2-0-032f5621-rotate-signer-before-migrating
format: 2
title: Signed mints and transfers stop if the approval key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approval key's account moves to real code; the manager can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  name: HyperMintERC721A_2_2_0
  code: verified
  code_url: https://etherscan.io/address/0x032f5621949e2a4bb1b5509c97626315afc35ea2#code
  copies: 9
  family: a510aabd5c4ceb627b3e4b94bc80d903
  upgradeable: 'no'
  admin: '0x8697e2b04b16effdf399ff1bc7d42663709a8851'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the authorisation address with setAddresses before the account that holds that key moves to real
  code.
evidence_level: source
checks:
- id: recover-buy
  source: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 264
  - 266
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: buyAuthorised reverts unless the recovered signer is the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: recover-transfer
  source: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 375
  - 377
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: transferAuthorised reverts unless the recovered signer is the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 branch
  for:
  - what
- id: setter-sig
  source: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 179
  - 181
  has: function setAddresses(
  says: setAddresses is restricted to the contract manager
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: setter-body
  source: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  line: 192
  has: addresses = _addresses;
  says: setAddresses overwrites the stored addresses, the authorisation address among them
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: authoriser
  call: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  fn: addresses()(address,address,address,address,address,address,address)
  is:
  - '0xc20b00bd5c3ca4c2ed28ab7739c2b2d8c712619b'
  - '0x05ed6404dc167903d4594a46e0b063bb2783d0d0'
  - '0x6dcaa23a9f9a532e2d902bd5c59f75fb3df277ff'
  - '0x0000000000000000000000000000000000000000'
  - '0x62d516276381042016b38b65c89c05ea59ccb13b'
  - '0x8f07574aa0c4bcb9df39b3925e3d8f9b11fa3336'
  - '0x8f07574aa0c4bcb9df39b3925e3d8f9b11fa3336'
  says: the stored authorisation address is 0x6dca...77ff, set and not zero
  for:
  - what
- id: authoriser-code
  code: '0x6dcaa23a9f9a532e2d902bd5c59f75fb3df277ff'
  is: empty
  says: the authorisation address has no code, so its signatures count today
  for:
  - notes
- id: manager
  call: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  fn: contractManager()(address)
  is: '0x8697e2b04b16effdf399ff1bc7d42663709a8851'
  says: the contract manager is 0x8697...8851
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: manager-code
  code: '0x8697e2b04b16effdf399ff1bc7d42663709a8851'
  is: empty
  says: the manager is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: manager-nonce
  nonce: '0x8697e2b04b16effdf399ff1bc7d42663709a8851'
  is: 421
  says: the manager has sent 421 transactions, a live key
  for:
  - action
  - evidence-2
  - justification
- id: config
  call: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  fn: generalConfig()(string,string,string,string,bool,bool,bool,uint256,uint256,uint256,uint256)
  is:
  - Original Thorpe Rocketships Test
  - OTRT
  - https://api.hypermint.com/metadata/5900c30b-4d72-442e-af3b-bb54faa7ae20
  - https://api.hypermint.com/metadata/5900c30b-4d72-442e-af3b-bb54faa7ae20/
  - false
  - true
  - true
  - 1678406400
  - 0
  - 250
  - 1000
  says: the collection is named as a test; allowBuy is false and allowPublicTransfer is true
  for:
  - what
- id: buy-guard
  source: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  line: 394
  has: if (!generalConfig.allowBuy) revert BuyDisabled();
  says: purchases revert while allowBuy is false
  for:
  - what
- id: allow-buy
  source: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 195
  - 197
  has: function setAllowBuy(bool _allowBuy) external override onlyContractManager {
  says: the contract manager can turn sales on with setAllowBuy
  for:
  - what
- id: minted
  call: '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  fn: supply()(uint256)
  is: 0
  says: no token has been minted at this address
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x032f5621949e2a4bb1b5509c97626315afc35ea2'
  is: 0
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-032f5621, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HyperMint ERC721A 2.2.0 collection: buyAuthorised and transferAuthorised accept only ECDSA signatures
    from the stored authorisation key, no ERC-1271; sales are off and supply is 0, but the contract manager (no
    code, nonce 421) can reopen sales and replace the key with setAddresses. Dormant migration notice: INFORMATIONAL
    PQ-17 (re-rated from LOW); admin is the manager, not the owner, which can only change ownership. Author and
    refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyAuthorised and transferAuthorised compare the ECDSA signer with the stored address; the live manager can replace it with setAddresses"
  claims: "af7cd0a4b3188367c88914b6b68453931413f86d34e6aaf0fdbfe235f371a4a1"
related: []
---

## What happens

This test NFT collection accepts signed purchases and transfers when the signature recovers to its stored authorisation address. If that account takes real code, they stop until the manager stores a new key; a delegation still works. Sales are off and no token is minted; the manager can reopen them.

## Evidence

- [buyAuthorised and transferAuthorised](https://etherscan.io/address/0x032f5621949e2a4bb1b5509c97626315afc35ea2#code) compare the ECDSA signer with the stored authorisation address.
- The [contract manager](https://etherscan.io/address/0x8697e2b04b16effdf399ff1bc7d42663709a8851), an account without code that has sent transactions, can replace that address with setAddresses.

## Reviewer notes

### Mechanism

buyAuthorised (lines 242-274) and transferAuthorised (lines 353-380) hash the call's parameters with this address and the caller, recover the signer with OpenZeppelin ECDSA (a plain ecrecover, no ERC-1271 branch) and revert NotAuthorised unless it equals addresses.authorisationAddress. setAddresses (lines 179-193, onlyContractManager) overwrites the Addresses struct, keeping only the recovery address fixed. At the block the authorisation address 0x6dca...77ff has no code and has sent no transaction; who holds its key is not shown on chain. The contract manager 0x8697...8851 has no code and nonce 421. The Ownable owner 0x05ed...d0d0 (the tool's admin) can call no setter of the configuration; the manager can. The recovery address 0xc20b...619b is a contract that can take the manager role with recoverContract. allowBuy is false, so buyAuthorised reverts BuyDisabled until the manager calls setAllowBuy(true). supply() is 0: no token has been minted, so transferAuthorised has nothing to move until the manager mints with mintBatch or reopens sales; it would only let an owner or approved caller skip the allowPublicTransfer flag, which is true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the ECDSA recover used here calls ecrecover only (ECDSA.sol line 169).
- Ruled out: a path closed for good: buyAuthorised is off (allowBuy false) but the contract manager, an account without code with nonce 421, can turn it on with setAllowBuy (lines 195-197).
- Ruled out: an unused implementation: the address is a standalone deployment, not a proxy, configured with its own name, keys and dates; it is a dormant test collection with no token minted, not an uninitialized template.
- Ruled out: the value: the address holds no ETH at the block, and the study's family table gives 0 USD for all 9 addresses of this code.
- Ruled out: the other 8 addresses running this code: the dossier lists none of them, so they were not read or reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
