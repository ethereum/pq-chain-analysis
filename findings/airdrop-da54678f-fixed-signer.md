---
id: airdrop-da54678f-fixed-signer
format: 2
title: Signed HAKKA airdrop claims fail if the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; claimants cannot make it vouch, and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  name: Airdrop
  code: verified
  code_url: https://etherscan.io/address/0xda54678fd782a162a2bae0ea9e250a325c4f6de9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d075f1f543bb09df4530f44ed21ca50303a65b2'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new airdrop with a replaceable signer before the signer's account takes real code, if claims are
  to resume.
evidence_level: source
checks:
- id: constant
  source: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  file: Airdrop.sol
  line: 31
  has: address constant signer = address(0x79057cDF9B67B316FE9A291C3d6284E6ad0FC064);
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - what
- id: amount
  source: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  file: Airdrop.sol
  lines:
  - 32
  - 33
  has: uint256 constant amount = 1e22;
  says: each claim pays 1e22 base units of the Hakka token at the address on line 33
  for:
  - what
- id: verify
  source: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  file: Airdrop.sol
  lines:
  - 37
  - 42
  has: return ecrecover(keccak256(a), v, r, s) == signer;
  says: verify recovers with ecrecover alone and compares the result with the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  file: Airdrop.sol
  lines:
  - 44
  - 50
  has: require(verify(msg.sender, v, r, s), "invalid sig");
  says: claim reverts unless the signature over the caller's address verifies, then pays the caller once
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  file: Airdrop.sol
  lines:
  - 52
  - 54
  has: function withdraw(uint256 _amount) external onlyOwner {
  says: the owner can withdraw the contract's HAKKA without a signature
  for:
  - evidence-3
  - what
  - whose
- id: whole
  source: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  file: Airdrop.sol
  lines:
  - 1
  - 56
  has: contract Airdrop is Ownable {
  says: 'whole source: transferOwnership, claim and withdraw change state; none changes the signer; no pause or
    end date'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: symbol
  call: '0x0e29e5abbb5fd88e28b2d355774e73bd47de3bcd'
  fn: symbol()(string)
  is: HAKKA
  says: the token paid is HAKKA
  for:
  - what
- id: decimals
  call: '0x0e29e5abbb5fd88e28b2d355774e73bd47de3bcd'
  fn: decimals()(uint8)
  is: '18'
  says: '18 decimals: 1e22 base units are 10,000 HAKKA'
  for:
  - what
- id: owner
  call: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  fn: owner()(address)
  is: '0x1d075f1f543bb09df4530f44ed21ca50303a65b2'
  says: the owner at the block
  for:
  - whose
- id: ownercode
  code: '0x1d075f1f543bb09df4530f44ed21ca50303a65b2'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: signercode
  code: '0x79057cdf9b67b316fe9a291c3d6284e6ad0fc064'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: held
  call: '0x0e29e5abbb5fd88e28b2d355774e73bd47de3bcd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  is: '0'
  says: the contract holds no HAKKA at the block
  for:
  - action
  - what
  - whose
- id: before
  call: '0x0e29e5abbb5fd88e28b2d355774e73bd47de3bcd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  at: 11607275
  is: '10000000000000000000000'
  says: it held 10,000 HAKKA one block before the withdrawal
  for:
  - evidence-3
  - what
- id: after
  call: '0x0e29e5abbb5fd88e28b2d355774e73bd47de3bcd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  at: 11607276
  is: '0'
  says: it held none after the withdrawal's block, 2021-01-07
  for:
  - evidence-3
  - what
- id: withdrawtx
  tx: '0xf42a3b295ac2e13e548a1263fdaf698cbb218a6e8eec7f1d7329fa6cdc59a860'
  to: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  ok: true
  says: the owner's withdraw(1e22) in block 11,607,276 (2021-01-07) succeeded
  for:
  - evidence-3
  - what
- id: claimtx
  tx: '0x3a31845ee548ab89d8558a84fa1b4ce7356e46b6c2b3f32b4ce5fff8f3a6ebca'
  to: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  ok: true
  says: a claim by 0x0907b75c in block 10,819,109 (2020-09-08) succeeded
  for:
  - evidence-2
- id: claimed
  call: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  fn: claimed(address)(bool)
  args:
  - '0x0907b75cda9e7d20657848c6e6d97042b26db215'
  is: 'true'
  says: that user is marked as having claimed
  for:
  - evidence-2
- id: sigok
  call: '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  fn: verify(address,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0907b75cda9e7d20657848c6e6d97042b26db215'
  - '28'
  - '0x2481e62952682d690471e327d7831a5a8bdf61926017448d9996b991a763f9f7'
  - '0x6bae8e3084b6066455dc5028871cc24899156eeb1fcf7a666fb37eae832b6052'
  is: 'true'
  says: the signature of that claim still recovers to the fixed signer at the block
  for:
  - evidence-2
- id: refill
  call: '0x0e29e5abbb5fd88e28b2d355774e73bd47de3bcd'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xda54678fd782a162a2bae0ea9e250a325c4f6de9'
  - '10000000000000000000000'
  from: '0x1d075f1f543bb09df4530f44ed21ca50303a65b2'
  is: 'true'
  says: a transfer of 10,000 HAKKA from the owner's account to this contract would succeed at the block
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless that account's own code vouched in the transaction; EIP-7702 delegations
    recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da54678f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed"
  claims: "169b5a27147c1163104638af29acc5677383730c123a01bbb4908356ef9fd8d9"
related: []
---

## What happens

This airdrop pays 10,000 HAKKA to a user who submits a signature from one key fixed in its code. If that key's account takes real code, signed claims fail; users cannot make it vouch. Claims are dormant: the owner withdrew the last HAKKA in January 2021, and it holds none until refilled.

## Evidence

- [claim](https://etherscan.io/address/0xda54678fd782a162a2bae0ea9e250a325c4f6de9#code) requires the caller's signature to recover to a constant signer; no function changes it.
- [A user's claim](https://etherscan.io/tx/0x3a31845ee548ab89d8558a84fa1b4ce7356e46b6c2b3f32b4ce5fff8f3a6ebca) succeeded in September 2020, and its signature still passes the check.
- [The owner's withdrawal](https://etherscan.io/tx/0xf42a3b295ac2e13e548a1263fdaf698cbb218a6e8eec7f1d7329fa6cdc59a860) took out the last 10,000 HAKKA in January 2021.

## Reviewer notes

### Mechanism

claim(v, r, s) (lines 44-50) calls verify with msg.sender. verify (lines 37-42) hashes the caller's address with the Ethereum signed-message prefix, recovers with ecrecover and compares the result with the constant signer 0x79057cDF9B67B316FE9A291C3d6284E6ad0FC064 (line 31). A match lets the caller claim once: 1e22 base units, 10,000 HAKKA, leave the contract's balance. Any other result reverts 'invalid sig'. The signer is in the code, the contract is not a proxy, and the two owner functions (transferOwnership, withdraw) do not touch it. State at the block: the signer has no code, the owner is a plain account, and the HAKKA balance is zero, so a claim cannot pay. There is no end date or pause: a HAKKA transfer to the contract from any holder makes claims payable again, so the path is dormant and not closed. Amended text: the claimant sends the call and loses the claim, while only the signer's own code can vouch, so the card says third-party. The owner can withdraw HAKKA the contract holds and send it to users without a signature; that is the owner's act, not the claimant's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify uses ecrecover alone (line 41).
- Ruled out: a path closed for good: the source has no end date, pause or cap, and a HAKKA transfer from the owner's account to this contract succeeds in a call at the block.
- Ruled out: a direct path for the claimant: claim is the claimant's one function; withdraw is owner-only and pays the owner.
- Ruled out: a signature others relied on earlier (a rated finding): claim checks the signature in the same call that pays, and takes nothing from the claimant.
- Ruled out: a gas amount fixed in the code: line 41 is a plain ecrecover, and the runtime code pushes the remaining gas right before the call.
- Ruled out: an unused address: a user's claim succeeded here in September 2020.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
