---
id: etfloft-a482246f-fixed-signer
format: 2
title: ETFloft claims stop if a fixed signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a fixed signer account takes real code; claims then revert and only a new deployment
  replaces the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa482246fffbf92659a22525820c665d4affcf97b'
  name: ETFloft
  code: verified
  code_url: https://etherscan.io/address/0xa482246fffbf92659a22525820c665d4affcf97b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep both signer accounts free of real code while claims remain, or move the ETF out to a new claim contract
  first.
evidence_level: source
checks:
- id: recover-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 160
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 161
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts the claim
  for:
  - justification
  - what
- id: bind-eth-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 221
  has: require(keccak256(abi.encodePacked(prefix, msg.sender, claim2amount))==hash);
  says: claimETH binds the hash to the caller and amount
  for:
  - what
- id: bind-etf-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 240
  has: require(keccak256(abi.encodePacked(prefix, msg.sender, claim2amount))==hash);
  says: claimETF binds the hash to the caller and amount
  for:
  - what
- id: claim-eth-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 222
  has: require(recover(hash, signature) == generateCheckForETH(hash));
  says: claimETH requires the recovered signer to equal generateCheckForETH
  for:
  - evidence-1
  - what
- id: claim-etf-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 241
  has: require(recover(hash, signature) == generateCheckForETF(hash));
  says: claimETF requires the recovered signer to equal generateCheckForETF
  for:
  - evidence-1
  - what
- id: payout-eth-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  lines:
  - 229
  - 231
  has: TransferHelper.safeTransferETH(msg.sender, amount*9/10);
  says: claimETH sends the ETH payout to the caller
  for:
  - evidence-1
  - what
- id: payout-etf-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 245
  has: TransferHelper.safeTransfer(ETFtoken, msg.sender, amount);
  says: claimETF transfers the ETF payout to the caller
  for:
  - evidence-1
  - what
- id: guard-eth-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  lines:
  - 223
  - 224
  has: require(claim2amount>=claimedETH[msg.sender], "nothing to claim");
  says: claimETH's remaining guard is the caller's previous claim amount
  for:
  - notes
- id: guard-etf-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  lines:
  - 242
  - 243
  has: require(claim2amount>=claimedETH[msg.sender], "nothing to claim");
  says: claimETF's remaining guard is the caller's previous claim amount
  for:
  - notes
- id: eth-key-const
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 196
  has: uint256 a = 0x37F70D1EB0596F054D36B03E0DDC18CCE59CC;
  says: generateCheckForETH sets a to the constant 0x37F70D1EB0596F054D36B03E0DDC18CCE59CC
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: eth-key-ret
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 203
  has: return address(a);
  says: generateCheckForETH returns address(a) = 0x00037f70d1eb0596f054d36b03e0ddc18cce59cc
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: etf-key-const
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 209
  has: uint256 a = 0xB954610DC9CD0696F5941A3259E6C806141D5;
  says: generateCheckForETF sets a to the constant 0xB954610DC9CD0696F5941A3259E6C806141D5
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: etf-key-ret
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 216
  has: return address(a);
  says: generateCheckForETF returns address(a) = 0x000b954610dc9cd0696f5941a3259e6c806141d5
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: eth-key-code
  bytecode: '0xa482246fffbf92659a22525820c665d4affcf97b'
  has: 037f70d1eb0596f054d36b03e0ddc18cce59cc
  says: the runtime code embeds the ETH claim key constant
  for:
  - evidence-1
  - evidence-3
  - what
- id: etf-key-code
  bytecode: '0xa482246fffbf92659a22525820c665d4affcf97b'
  has: 0b954610dc9cd0696f5941a3259e6c806141d5
  says: the runtime code embeds the ETF claim key constant
  for:
  - evidence-1
  - evidence-3
  - what
- id: signer-eth-code
  code: '0x00037f70d1eb0596f054d36b03e0ddc18cce59cc'
  is: empty
  says: the ETH signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: signer-etf-code
  code: '0x000b954610dc9cd0696f5941a3259e6c806141d5'
  is: empty
  says: the ETF signer account has no code at the block
  for:
  - action
  - justification
  - what
- id: signer-eth-nonce
  nonce: '0x00037f70d1eb0596f054d36b03e0ddc18cce59cc'
  is: 0
  says: the ETH signer account has sent no transaction
  for:
  - notes
