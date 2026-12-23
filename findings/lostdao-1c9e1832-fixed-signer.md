---
id: lostdao-1c9e1832-fixed-signer
format: 2
title: LOST airdrop claims fail if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function can replace that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  name: LostDAO
  code: verified
  code_url: https://etherscan.io/address/0x1c9e18327c3106bbe0681288d99e9398cc9208d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while vouchers are open, or send claimants their tokens with
  withdraw.
evidence_level: source
checks:
- id: claim
  source: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  file: cliam/LostDao.sol
  line: 34
  has: function claim(uint256 amountV, bytes32 r, bytes32 s) external {
  says: anyone may call claim, with a signature as input
  for:
  - evidence-1
  - what
- id: digest
  source: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  file: cliam/LostDao.sol
  line: 41
  has: keccak256(abi.encode(MINT_CALL_HASH_TYPE, msg.sender, amount))
  says: the signed message names the caller and the amount
  for:
  - evidence-1
- id: compare
  source: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  file: cliam/LostDao.sol
  line: 42
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "LostDAO: Invalid signer");'
  says: the claim reverts unless the recovered address is cSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  file: cliam/LostDao.sol
  line: 43
  has: _transfer(address(this),msg.sender,claimAmount);
  says: the tokens go to the caller
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  file: cliam/LostDao.sol
  line: 32
  has: address public immutable cSigner;
  says: 'the signer is immutable: no function can replace it'
  for:
  - evidence-2
  - justification
  - what
- id: set
  source: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  file: cliam/LostDao.sol
  line: 27
  has: cSigner = msg.sender;
  says: the constructor sets the signer to the deployer
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: cSigner()(address)
  is: '0xcd32a1df17d18fdf9f305a80246362a9d6cbfca0'
  says: the signer's address
  for:
  - evidence-2
- id: deploy
  tx: '0xef9efa417b38a2a74134dde8d4f1c5ee9e31272cb130a42db8bd475ea0177030'
  ok: true
  says: the creation transaction, sent by the signer's address
  for:
  - evidence-2
- id: sigcode
  code: '0xcd32a1df17d18fdf9f305a80246362a9d6cbfca0'
  is: delegation
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: withdraw
  source: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  file: cliam/LostDao.sol
  lines:
  - 57
  - 60
  has: _transfer(address(this),toaddress,amount);
  says: withdraw sends the contract's LOST to any address
  for:
  - action
  - evidence-2
- id: withdrawcall
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  data: '0xf3fef3a3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xcd32a1df17d18fdf9f305a80246362a9d6cbfca0'
  is: 0x
  says: a withdraw call from the signer's address succeeds
  for:
  - action
  - evidence-2
- id: withdrawauth
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: withdraw(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: no auth
  says: a withdraw call from another address is refused
  for:
  - notes
- id: open
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: claim(uint256,bytes32,bytes32)
  args:
  - 1
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'LostDAO: Invalid signer'
  says: a claim passes every earlier condition and stops only at the signer check
  for:
  - what
- id: balance
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  is: 49999257777794000000000000000000
  says: the contract holds about 49.999 trillion LOST
  for:
  - notes
- id: count
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: nextClaim()(uint256)
  is: 12
  says: twelve claims have succeeded
  for:
  - evidence-3
  - what
- id: lastbefore
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: nextClaim()(uint256)
  is: 11
  at: 13971634
  says: eleven claims had succeeded one block before the last one
  for:
  - evidence-3
  - what
- id: lastat
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: nextClaim()(uint256)
  is: 12
  at: 13971635
  says: the twelfth claim is in block 13,971,635 (2022-01-09)
  for:
  - evidence-3
  - what
- id: lasttx
  tx: '0x9c533fd3d8fbd0a709679f12366ad2c870af06e286f53b953a2f925017a39292'
  to: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  ok: true
  says: the last claim, a successful transaction to this contract in block 13,971,635
  for:
  - evidence-3
  - what
- id: lastuser
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: claimMap(uint256)(address)
  args:
  - 12
  is: '0x1e903fd5be070c1a8056fc525346afb00219a59f'
  says: the twelfth claimant is the sender of that transaction
  for:
  - evidence-3
- id: lastpaid
  call: '0x1c9e18327c3106bbe0681288d99e9398cc9208d9'
  fn: addressMap(address)(uint256)
  args:
  - '0x1e903fd5be070c1a8056fc525346afb00219a59f'
  is: 61851850500000000000000000
  says: what the twelfth claim paid its sender
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c9e1832, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: LostDAO: airdrop claims need a voucher signed by one immutable key, and claimants submit it.
    PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Claims are open; the last was
    in January 2022. Refuter agreed; the reader moved the open question about unclaimed vouchers to the notes, as
    the card claims nothing about it.'
- who: "reader-190"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: LostDAO: airdrop claims need a voucher signed by one immutable key, and claimants submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party ("
  claims: "ec46def88ccefd1aabd0e4457e6d56f319a92a6cbf03a2b91af718ee374ee10d"
related: []
---

## What happens

LostDAO pays airdrop tokens to users who send a voucher signed by one key fixed in the code. If that key's account takes real code, claims fail, and claimants cannot make it vouch. Its present EIP-7702 delegation keeps working. Claims are open; the last was in January 2022.

## Evidence

- [claim](https://etherscan.io/address/0x1c9e18327c3106bbe0681288d99e9398cc9208d9#code) takes a voucher naming the caller, recovers its signer with ECDSA and pays the caller when it matches the fixed key.
- The [signer](https://etherscan.io/address/0xcd32a1df17d18fdf9f305a80246362a9d6cbfca0) is the deployer, set once at deployment. It can also move the airdrop tokens by a direct call, without a voucher.
- The [twelfth and last claim](https://etherscan.io/tx/0x9c533fd3d8fbd0a709679f12366ad2c870af06e286f53b953a2f925017a39292) was sent by the user it paid.

## Reviewer notes

### Mechanism

claim (LostDao.sol, lines 34-46) computes the payout, requires that the contract's own LOST balance covers it and that the caller has not claimed, hashes the caller and the amount, and requires ecrecover of that hash to equal cSigner (line 42). It then transfers the tokens to the caller. cSigner is immutable (line 32), set to the deployer in the constructor (line 27); the contract is not a proxy and has no setter. Under EIP-8151 a signer account with real code makes ecrecover return nothing unless that account vouches in the same transaction. The claimant sends that transaction and the hash names the claimant, so the signer cannot send it for them, and the claimant cannot make it vouch. The signed path is live: a claim with a wrong signature from an address that has not claimed reaches the signer check. The contract holds about 49.999 trillion of its own LOST. The key also has two direct calls, withdraw and ownerBurn (lines 53-60), checked against msg.sender: with withdraw it can send unclaimed tokens to claimants after a migration, but claimants cannot start that themselves.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has none (lines 34-46).
- Ruled out: a setter or an upgrade: cSigner is immutable, and the contract is not a proxy.
- Ruled out: a closed path: claim has no pause, end date or flag, the token balance is large, and a call at the block gets as far as the signer check.
- Ruled out: cover by a vouch: users submit the vouchers, so the one who loses is not the signer; the signer's withdraw is a payment at its own choice, not a way for a user to claim.
- Ruled out: a signature someone already acted on: a claimant gives nothing on chain in return for the voucher, which is checked in the same call that pays.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity built-in, which sets no gas limit.
- Ruled out: not established: whether signed vouchers are still unclaimed. The chain does not show them, and the card claims nothing about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
