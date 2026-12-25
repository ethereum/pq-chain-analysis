---
id: nftmarketplace-d3e63d89-fixed-signer
format: 2
title: Marketplace sales stop if the fixed minter takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed minter's account takes real code, buyers lose their purchases; they cannot make it vouch
  or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  name: NFTMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xd3e63d89264e5f97dc04e35797f13c1e49f870fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x858e1904315d1cb4c39d54514db968b87610a04a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new marketplace with a replaceable minter before the minter's account takes real code.
evidence_level: source
checks:
- id: minter-decl
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  line: 24
  has: address public minter;
  says: minter is a public state variable
  for:
  - notes
- id: minter-ctor
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  lines:
  - 35
  - 37
  has: minter = _minter;
  says: the constructor sets minter once; no direct call replaces it
  for:
  - action
  - evidence-1
  - justification
  - notes
  - what
- id: minter-getter
  call: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  fn: minter()(address)
  is: '0x4557a6d1b630536f191939a79a06e074eb634596'
  says: the stored minter is 0x4557a6d1
  for:
  - justification
  - what
- id: minter-code
  code: '0x4557a6d1b630536f191939a79a06e074eb634596'
  is: empty
  says: the minter account has no code at the block
  for:
  - evidence-2
  - what
- id: minter-live
  nonce: '0x4557a6d1b630536f191939a79a06e074eb634596'
  min: 1
  says: the minter account has sent transactions and is live
  for:
  - evidence-2
- id: recover-fn
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  line: 60
  has: function recover(LazyNFTVoucher calldata voucher) public view returns (address) {
  says: recover computes the voucher signer
  for:
  - what
- id: ecdsa
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  line: 68
  has: address signer = ECDSA.recover(digest, voucher.signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: create-token
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  line: 80
  has: function createToken(LazyNFTVoucher calldata voucher, uint256 supply, address sellerAddress) public payable
    nonReentrant returns (uint256) {
  says: createToken is a signed sale entry point the buyer sends
  for:
  - justification
  - notes
  - what
- id: sale-1155
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  line: 96
  has: function createMarketSale1155(LazyNFTVoucher calldata voucher, address sellerAddress, uint256 supply) public
    payable nonReentrant {
  says: createMarketSale1155 is a signed sale entry point the buyer sends
  for:
  - justification
  - notes
  - what
- id: sale-721
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  line: 109
  has: function createMarketSale721(LazyNFTVoucher calldata voucher, address listerAddress, address _nftContract)
    public payable nonReentrant {
  says: createMarketSale721 is a signed sale entry point the buyer sends
  for:
  - justification
  - notes
  - what
- id: match
  source: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  file: contracts/NFTMarketplace.sol
  line: 82
  has: require(minter == recover(voucher), "Wrong signature.");
  says: the recovered signer must equal minter
  for:
  - evidence-1
  - justification
  - what
- id: owner-live
  nonce: '0x858e1904315d1cb4c39d54514db968b87610a04a'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: no-1271
  selector: '0xd3e63d89264e5f97dc04e35797f13c1e49f870fe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3e63d89, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified NFTMarketplace 0xd3e63d89, not a proxy, no upgrade. The constructor sets minter 0x4557a6d1
    (NFTMarketplace.sol 24, 35-37) and no function in the source assigns it again. recover (60-70) hashes the EIP-712
    LazyNFTVoucher and calls ECDSA.recover (68); createToken (80), createMarketSale1155 (96) and createMarketSale721
    (109) each require minter == recover(voucher) (82, 99, 112). No ERC-1271 selector. Minter has no code and nonce
    10; owner 0x858e1904 has no code and nonce 32; the contract holds 0 ETH. Buyers submit the voucher, so unfixed:
    third-party. PQ-17 INFORMATIONAL migration notice, liveness: every voucher reverts if the minter takes real
    code; no funds locked. Refuter r-d3e63d89 agreed; no correction. Draft written by the reader session (subagent
    quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show the constructor-set minter, ECDSA-only voucher recovery in every sale function, and no ERC-1271 path; PQ-17 fits and no duplicate."
  claims: "393a8e91d55c5d52b06c40fab53a79fd809da8aedf198e99d5792d48380dd1c6"
- who: "skylenet:T-01a2a52c-8788-7331-be3f-c8a36973e07e, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFTMarketplace.sol:35-37 sets minter once in the constructor and the sale functions require minter == recover(voucher); buyers lose purchases, the minter does not, and no direct call replaces it."
  claims: "a12112a3e289515e534e4f7122fa685cfc8326d4e0d96a0412793c8c9ffde36a"
related: []
---

## What happens

NFTMarketplace's createToken and sale calls need fixed minter 0x4557A6d1's ECDSA voucher, never asking it. The owner cannot replace it. If the minter takes real code, buyers lose their purchases; it does not, they cannot make it vouch, and no direct call replaces the minter. It holds no ETH.

## Evidence

- [NFTMarketplace.sol](https://etherscan.io/address/0xd3e63d89264e5f97dc04e35797f13c1e49f870fe#code) sets minter in the constructor and requires minter == recover(voucher) in every sale function, using ECDSA.recover.
- [The contract](https://etherscan.io/address/0xd3e63d89264e5f97dc04e35797f13c1e49f870fe#code) has no ERC-1271 selector and no minter setter; the minter has no code and nonce 10 at the block.

## Reviewer notes

### Mechanism

NFTMarketplace is not a proxy and has no upgrade selector. The constructor sets the public minter (NFTMarketplace.sol 24, 35-37); no function in the source assigns it again. recover (60-70) hashes the EIP-712 LazyNFTVoucher(tokenId, price, uri, buyer) and calls OpenZeppelin ECDSA.recover(digest, voucher.signature) (68). createToken (80), createMarketSale1155 (96) and createMarketSale721 (109) each require minter == recover(voucher) (82, 99, 112) before charging the buyer and transferring the NFT. No ERC-1271 path. At the block minter is 0x4557a6d1 (no code, nonce 10), owner is 0x858e1904 (no code, nonce 32); the contract holds 0 ETH. The owner can change ETHdepot and transfer ownership but not minter. Amended text: the buyer submits the voucher and loses the purchase when the minter's account takes real code; the minter does not lose and the buyer cannot make it vouch. The constructor sets minter once and no direct call replaces it: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source has no isValidSignature path; OpenZeppelin ECDSA.recover is the only check.
- Ruled out: A minter setter or direct call replacing the minter: minter is set in the constructor and no function in the verified source assigns it again.
- Ruled out: A direct unsigned sale path: every createToken and market-sale function checks minter == recover(voucher).
- Ruled out: Locked funds: the contract holds 0 ETH and reverts before moving funds.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4942: unfixed third-party: the buyer submits the voucher and loses the purchase; the constructor-set minter has no setter and cannot be made to vouch.
