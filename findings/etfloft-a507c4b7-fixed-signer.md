---
id: etfloft-a507c4b7-fixed-signer
format: 2
title: ETF claim payouts stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Claimants need the fixed signer to be paid and can''t make it vouch; only the owner can then move the ETF.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  name: ETFloft
  code: verified
  code_url: https://etherscan.io/address/0xa507c4b71eff1e0fb1a3519991619def9d7bed9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims are open; if it must migrate, have the owner
  withdraw the ETF first.
evidence_level: source
checks:
- id: claim
  source: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  file: ETFloft.sol
  line: 188
  has: require(recover(hash, signature) == address(0x0009595Ee9616B3EFc1a31C3826c7dDC82E8dB2e));
  says: claimETF accepts a claim only when the recovered signer equals a constant address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecr
  source: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  file: ETFloft.sol
  line: 166
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - what
- id: pay
  source: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  file: ETFloft.sol
  line: 192
  has: TransferHelper.safeTransfer(ETFtoken, msg.sender, amount);
  says: a valid claim pays ETF from the contract's balance to the caller
  for:
  - what
  - whose
- id: recycle
  source: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  file: ETFloft.sol
  lines:
  - 177
  - 179
  has: function recycleETF(address to, uint256 amount) public onlyOwner{
  says: the owner can transfer any amount of ETF out of the contract
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: constant
  bytecode: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  has: 7209595ee9616b3efc1a31c3826c7ddc82e8db2e
  says: the signer address is pushed as a constant (PUSH19) in the runtime code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  fn: owner()(address)
  is: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
  is: 33
  says: the owner account has sent 33 transactions, so it is live
  for:
  - action
  - evidence-2
- id: signercode
  code: '0x0009595ee9616b3efc1a31c3826c7ddc82e8db2e'
  is: empty
  says: the signer account has no code at the block, so its signatures count today
  for:
  - action
- id: signernonce
  nonce: '0x0009595ee9616b3efc1a31c3826c7ddc82e8db2e'
  is: 0
  says: the signer account has never sent a transaction; it signs off chain and is presumed live
  for:
  - action
- id: tokenaddr
  call: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  fn: ETFtoken()(address)
  is: '0x9e101c3a19e38a02b3c2fcf0d2be4ce62c846488'
  says: the token the contract pays out
  for:
  - what
- id: tokenname
  call: '0x9e101c3a19e38a02b3c2fcf0d2be4ce62c846488'
  fn: name()(string)
  is: EtherFree
  says: the token is named EtherFree
  for:
  - what
- id: bal
  call: '0x9e101c3a19e38a02b3c2fcf0d2be4ce62c846488'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  is: '96960000000000000000000'
  says: the contract holds 96,960 ETF
  for:
  - evidence-2
- id: who-sends
  source: '0xa507c4b71eff1e0fb1a3519991619def9d7bed9f'
  file: 'ETFloft.sol'
  line: 187
  has: 'abi.encodePacked(prefix, msg.sender, claim2amount)'
  says: 'the claim hash names the caller, so the claimant sends it'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-a507c4b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETFloft (verified): claimETF pays EtherFree tokens only when ecrecover returns the constant 0x0009...dB2e
    (no code, nonce 0), no ERC-1271; the live owner can withdraw the 96,960 ETF held with recycleETF. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17 (a migration notice; not PQ-15, since the owner can already empty the balance). Refuter
    agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ETFloft (verified): claimETF pays EtherFree tokens only when ecrecover returns the constant 0x0009...dB2e (no code, nonce 0), no ERC-1271; the live owner can withdraw the 96,960 ETF held with recyc..."
  claims: "662fa5ec109e3f2fcb7d514b0e04d97b9ef5f0ed0e0104caae3f4fe85e8e475b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimETF binds msg.sender and compares with a constant signer; claimants lose, and only the owner's recycleETF moves the ETF"
  claims: "ca85e271d75999cf030f8a360a113291c50ece5e3e7e5ed615dd257f4ad36f32"
related: []
---

## What happens

This contract pays EtherFree (ETF) tokens to a caller who shows a claim signed by one address fixed in its code. If that signer's account takes real code, every claim fails, and claimants can't make it vouch. The 96,960 ETF held then leave only if the owner moves them.

## Evidence

- [claimETF](https://etherscan.io/address/0xa507c4b71eff1e0fb1a3519991619def9d7bed9f#code) pays out only when the recovered signer equals the address 0x0009595E…dB2e written into the code.
- [recycleETF](https://etherscan.io/address/0xa507c4b71eff1e0fb1a3519991619def9d7bed9f#code) lets the owner, an account without code, withdraw the 96,960 ETF the contract holds.

## Reviewer notes

### Mechanism

claimETF (ETFloft.sol, lines 185-193) requires the hash to be the personal-sign hash of the caller and a cumulative amount, recovers the signature with ecrecover (recover, lines 152-170) and requires the result to equal the constant 0x0009595Ee9616B3EFc1a31C3826c7dDC82E8dB2e (line 188). It then pays the difference to the amount already claimed in ETF (line 192). The signer is a literal in the code; no function stores or replaces it, and the contract is not a proxy. Under EIP-8151 ecrecover returns nothing once that signer account has real code, so every claim reverts. recycleETF (lines 177-179) lets the owner transfer any amount of ETF out; the owner at the block is 0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d, an account without code that has sent 33 transactions. The signer account has no code and has sent no transaction at the block, so it signs off chain and is presumed live. The claimant sends claimETF and the contract never calls the signer, so its code cannot run first and vouch: third-party. The owner's recycleETF still moves the ETF, so impact stays liveness.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: recover (lines 152-170) calls only ecrecover, and claimETF has no other branch (lines 185-193).
- Ruled out: a signature-rechecked finding: what users did to earn a claim is not shown, and the owner can already withdraw the whole ETF balance with recycleETF without the signer migrating, so migrating adds nothing to what claim holders rely on.
- Ruled out: a gas fault: ecrecover is called through Solidity's built-in, which forwards all gas.
- Ruled out: the signed path being closed: the signer key is unset nowhere (it is a constant), its account has no code, and the contract holds 96,960 ETF, so claims can still be paid today. Recent use of claimETF was not read (no log range wide enough is allowed), so the card says nothing about activity.
- Ruled out: a team name: neither the source nor the token names a team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: claimants lose and cannot make the key vouch, and no direct call replaces it.
