---
id: clockauction-c1d4490d-fixed-signer
format: 2
title: Clock presale mint stops if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; buyers still have the public mint.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  name: ClockAuction
  code: verified
  code_url: https://etherscan.io/address/0xc1d4490d5067f38dbfbd815f977e9b73fa141114#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc56227d31e092df3ccf1f61923855749cc08d24d'
value:
  usd: 144
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the presale signing key's account free of real code while its vouchers are in use; an EIP-7702 delegation
  still works.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  file: contracts/v8/ClockAuction.sol
  line: 159
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: whitelistMint recovers the voucher's signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  file: contracts/v8/ClockAuction.sol
  line: 160
  has: require(signer == _adminSigner, "Forged signature");
  says: the recovered signer must equal _adminSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: const
  source: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  file: contracts/v8/ClockAuction.sol
  line: 27
  has: address private constant _adminSigner = 0x7F668e4597B6DA8256C67AB80100b2474266735F;
  says: the signer is a constant compiled into the code
  for:
  - action
  - evidence-1
  - what
- id: bytecode-signer
  bytecode: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  has: 7f668e4597b6da8256c67ab80100b2474266735f
  says: the signer address is in the runtime code
  for:
  - what
- id: mintcaller
  source: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  file: contracts/v8/ClockAuction.sol
  lines:
  - 154
  - 167
  has: function whitelistMint(uint256 amount, bytes32 _hash, bytes32 _r, bytes32 _s, uint8 _v) payable external
    {
  says: whitelistMint is a payable call by the buyer, who receives the minted tokens
  for:
  - what
- id: signercode
  code: '0x7f668e4597b6da8256c67ab80100b2474266735f'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
- id: public
  call: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  fn: yeeYee()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - evidence-2
  - justification
  - what
- id: publicmint
  source: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  file: contracts/v8/ClockAuction.sol
  lines:
  - 180
  - 183
  has: require(minPrice * amount <= msg.value, "Not enough ether");
  says: yeeYeeMint needs only the public flag and the same minPrice, no signature
  for:
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  file: contracts/v8/ClockAuction.sol
  lines:
  - 274
  - 280
  has: function withdraw() external onlyOwner{
  says: only the owner can withdraw the contract's ETH, to the treasury and technician
  for:
  - evidence-3
  - whose
- id: owner
  call: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  fn: owner()(address)
  is: '0xc56227d31e092df3ccf1f61923855749cc08d24d'
  says: the owner at the block
  for:
  - evidence-3
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  is: 80000000000000000
  says: the contract holds 0.08 ETH
  for:
  - evidence-3
  - whose
- id: noauction
  call: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  fn: auctionLive()(bool)
  is: false
  says: the auction is not live, so no bid can be held
  for:
  - evidence-3
  - whose
- id: auctionset
  source: '0xc1d4490d5067f38dbfbd815f977e9b73fa141114'
  file: contracts/v8/ClockAuction.sol
  lines:
  - 79
  - 211
  has: auctionLive = true;
  says: submitBid needs auctionLive, which only setAuctionLive sets, and never back to false
  for:
  - evidence-3
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1d4490d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ClockAuction: the presale whitelistMint accepts only vouchers signed by the constant _adminSigner
    (no code, never sent a transaction), with all gas to ecrecover; buyers send it; the presale is open (82 of 2,000)
    and the public yeeYeeMint sells at the same price with no voucher; 0.08 ETH held, owner-only withdraw, no bids
    (whose operator). PQ-17 INFORMATIONAL, liveness, unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19.
    Refuter agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ClockAuction: the presale whitelistMint accepts only vouchers signed by the constant _adminSigner (no code, never sent a transaction), with all gas to"
  claims: "98c60a0d3005117769209671c8fa0931e4ca863fb4158f1a281a4d92982410ce"
related: []
---

## What happens

This NFT contract mints presale tokens to a paying buyer whose voucher is signed by one key fixed in its code. If that key's account takes real code, vouchers fail: buyers send the mint and cannot make the key vouch, and no function replaces it. The public mint stays open without a voucher.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xc1d4490d5067f38dbfbd815f977e9b73fa141114#code) recovers the voucher's signer with ecrecover and requires it to equal the constant _adminSigner.
- The [public sale flag](https://etherscan.io/address/0xc1d4490d5067f38dbfbd815f977e9b73fa141114#readContract) is on, so yeeYeeMint sells at the same minimum price with no voucher.
- The [contract](https://etherscan.io/address/0xc1d4490d5067f38dbfbd815f977e9b73fa141114#code) holds 0.08 ETH of sale proceeds that only its owner can withdraw; its auction never started.

## Reviewer notes

### Mechanism

whitelistMint (ClockAuction.sol, lines 154-170) checks amount and payment, recovers the signer of a caller-supplied hash with ecrecover (line 159) and requires it to equal _adminSigner (line 160), a constant set at line 27 to 0x7f668e4597b6da8256c67ab80100b2474266735f. It then mints to msg.sender (line 167), so the buyer sends the transaction. No flag gates the presale: at the block totalSupply is 82 and maxPresaleSupply 2,000. The contract is not a proxy and the key is a compile-time constant, so only a new deployment changes it. The key's account has no code and nonce 0 at the block, so it is presumed live. The public mint yeeYeeMint (lines 180-192) needs no signature and yeeYee is true; it charges the same minPrice. Proceeds stay in the contract; withdraw (lines 274-281) is onlyOwner and pays the treasury and technician. auctionLive is false and only setAuctionLive (line 211) sets it true, so submitBid never accepted a bid and no bidder money is held.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second way for a signer with code: whitelistMint has no ERC-1271 call (lines 154-170).
- Ruled out: the meta-transaction path executeMetaTransaction: it checks the user's own signature (signer == userAddress), a shortcut beside a direct call, not this key.
- Ruled out: a closed path: no flag gates whitelistMint and the presale cap of 2,000 is far from the supply of 82 at the block; the owner can also change the limits with setLimits (limitFrozen is false).
- Ruled out: a rated issue: the recovery forwards all gas, so nothing breaks unless the key's account takes real code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
