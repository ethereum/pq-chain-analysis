---
id: localethereumescrows-807f5668-own-signature-only-exit
format: 2
title: Escrow parties who take real code cannot authorise the arbitrator's ruling
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the arbitrator is the owner and chooses the outcome, so no vouch.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  name: LocalEthereumEscrows
  code: verified
  code_url: https://etherscan.io/address/0x807f5668ecb82f0076a44be07e56f90f72197826#code
  copies: 2
  family: 19f602bc04cb48b2419d43e914a8712d
  upgradeable: 'no'
  admin: '0x8456d17ef805e5b75db839275356973e757f5a3e'
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: no-vouch
action: Settle open trades, for example by the seller's release, before moving a buyer or seller account to real
  code.
evidence_level: source
checks:
- id: resolve
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 718
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: signatures are recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: party
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 166
  has: require(_signature == _buyer || _signature == _seller
  says: resolveDispute needs a signature by the buyer or the seller
  for:
  - evidence-1
  - justification
  - what
- id: arb
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 80
  has: require(msg.sender == arbitrator
  says: only the arbitrator resolves disputes
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 200
  has: require(msg.sender == _seller, "Must be seller");
  says: the seller releases by direct call
  for:
  - action
  - what
- id: markpaid
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 218
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer marks paid by direct call
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x807f5668ecb82f0076a44be07e56f90f72197826'
  is: '14376476000000000'
  says: the escrow holds 0.0144 ETH at the block
  for:
  - evidence-2
  - whose
  - notes
- id: fees
  call: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  fn: feesAvailableForWithdraw()(uint256)
  is: '0'
  says: feesAvailableForWithdraw at the block is 0, so no collected fees
  for:
  - evidence-2
  - whose
  - notes
- id: resolve-gate
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 161
  has: ) external onlyArbitrator {
  says: resolveDispute carries the onlyArbitrator modifier
  for:
  - evidence-1
  - justification
  - what
- id: buyer-cancel
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 235
  - 236
  has: require(msg.sender == _buyer, "Must be buyer");
  says: the buyer cancels by a direct call
  for:
  - action
  - what
- id: seller-cancel
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 254
  has: require(msg.sender == _seller, "Must be seller");
  says: the seller cancels by a direct call
  for:
  - action
  - what
- id: arb-owner
  call: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  fn: arbitrator()(address)
  is: '0x8456d17ef805e5b75db839275356973e757f5a3e'
  says: the arbitrator at the block is 0x8456d17e...
  for:
  - what
  - justification
  - notes
- id: owner-addr
  call: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  fn: owner()(address)
  is: '0x8456d17ef805e5b75db839275356973e757f5a3e'
  says: the owner at the block is the same 0x8456d17e... account
  for:
  - what
  - justification
  - notes
- id: split
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 180
  - 183
  has: _buyer.transfer((_value - _totalFees) * _buyerPercent / 100);
  says: the arbitrator's _buyerPercent chooses how a ruling splits the escrow
  for:
  - what
  - justification
  - notes
- id: resolve-fees
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 174
  - 176
  has: feesAvailableForWithdraw += _totalFees;
  says: a ruling credits its fee to feesAvailableForWithdraw
  for:
  - what
  - notes
- id: fees-owner
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 324
  has: function withdrawFees(address _to, uint256 _amount) onlyOwner external {
  says: collected fees are withdrawn only by the owner
  for:
  - what
  - notes
- id: owner-code
  code: '0x8456d17ef805e5b75db839275356973e757f5a3e'
  is: empty
  says: the owner and arbitrator account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x8456d17ef805e5b75db839275356973e757f5a3e'
  is: 690
  says: the owner and arbitrator account has nonce 690 at the block
  for:
  - notes
- id: deposit
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 131
  has: require(msg.value == _value && msg.value > 0, "Incorrect ether sent");
  says: a trade's ether enters only with createEscrow's value
  for:
  - whose
  - notes
- id: set-arbitrator
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 333
  - 335
  has: function setArbitrator(address _newArbitrator) onlyOwner external {
  says: the owner can replace the arbitrator with setArbitrator
  for:
  - notes
- id: set-owner
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 339
  - 341
  has: function setOwner(address _newOwner) onlyOwner external {
  says: the owner can replace itself with setOwner
  for:
  - notes
- id: set-relayer
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  lines:
  - 345
  - 347
  has: function setRelayer(address _newRelayer) onlyOwner external {
  says: the owner can replace the relayer with setRelayer
  for:
  - notes
- id: trade-hash
  source: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  file: 867ffb5a3871b500f65bdfafe0136f9667deae06_LocalEthereumEscrows.sol
  line: 118
  has: bytes32 _tradeHash = keccak256(abi.encodePacked(_tradeID, _seller, _buyer, _value, _fee));
  says: a trade's hash fixes its buyer, seller, value and fee
  for:
  - notes
- id: no-1271
  bytecode: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  has: '1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - notes
- id: no-1271-legacy
  bytecode: '0x807f5668ecb82f0076a44be07e56f90f72197826'
  has: '20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a2aa5f-63a6-7260-8aa1-96d139fb2dfa, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveDispute is onlyArbitrator and needs the buyer's or seller's ecrecover; the arbitrator is the owner here and chooses the outcome, so no-vouch stays; the 0.0144 ETH is trade funds."
  claims: "1d337e62a1ef4bd41305c86055219e7ce973740a5fa30a7e84470f5d92302ee3"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "1d337e62a1ef4bd41305c86055219e7ce973740a5fa30a7e84470f5d92302ee3"
related:
- localethereumescrows-9f543912-own-signature-only-exit
---

## What happens

The arbitrator settles a disputed trade only with the buyer's or seller's ECDSA signature, and only the arbitrator sends that call. The arbitrator is the owner here, takes the fee a ruling credits and chooses the outcome; a party with real code cannot vouch here. Release and cancel stay open.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x807f5668ecb82f0076a44be07e56f90f72197826#code) runs only for the arbitrator and requires the recovered signer to be the trade's buyer or seller.
- The [escrow](https://etherscan.io/address/0x807f5668ecb82f0076a44be07e56f90f72197826) holds 0.0144 ETH at the block, with no collected fees.

## Reviewer notes

### Mechanism

resolveDispute (lines 151-184) carries onlyArbitrator (lines 80, 161). It recovers a signature with a plain ecrecover (line 718), requires it to be the trade's buyer or seller (line 166), credits a fee to feesAvailableForWithdraw (line 176) and pays the parties by 2,300-gas transfers (lines 181, 183). On this copy the arbitrator is also the owner (0x8456d17ef805e5b75db839275356973e757f5a3e), who withdraws the collected fees (line 324); it chooses the outcome through _buyerPercent (lines 172, 180-183). Under the amended text a party whose account has real code recovers only if its own code vouched earlier in the same transaction. The sender is always the arbitrator, which chooses the outcome; an arbitrator who chooses the outcome stays a set party even when a ruling pays it a fee, so the party cannot count on a vouch and no-vouch stays; warming does not help. The parties keep their direct calls: release by the seller (line 200), marking paid (line 218), buyerCancel (lines 235-236) and sellerCancel (line 254). The signed path is live: resolveDispute has no pause or window, and the arbitrator is the owner account, with no code and nonce 690 at the block. The escrow holds 0.0144 ETH at the block; ether enters only through createEscrow (line 131) and feesAvailableForWithdraw is 0, so the balance is trade funds (whose users).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the recovery is a plain ecrecover (line 718), and neither isValidSignature selector is in the bytecode.
- Ruled out: an upgrade: not a proxy and upgradeable no. The owner (0x8456..., no code) can replace the arbitrator, owner and relayer (lines 333-347); no function changes a trade's buyer or seller, fixed by the trade hash (line 118).
- Ruled out: collected fees: feesAvailableForWithdraw is 0, so the whole balance is trade funds.
- Ruled out: the 2,300-gas payouts of a ruling (lines 181, 183) are a second lock for a receiver whose code cannot take the stipend; not rated here.

### History

- 2026-12-24: justification set to its parent's, which was re-judged after this card was written (COPIES-FOLLOW-PARENT).
- 2026-12-24: confirmed by a reader other than the finder: the arbitrator is the owner on this copy and takes the fee a ruling credits; it chooses the outcome, so no-vouch stays. whose set to users (no collected fees).
- 2026-12-24: made an ordinary card: the script's copy line was removed because this copy needs its own judgment (the arbitrator is the owner here).
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

