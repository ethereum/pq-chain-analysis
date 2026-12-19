---
id: founderscontract-108f227f-rotate-signer-before-migrating
format: 2
title: Founders mint stops free mints if its signer accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer account takes real code; the admin can replace either signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  name: FoundersContract
  code: verified
  code_url: https://etherscan.io/address/0x108f227ff549a79c824dff9a1a22534b675deb3a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x994eb5738fad2ca1e180c976a0aa918293b93333'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the leaderboard and reserved signer keys with their update functions before either signer account
  takes real code.
evidence_level: source
checks:
- id: lb-recover
  source: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  file: FoundersContract.sol
  line: 1626
  has: _msgHash.recover(_signature) == leaderboardSignerAddress
  says: leaderboardMint requires the recovered address to equal the stored leaderboard signer
  for:
  - evidence-1
  - justification
  - what
- id: rs-recover
  source: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  file: FoundersContract.sol
  line: 1675
  has: _msgHash.recover(_signature) == reservedSignerAddress
  says: reservedMint requires the recovered address to equal the stored reserved signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  file: FoundersContract.sol
  line: 1194
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 branch
  for:
  - what
- id: public
  source: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  file: FoundersContract.sol
  lines:
  - 1693
  - 1705
  has: function publicMint(
  says: publicMint takes a price and no signature
  for:
  - what
- id: lb-set
  source: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  file: FoundersContract.sol
  lines:
  - 1870
  - 1886
  has: leaderboardSignerAddress = _leaderboardSignerAddress;
  says: updateLeaderboardSignerAddress, gated by ADMIN_ROLE, replaces the leaderboard signer
  for:
  - action
  - evidence-2
  - justification
- id: rs-set
  source: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  file: FoundersContract.sol
  lines:
  - 1894
  - 1910
  has: reservedSignerAddress = _reservedSignerAddress;
  says: updateReservedSignerAddress, gated by ADMIN_ROLE, replaces the reserved signer
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  file: FoundersContract.sol
  lines:
  - 1947
  - 1952
  has: function withdrawEthFunds(uint256 _amount) public onlyOwner nonReentrant {
  says: only the owner withdraws the sale proceeds the contract holds
  for:
  - whose
- id: lb-signer
  call: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  fn: getLeaderboardSignerAddress()(address)
  is: '0x5d97cbd2732426a8e62b5dd84739ae887a507e03'
  says: the leaderboard signer is set
  for:
  - what
- id: rs-signer
  call: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  fn: getReservedSignerAddress()(address)
  is: '0x6aa6760c6487e28eaf2e1c3702e598e8af6f8b08'
  says: the reserved signer is set
  for:
  - what
- id: lb-code
  code: '0x5d97cbd2732426a8e62b5dd84739ae887a507e03'
  is: empty
  says: the leaderboard signer has no code at the block
  for:
  - what
- id: rs-code
  code: '0x6aa6760c6487e28eaf2e1c3702e598e8af6f8b08'
  is: empty
  says: the reserved signer has no code at the block
  for:
  - what
- id: admin-role
  call: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x994eb5738fad2ca1e180c976a0aa918293b93333'
  is: true
  says: 0x994e...3333 holds ADMIN_ROLE, which the signer setters require
  for:
  - action
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x994eb5738fad2ca1e180c976a0aa918293b93333'
  min: 60
  says: the admin is an account that has sent transactions
  for:
  - action
- id: owner
  call: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  fn: owner()(address)
  is: '0x994eb5738fad2ca1e180c976a0aa918293b93333'
  says: the same account is the owner that withdraws the proceeds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  is: 100000000000000000
  says: the contract holds 0.1 ETH of sale proceeds
  for:
  - whose
- id: minter
  call: '0x903c1a5c54f6f74302d1e8b9cca8ca6d930ac16a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  is: true
  says: the NFT contract still lets this address mint
  for:
  - what
- id: nft-name
  call: '0x903c1a5c54f6f74302d1e8b9cca8ca6d930ac16a'
  fn: name()(string)
  is: Founder's Key
  says: the NFT minted here is Founder's Key
  for:
  - what
- id: cat1
  call: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  fn: getCategoryDetail(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1575
  - 1598
  - 2126
  - 3333
  - 1778
  - 40
  - 19
  - 500
  - 2
  - 1238
  - 30
  - 25000000000000000
  says: category 1 has room for reserved (19 of 40) and leaderboard (2 of 500) mints
  for:
  - what
- id: tx-mint
  tx: '0x4eb16a9812033c634f6df87f1977ac5afae455d4b2c718d0c0e745ec8d3a7438'
  to: '0x108f227ff549a79c824dff9a1a22534b675deb3a'
  ok: true
  says: a leaderboardMint call to this address succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-108f227f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FoundersContract (verified): leaderboard and reserved mints check ECDSA signatures against two stored
    signer keys, which the admin (ADMIN_ROLE and owner 0x994e...3333) can replace; both paths open (categories 1-3
    have room, MINTER_ROLE still granted). PQ-17, INFORMATIONAL; not PQ-15. Refuter agreed; no correction by the
    reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FoundersContract (verified): leaderboard and reserved mints check ECDSA signatures against two stored signer keys, which the admin (ADMIN_ROLE and owner 0x994e...3333) can replace; both paths open ..."
  claims: "6892af6c2a44ac06f47e174efed8dd2e89525aac1eb7b62ae9f78bada4d9eaa1"
related: []
---

## What happens

This contract mints Founder's Key NFTs. Its leaderboard and reserved mints need an ECDSA signature from one of two stored signer keys. If a signer account takes real code, its mints stop; an EIP-7702 delegation keeps working. Paid public mints do not need a signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x108f227ff549a79c824dff9a1a22534b675deb3a#code) compares the recovered address with the stored leaderboard or reserved signer.
- An [admin](https://etherscan.io/address/0x994eb5738fad2ca1e180c976a0aa918293b93333) can replace either signer with updateLeaderboardSignerAddress or updateReservedSignerAddress.
- A [leaderboard mint](https://etherscan.io/tx/0x4eb16a9812033c634f6df87f1977ac5afae455d4b2c718d0c0e745ec8d3a7438) through this signed path succeeded in August 2023.

## Reviewer notes

### Mechanism

leaderboardMint (lines 1592-1643) and reservedMint (lines 1645-1691) rebuild the message hash from the caller, timestamp, category and NFT address, recover the signature with OpenZeppelin ECDSA (ecrecover, line 1194) and require it to equal leaderboardSignerAddress (line 1626) or reservedSignerAddress (line 1675); a used signature is refused. Then NFT.mint mints the next token id. Guards at the block: no sale flag on the signed paths; leaderboard needs the caller's count below leaderboardPerWalletCap (1) and room in the category; reserved needs room in the category. Category room at the block: leaderboard 2/500, 48/350, 87/138, 12/12; reserved 19/40, 10/30, 13/20, 10/10, so both signed paths are open for categories 1-3. The NFT contract grants this address MINTER_ROLE. updateLeaderboardSignerAddress (1870-1892) and updateReservedSignerAddress (1894-1913) need ADMIN_ROLE, which 0x994e...3333 (also owner and DEFAULT_ADMIN_ROLE, an account without code with nonce 60) holds. Both signer keys have nonce 0 and no code at the block. Under EIP-8151 a signer that takes real code makes recover return nothing, so its mints revert with 'Invalid signer!'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature call.
- Ruled out: a closed path: both signed mints have room in categories 1-3 and the NFT contract still lets this address mint (MINTER_ROLE true at the block); the address had no calls in the 90 days before the block, so the paths are open but unused.
- Ruled out: a signature others rely on (rechecked-later): no check shows that a holder of an unredeemed mint signature acted on it in a way it cannot undo, and the admin can void all of them by replacing the signer.
- Ruled out: a gas amount fixed in the code: the recovery uses Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: a team name: the source names no team (only an @author line of the OpenZeppelin Counters library); the NFT's name is a collection name, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
