---
id: tokendistributor-0ac241d7-fixed-signer
format: 2
title: KIW token claims stop if the fixed admin's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin's account takes real code; the key is fixed and claimants cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  name: TokenDistributor
  code: verified
  code_url: https://etherscan.io/address/0x0ac241d7404b45a91ac3b00a45a7cff116e4c165#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90ab07c7e40f3618b8fd0dd4a6f1643ed264a526'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the admin's account takes real code, move any further claims to a new distributor with another signer.
evidence_level: source
checks:
- id: immutable
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  line: 25
  has: address public immutable admin;
  says: the signer is an immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  lines:
  - 47
  - 52
  has: admin = _admin;
  says: the constructor sets it once
  for:
  - justification
  - what
- id: claim
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  lines:
  - 61
  - 79
  has: require(verifyCheque(amount, nonce, signature), "Invalid cheque hash");
  says: the user sends the claim with the cheque
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: digest
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  line: 109
  has: keccak256(abi.encodePacked(msg.sender, amount, nonce))
  says: the cheque names the caller
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  line: 111
  has: return (recoverSigner(computedMessage, signature) == admin);
  says: the recovered signer must be the admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  line: 117
  has: return ecrecover(messageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: pay
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  line: 82
  has: token.transfer(msg.sender, amount);
  says: the tokens come from the contract's own balance and go to the caller
  for:
  - what
  - whose
- id: cap
  source: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  file: TokenDistributor.sol
  line: 27
  has: uint96 public constant MAX_ALLOWANCE = 500000 * 10**18;
  says: the code allows 500,000 KIW in all
  for:
  - what
- id: claimed
  call: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  fn: totalClaimed()(uint96)
  is: 300000000000000000000000
  says: 300,000 KIW were claimed
  for:
  - what
- id: held
  call: '0x5ff8a0a0937f8abb4b7a50a6c50a24b07453fad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  is: 0
  says: the contract holds no KIW
  for:
  - action
  - evidence-2
  - what
- id: symbol
  call: '0x5ff8a0a0937f8abb4b7a50a6c50a24b07453fad1'
  fn: symbol()(string)
  is: KIW
  says: the token is KIW
  for:
  - what
- id: signer
  call: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  fn: admin()(address)
  is: '0x90ab07c7e40f3618b8fd0dd4a6f1643ed264a526'
  says: the admin at the block
  for:
  - notes
- id: signercode
  code: '0x90ab07c7e40f3618b8fd0dd4a6f1643ed264a526'
  is: delegation
  says: the admin holds an EIP-7702 delegation, not real code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: used
  tx: '0x3c76e4c0a41fd16a7565b828ddb8ee368918e4b9d0e5e574f8d4731300991608'
  to: '0x0ac241d7404b45a91ac3b00a45a7cff116e4c165'
  ok: true
  says: a claim that went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ac241d7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: TokenDistributor: KIW claims need a cheque signed by one immutable key, and claimants submit
    it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Dormant: the contract holds
    no KIW, and a transfer to it reopens claims. Refuter agreed.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: TokenDistributor: KIW claims need a cheque signed by one immutable key, and claimants submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-par"
  claims: "9f52db9f606455cfd0ebc901422ff08a97614128020253f36b320af6456f861b"
related: []
---

## What happens

Users claim KIW here with a cheque signed by the admin key, which is fixed at deployment. It is dormant: 300,000 of 500,000 KIW were claimed and none is left here, but anyone can refill it. If the admin's account takes real code, claims revert: users send them and cannot make the admin vouch.

## Evidence

- [claim](https://etherscan.io/address/0x0ac241d7404b45a91ac3b00a45a7cff116e4c165#code) reverts unless the cheque, which names the caller, recovers to the immutable admin.
- [This claim](https://etherscan.io/tx/0x3c76e4c0a41fd16a7565b828ddb8ee368918e4b9d0e5e574f8d4731300991608) went through in February 2025; the contract now holds no KIW.

## Reviewer notes

### Mechanism

claim (lines 61-88) requires a nonce above the caller's last one, the exact ETH fee and verifyCheque, which hashes msg.sender, the amount and the nonce (109), recovers the signer with ecrecover (117) and requires it to equal admin (111). admin is an immutable set in the constructor (25, 49); there is no setter and the address is not a proxy. The claimant is the caller, so the admin cannot send the claim for it, and the claimant cannot make the admin's account vouch: third-party.

State: dormant. totalClaimed is 300,000 KIW of the 500,000 the code allows, and the balance is 0, so a claim fails on the token transfer until someone sends KIW here; no switch or date closes it. The admin's account holds an EIP-7702 delegation, not real code, and has sent 759 transactions. The ETH fee goes to the same account with a 2,300-gas transfer (85), so after a move to real code that account must also accept such a transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 111).
- Ruled out: a setter or upgrade for the key: admin is immutable; the one admin function changes the fee.
- Ruled out: closed for good: 200,000 KIW of the allowance is left and a token transfer to the contract reopens claims.
- Ruled out: locked funds: the contract holds no KIW and no ETH at the block. Other tokens were not read.
- Ruled out: a signature relied on earlier and checked later (a rated issue): nothing here shows that a user gave something for a cheque.
- Ruled out: a fixed gas amount on the recovery: ecrecover is Solidity's built-in, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
