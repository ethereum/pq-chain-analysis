---
id: stenpresale-a81dfb71-fixed-signer
format: 2
title: Buyers lose the ETH purchase path if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit the signer's quote; if that account takes real code, ECDSA recovery fails and ETH purchases
  revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  name: StenPresale
  code: verified
  code_url: https://etherscan.io/address/0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15e5e1174bc246ce48289b6360746de1a19be764'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new presale with a new signer; this contract cannot
  change it.
evidence_level: source
checks:
- id: immutable
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4496
  has: address public immutable signer;
  says: the signer is an immutable address fixed when the contract is deployed
  for:
  - action
  - evidence-1
  - what
- id: constructor
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4527
  has: signer = _signer;
  says: the constructor sets the signer once from its deployment argument
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4591
  has: address recovered = message.toEthSignedMessageHash().recover(signature);
  says: buyWithETH recovers the quote's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 792
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4592
  has: require(recovered == signer, "Invalid signature");
  says: buyWithETH accepts the quote only when the recovered address equals the signer
  for:
  - evidence-1
  - justification
  - what
- id: buyer-sends
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4585
  has: function buyWithETH(uint256 ethPrice, uint256 timestamp, bytes calldata signature) external payable nonReentrant
    {
  says: buyWithETH is public and payable, so the buyer sends the call that checks the signer's quote
  for:
  - justification
  - what
  - whose
- id: pays-eth
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4594
  has: uint256 usdAmount = (msg.value * ethPrice) / 1e8;
  says: the ETH the caller sends is the purchase payment
  for:
  - what
  - whose
- id: mints-to-caller
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4598
  has: stenToken.mint(msg.sender, tokens);
  says: a matching quote mints tokens to the calling buyer
  for:
  - what
  - whose
- id: buy-guards
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  lines:
  - 4585
  - 4587
  has: require(block.timestamp - timestamp <= 300, "Price expired");
  says: buyWithETH opens on a payment, a fresh timestamp and the signature; it has no sale switch
  for:
  - evidence-2
  - what
- id: signer-getter
  call: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: signer()(address)
  is: '0x232de9ac09474c3b592753db046a0faaba686500'
  says: signer() returns 0x232d…6500 at the block
  for:
  - what
- id: signer-in-code
  bytecode: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  has: 232de9ac09474c3b592753db046a0faaba686500
  says: the deployed runtime code embeds the signer 0x232d…6500 as an immutable
  for:
  - evidence-2
  - what
- id: buywith-selector
  selector: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: buyWithETH(uint256,uint256,bytes)
  says: the deployed code has buyWithETH
  for:
  - evidence-2
  - what
- id: no-setter
  selector: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - evidence-2
- id: signer-code
  code: '0x232de9ac09474c3b592753db046a0faaba686500'
  is: empty
  says: the signer account has no code at the block, so ECDSA recovery works today
  for:
  - action
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x232de9ac09474c3b592753db046a0faaba686500'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - evidence-3
- id: total-sold
  call: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: totalSold()(uint256)
  is: 915952581669157857140
  says: totalSold at the block is 915,952,581,669,157,857,140 raw units
  for:
  - evidence-2
  - what
- id: max-cap
  call: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: maxCap()(uint256)
  is: 120000000000000000000000000
  says: the sale cap at the block is 120,000,000 tokens in 18 decimals
  for:
  - evidence-2
  - what
- id: owner
  call: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  fn: owner()(address)
  is: '0x15e5e1174bc246ce48289b6360746de1a19be764'
  says: owner() returns 0x15e5…b764 at the block
  for:
  - notes
- id: owner-code
  code: '0x15e5e1174bc246ce48289b6360746de1a19be764'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x15e5e1174bc246ce48289b6360746de1a19be764'
  is: 73
  says: the owner account has sent 73 transactions
  for:
  - notes
- id: withdraw
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4602
  has: function withdrawFunds() external onlyOwner {
  says: withdrawFunds is onlyOwner and moves the sale's ETH and tokens to the owner
  for:
  - what
  - whose
- id: set-rate
  source: '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  file: StenPresale.sol
  line: 4616
  has: function setRateUSD(uint256 _rate) external onlyOwner {
  says: setRateUSD is onlyOwner and changes only the token price
  for:
  - what
- id: token-paused
  call: '0x699713e72f6c7585113e44bc39075d19f15ee6c3'
  fn: paused()(bool)
  is: false
  says: the wSTEN token is not paused at the block
  for:
  - evidence-2
  - what
- id: minter-role
  call: '0x699713e72f6c7585113e44bc39075d19f15ee6c3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e'
  is: true
  says: the presale holds MINTER_ROLE on the wSTEN token at the block
  for:
  - evidence-2
  - what
- id: token-supply
  call: '0x699713e72f6c7585113e44bc39075d19f15ee6c3'
  fn: totalSupply()(uint256)
  is: 915952581669157857140
  says: wSTEN total supply equals the presale's totalSold at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a81dfb71, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StenPresale (verified, not a proxy): buyWithETH accepts only an ECDSA quote from the immutable signer
    set in the constructor (no setter or upgrade, no ERC-1271). PQ-17 fixed-signer, INFORMATIONAL, liveness, unfixed:
    third-party, whose users: buyers send the payable call and cannot make the signer vouch. Sale open at the block
    (915.95 of 120,000,000 wSTEN sold, token unpaused, presale holds MINTER_ROLE); signer 0x232de9ac...6500 is an
    EOA with no code and nonce 0; the stablecoin paths need no signature. Refuter agreed with no objection; no correction
    by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: buyWithETH needs the immutable signer's ECDSA quote; the sale is open, and buyers who submit the quote cannot make the signer vouch."
  claims: "0dbc5d0591bcf53b454eaa7bd848192b31812a3405f5b923b20959efabef4aa2"
- who: "siriusthemaster:grok-20261223-4616, Grok"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,438,999: StenPresale buyWithETH uses immutable ECDSA signer and withdrawFunds (onlyOwner, line 4602) sends sale proceeds only to owner, so value.whose is operator."
  claims: "702fa9b582cebbb9bf366e0e73a25eefcf09cf13b3bd7f14c3ed6e78a2c98fd8"
related: []
---

## What happens

The presale sells tokens for ETH on its fixed signer's quote. No function replaces that signer. If the signer's account takes real code, recovery fails and ETH purchases revert; buyers submit the quote and cannot make it vouch. At the block the sale is open, with 915.95 of 120,000,000 tokens sold.

## Evidence

- [StenPresale.sol](https://etherscan.io/address/0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e#code) sets the signer once in its constructor and accepts an ETH purchase only when the quote's ECDSA signature recovers that signer.
- [The deployed code](https://etherscan.io/address/0xa81dfb716cf8d8df90e1bcd10a9a2701f61a0c9e#code) embeds that signer, has no signer setter, upgrade or ERC-1271 path, and the sale is open with 915.95 of 120,000,000 tokens sold.
- [The signer account](https://etherscan.io/address/0x232de9ac09474C3B592753db046A0FaAbA686500) has no code and has sent no transaction at the block; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

StenPresale (StenPresale.sol lines 4491-4619) is not a proxy. signer is `address public immutable signer` (line 4496), set once in the constructor (line 4527); the runtime code embeds 0x232de9ac09474c3b592753db046a0faaba686500 and no function writes it. buyWithETH (lines 4585-4600) is external payable: it requires msg.value > 0, block.timestamp - timestamp <= 300, hashes keccak256(abi.encodePacked(ethPrice, timestamp)).toEthSignedMessageHash() (line 4589), recovers with ECDSA (line 4591, ecrecover at line 792) and requires recovered == signer (line 4592); on a match it prices msg.value at ethPrice, calls _buy and mints wSTEN to msg.sender (line 4598). The buyer sends the call with the quote; the function never calls the signer account. Under EIP-8151, ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so once the signer's account takes real code, recovery fails and buyWithETH reverts. The buyer cannot make the signer's account vouch, and the signer loses nothing, so unfixed: third-party. The only onlyOwner functions are withdrawFunds (line 4602) and setRateUSD (line 4616); neither touches signer. At block 26,438,999 signer() is 0x232de9ac09474c3b592753db046a0faaba686500, an EOA with no code and nonce 0; totalSold is 915,952,581,669,157,857,140 raw units (915.95 wSTEN) under maxCap 120,000,000 wSTEN; wSTEN is unpaused and the presale holds MINTER_ROLE; owner is 0x15e5e1174bc246ce48289b6360746de1a19be764 (EOA, nonce 73).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: buyWithETH calls ECDSA.recover directly and the code has no isValidSignature selector.
- Ruled out: a function that replaces the signer: it is immutable and set only in the constructor (line 4527); the code has no setSigner or upgradeTo selector, and the only onlyOwner functions withdraw funds and set the rate.
- Ruled out: a signed path already closed at the block: totalSold is 915.95 wSTEN under maxCap 120,000,000, wSTEN is unpaused, the presale holds MINTER_ROLE, and the signer account has no code and nonce 0.
- Ruled out: a caller gate that lets only the signer send the checking call: buyWithETH is public and payable and mints to msg.sender, so the buyer sends it; the signer loses nothing and has no reason to send it.
- Ruled out: a direct unsigned ETH purchase: buyWithETH requires recovered == signer (line 4592) and no other function in the source accepts ETH.
- Ruled out: a direct ETH purchase without the quote: buyWithETH is the only payable function in the source and it requires recovered == signer (line 4592); buyWithUSDT, buyWithUSDC and buyWithDAI take no signature but need those tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: set value.whose to operator (#4616).
