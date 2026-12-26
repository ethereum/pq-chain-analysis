---
id: pegnetbridgepool-0e07ddfd-fixed-signer
format: 2
title: PegNet bridge payouts stop if the fixed owner's account takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the owner's account takes real code; no function replaces the key and users cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  name: PegNetBridgePool
  code: verified
  code_url: https://etherscan.io/address/0x0e07ddfd23c5fa254f55437519dbda2aa176fef8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xebef9cedbe4883a3679bf524d09dcd8fe2f58033'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Before the owner's account takes real code, settle open payouts and move the pool to a contract whose signer
  can be replaced.
evidence_level: source
checks:
- id: ownervar
  source: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  file: PegNetBridgePool.sol
  line: 20
  has: address public owner = msg.sender;
  says: the owner is the deployer, set at creation
  for:
  - action
  - justification
  - what
- id: nosetter
  selector: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - justification
  - what
- id: digest
  source: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  file: PegNetBridgePool.sol
  line: 29
  has: keccak256(abi.encodePacked(msg.sender, amount, nonce, tokenType, this))
  says: the signed message names the caller
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  file: PegNetBridgePool.sol
  line: 31
  has: require(recoverSigner(message, signature) == owner, "Signature is not matched");
  says: the recovered signer must be the owner; there is no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  file: PegNetBridgePool.sol
  line: 83
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - notes
- id: pay
  source: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  file: PegNetBridgePool.sol
  lines:
  - 33
  - 43
  has: tokenOfPegNet.transfer(msg.sender, amount);
  says: the pool pays the caller in PEG or pUSD
  for:
  - what
- id: selfpay
  source: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  file: PegNetBridgePool.sol
  lines:
  - 24
  - 36
  has: tokenOfPegNet.transfer(msg.sender, amount);
  says: whoever calls with a valid signature is paid, the owner included
  for:
  - action
- id: signer
  call: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  fn: owner()(address)
  is: '0xebef9cedbe4883a3679bf524d09dcd8fe2f58033'
  says: the owner at the block
  for:
  - notes
- id: signercode
  code: '0xebef9cedbe4883a3679bf524d09dcd8fe2f58033'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: peg
  call: '0x996b396b88cc4a1d8df3dbd1c088cdfaee17e6d4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  is: 464011203244617
  says: the pool holds about 4.64 million PEG (8 decimals)
  for:
  - what
- id: pusd
  call: '0x93d3296cac208422bf587c3597d116e809870f2b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  is: 9019504418684
  says: the pool holds about 90,195 pUSD (8 decimals)
  for:
  - what
- id: pegold
  call: '0x996b396b88cc4a1d8df3dbd1c088cdfaee17e6d4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  at: 13850000
  is: 464011203244617
  says: the PEG balance was the same on 21 December 2021
  for:
  - what
- id: pusdold
  call: '0x93d3296cac208422bf587c3597d116e809870f2b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  at: 13850000
  is: 9019504418684
  says: the pUSD balance was the same on 21 December 2021
  for:
  - what
- id: pegsym
  call: '0x996b396b88cc4a1d8df3dbd1c088cdfaee17e6d4'
  fn: symbol()(string)
  is: PEG
  says: the first token is PEG
  for:
  - what
- id: pusdsym
  call: '0x93d3296cac208422bf587c3597d116e809870f2b'
  fn: symbol()(string)
  is: pUSD
  says: the second token is pUSD
  for:
  - what
- id: slot0
  storage: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  slot: 0
  is: '0x996b396b88cc4a1d8df3dbd1c088cdfaee17e6d4'
  says: the pool pays this PEG token
  for:
  - notes
- id: slot1
  storage: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  slot: 1
  is: '0x93d3296cac208422bf587c3597d116e809870f2b'
  says: the pool pays this pUSD token
  for:
  - notes
- id: used
  tx: '0x6bcf52d6b8893c69b48072e7f5d599ca4bdca90009825787f887c3449738ba0a'
  to: '0x0e07ddfd23c5fa254f55437519dbda2aa176fef8'
  ok: true
  says: a payout of 21 December 2021 went through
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
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e07ddfd, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: getBridgeAmount is the only function that moves
    the tokens and always needs the owner''s signature; shutdown sends only ETH and setPegNetToken only repoints
    the pool. What happens should say the pool''s tokens then stay locked.; whose: ''users'' is not shown; the PEG
    and pUSD token owner funded the pool. Say operator (or mixed, with a check that shows users'' part), and keep
    unfixed: third-party, since users submit the payouts.; what-2: ''Payouts are open'' (the card was edited after
    this answer)'
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: PegNetBridgePool: payouts of PEG and pUSD need a signature of the deployer''s key, which nothing
    replaces, and users submit it. PQ-17 INFORMATIONAL, funds-locked, unfixed third-party (owner''s 2026-12-19 ruling).
    The path is open; the balances have not changed since December 2021. Refuter disagreed on impact, whose and
    the missing dormancy; all three corrected.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: PegNetBridgePool: payouts of PEG and pUSD need a signature of the deployer's key, which nothing replaces, and users submit it. PQ-17 INFORMATIONA"
  claims: "c22a180f626f561a5d89b186c2b3819947d01b9120992302e527a78c0ecaf573"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "11af1e7c568ed5790cde24bd5804d8c58a913839afe1e504e7c374473ae6ba53"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and header facts re-ran ok, no other card covers this issue; shutdown sends ETH only and no function replaces the owner key: CRITICAL by R3/R4."
  claims: "11af1e7c568ed5790cde24bd5804d8c58a913839afe1e504e7c374473ae6ba53"
related: []
---

## What happens

This pool pays PEG and pUSD to users who submit a signature of its owner, the deployer. Payouts are open. It has held 90,195 pUSD and 4.64 million PEG since December 2021. The owner is fixed. If its account takes real code, users cannot make it vouch, and the tokens lock unless it vouches itself.

## Evidence

- [getBridgeAmount](https://etherscan.io/address/0x0e07ddfd23c5fa254f55437519dbda2aa176fef8#code) reverts unless the signature, over the caller and the amount, recovers to the owner.
- [This payout](https://etherscan.io/tx/0x6bcf52d6b8893c69b48072e7f5d599ca4bdca90009825787f887c3449738ba0a) of December 2021 sent PEG to a user who submitted the owner's signature.

## Reviewer notes

### Mechanism

getBridgeAmount (lines 24-49) hashes msg.sender, the amount, a nonce, the token type and this address, recovers the signer with ecrecover (83) and requires it to equal owner (31). owner is set to the deployer when the contract is created (20) and is written nowhere else; the address is not a proxy. The user is the caller, so the owner cannot send the payout for it, and the user cannot make the owner's account vouch: third-party.

getBridgeAmount is the only function that moves the tokens; shutdown (52-54) sends ETH only, and setPegNetToken changes which tokens are paid. An owner that migrated without a wallet that vouches leaves them locked. One that vouches can still sign a payout that names itself, send that call and pay users by hand.

State: open. The owner is an account without code; nonces are single use; there is no pause or date. The latest payout found is of 21 December 2021 (a lead from XATU), so whether the team still signs was not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared (line 31).
- Ruled out: a setter or upgrade for the key: owner is written at line 20 alone; the owner's two functions set the token addresses and destroy the contract.
- Ruled out: a signature relied on earlier and checked later (a rated issue): what a user did on the other chain is not visible here, and the owner can always decline to sign.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.
- Ruled out: whose money the pool holds was not established.
- Ruled out: tokens other than PEG and pUSD were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