- id: signer-etf-nonce
  nonce: '0x000b954610dc9cd0696f5941a3259e6c806141d5'
  is: 0
  says: the ETF signer account has sent no transaction
  for:
  - notes
- id: no-setter
  selector: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - evidence-3
  - justification
- id: no-upgrade-call
  selector: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall function
  for:
  - evidence-3
  - justification
- id: no-1271
  selector: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: claim-eth-sel
  selector: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: claimETH(uint256,bytes32,bytes)
  says: the dispatcher carries claimETH selector 0xd59b0c04
  for:
  - what
- id: claim-etf-sel
  selector: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: claimETF(uint256,bytes32,bytes)
  says: the dispatcher carries claimETF selector 0x56f116c3
  for:
  - what
- id: recycle-sel
  selector: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: recycleETF(address,uint256)
  says: the dispatcher carries recycleETF selector 0xf2d13165
  for:
  - what
- id: recycle-onlyowner
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 178
  has: function recycleETF(address to, uint256 amount) public onlyOwner{
  says: recycleETF is restricted to the owner
  for:
  - action
  - evidence-2
  - what
- id: recycle-transfer
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 179
  has: TransferHelper.safeTransfer(ETFtoken, to, amount);
  says: recycleETF transfers the ETF token out
  for:
  - action
  - evidence-2
  - what
- id: set-fee-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  line: 189
  has: function setFee(address to) public onlyOwner{
  says: the owner can change the fee
  for:
  - notes
- id: payable-src
  source: '0xa482246fffbf92659a22525820c665d4affcf97b'
  file: ETFloft.sol
  lines:
  - 264
  - 265
  has: receive () external payable {}
  says: the contract has payable fallback and receive functions
  for:
  - notes
- id: owner-call
  call: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: owner()(address)
  is: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
  says: owner() returns 0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
  is: 33
  says: the owner account has sent 33 transactions
  for:
  - action
  - evidence-2
  - what
- id: etf-bal
  call: '0x9e101c3a19e38a02b3c2fcf0d2be4ce62c846488'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa482246fffbf92659a22525820c665d4affcf97b'
  is: '976000000000000000000'
  says: the contract holds 976 ETF (18 decimals)
  for:
  - action
  - evidence-2
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa482246fffbf92659a22525820c665d4affcf97b'
  is: '2'
  says: the contract holds 2 wei of ETH
  for:
  - evidence-2
  - what
- id: token-sym
  call: '0x9e101c3a19e38a02b3c2fcf0d2be4ce62c846488'
  fn: symbol()(string)
  is: ETF
  says: the claim token's symbol is ETF
  for:
  - evidence-2
  - what
- id: token-dec
  call: '0x9e101c3a19e38a02b3c2fcf0d2be4ce62c846488'
  fn: decimals()(uint8)
  is: 18
  says: the claim token has 18 decimals
  for:
  - evidence-2
  - what
- id: round
  call: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: round()(uint256)
  is: 51
  says: the loft round is 51 at the block
  for:
  - notes
- id: impl-slot
  storage: '0xa482246fffbf92659a22525820c665d4affcf97b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - evidence-3
  - justification
- id: claim-junk-eth
  call: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: claimETH(uint256,bytes32,bytes)
  args:
  - 1
  - '0x6cf0ebb58e92bea2a0aca9fedcf0c1920f6276da379e4a4c531d536b7d2a9f61'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: true
  says: a claim with a junk signature reverts today
  for:
  - evidence-1
- id: claim-junk-etf
  call: '0xa482246fffbf92659a22525820c665d4affcf97b'
  fn: claimETF(uint256,bytes32,bytes)
  args:
  - 1
  - '0x6cf0ebb58e92bea2a0aca9fedcf0c1920f6276da379e4a4c531d536b7d2a9f61'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts: true
  says: an ETF claim with a junk signature reverts today
  for:
  - evidence-1
- id: amended-ref
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code unless it vouched in the transaction
  for:
  - action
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
- who: r-0xa482246f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ETFloft''s claimETH and claimETF recover a signature against two keys fixed in the code and pay the
    claimant; no setter or upgrade replaces them and there is no ERC-1271 path. Kept as PQ-17 fixed-signer, INFORMATIONAL,
    impact liveness, unfixed third-party: claimants submit the signatures and lose the claim if a key''s account
    takes real code; the signer loses nothing and cannot vouch in the claimant''s call. It holds 976 ETF and 2 wei
    at the block; the claimETH fee split underflows at 2 wei, and the live owner can move the ETF out with recycleETF.
    The refuter agreed; no corrections by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimETH and claimETF recover a caller-bound signature with ecrecover and compare it with two constant keys; no setter, upgrade or ERC-1271 exists, so once a key's account takes real code that claim reverts and the claimant loses while the signer loses nothing (unfixed third-party); the contract holds 976 ETF and 2 wei, and the owner can recycle the ETF (liveness)."
  claims: "4369cccfaaff7d012138414e52c52e2b6ae7fc8dd7443a4b7b90a2b35b51698d"
related: []
---

## What happens

It pays ETF or ETH to claimants with a signature recovering to one of two keys fixed in the code. If either key's account takes real code, that claim reverts: claimants lose it, warming only saves gas, and they cannot make the key vouch. It holds 976 ETF and 2 wei; the owner can move the ETF out.

## Evidence

- [ETFloft.sol](https://etherscan.io/address/0xa482246fffbf92659a22525820c665d4affcf97b#code) recovers each claim signature with ecrecover and compares it with a constant key; claimETH pays ETH and claimETF pays ETF to the caller.
- [The contract](https://etherscan.io/address/0xa482246fffbf92659a22525820c665d4affcf97b) holds 976 ETF and 2 wei of ETH at the block; its owner has sent 33 transactions and can call recycleETF.
- [The code](https://etherscan.io/address/0xa482246fffbf92659a22525820c665d4affcf97b#code) has no signer setter, no upgrade function and no ERC-1271 path; the two keys are constants in the claim checks, and an EIP-7702 delegation still works.

## Reviewer notes

### Mechanism

claimETH (ETFloft.sol 219-236) and claimETF (238-246) build the hash from a fixed prefix, msg.sender and claim2amount (221, 240); they then require recover(hash, signature) to equal generateCheckForETH(hash) or generateCheckForETF(hash) (222, 241). recover (146-164) calls ecrecover (160) and requires the signer not to be zero (161). generateCheckForETH (193-204) returns address(a), a = 0x37F70D1EB0596F054D36B03E0DDC18CCE59CC = 0x00037f70d1eb0596f054d36b03e0ddc18cce59cc (the loop does not run: k & s starts above 0x4E9B, and a is never written). generateCheckForETF (206-217) returns address(0xB954610DC9CD0696F5941A3259E6C806141D5) = 0x000b954610dc9cd0696f5941a3259e6c806141d5. Both signer accounts have no code and nonce 0. No function writes either constant: setSigner and upgradeTo are absent and the EIP-1967 slots are zero; the owner-only functions are setRobot, setFee, recycleETF and transferOwnership. Under EIP-8151 ecrecover returns nothing for an account with real code, so recover reverts and claims fail. The claimant is msg.sender, bound into the hash and the recipient, so the signer cannot send the claim for it and its code does not run first to vouch (third-party). It holds 976 ETF and 2 wei of ETH; the owner EOA can move the ETF with recycleETF, so claims stop but the ETF is not locked (liveness).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the source calls ecrecover directly, and the runtime code has no isValidSignature selector.
- Ruled out: A signer setter or upgrade: the keys are constants; setSigner and upgradeTo are absent and the EIP-1967 slots are zero, so only a new deployment replaces them.
- Ruled out: A fixed gas amount: Solidity's ecrecover built-in forwards all remaining gas.
- Ruled out: A closed path: both claim functions are in the dispatcher; the only guards are the hash, signature and previous claim amount, with no pause or cap.
- Ruled out: A rated signature-rechecked finding: each voucher is checked in the same call that pays; no other party acted on it.
- Ruled out: A direct unsigned payout: both claims need the signer's signature; the only other ETF transfer is owner-only recycleETF.
- Ruled out: Funds locked: the owner can still move the 976 ETF with recycleETF; the 2 wei of ETH is dust.
- Ruled out: A warm signer or a vouch: warming cuts the recovery's gas from 5,900 to 3,000; the recovery is still empty, and the claimant's call does not run the signer's code first.
- Ruled out: At the block claimETH's fee split underflows with the 2 wei balance; receive, fallback and setFee leave the ETH path open.
- Ruled out: Other copies: the row lists this address alone (copies 1).
- Ruled out: The signer keys are not closed: both accounts have no code and nonce 0 at the block, so each is presumed live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
