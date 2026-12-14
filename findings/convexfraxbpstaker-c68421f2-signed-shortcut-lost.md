---
id: convexfraxbpstaker-c68421f2-signed-shortcut-lost
format: 2
title: Angle staker token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc68421f20bf6f0eb475f00b9c5484f7d0ac0331e'
  name: ConvexFRAXBPStaker
  project: angle
  code: verified
  code_url: https://etherscan.io/address/0x1be3026fb5d9574bd839dc2c933c81002f957e99#code
  proxy_of: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd9f1a8e00b0eebedddd9afeab55019d55fcec017'
value:
  usd: 100
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only guards before the signature are the deadline and the holder's nonce; no pause or role
  for:
  - what
- id: recover
  source: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  file: contracts/staker/BorrowStaker.sol
  lines:
  - 99
  - 102
  has: asset().safeTransferFrom(msg.sender, address(this), amount);
  says: the token is minted against the depositor's own asset, so balances are users' funds
  for:
  - whose
- id: author
  source: '0x1be3026fb5d9574bd839dc2c933c81002f957e99'
  file: contracts/staker/BorrowStaker.sol
  line: 41
  has: /// @author Angle Labs, Inc.
  says: the verified source names Angle Labs as its author
  for:
  - project
  - what
- id: symbol
  call: '0xc68421f20bf6f0eb475f00b9c5484f7d0ac0331e'
  fn: symbol()(string)
  is: agstk-crvFRAX
  says: the proxy is initialized as the agstk-crvFRAX token
  for:
  - what
- id: supply
  call: '0xc68421f20bf6f0eb475f00b9c5484f7d0ac0331e'
  fn: totalSupply()(uint256)
  is: '9989887310616727511'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c68421f2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19; permit live beside approve at the proxy users call; project
    angle from the verified author line.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:65-73) gates only on deadline and nonce, recovers via ECDSA, no 1271; approve (ERC20Upgradeable.sol:141) stays as direct path"
  claims: "baa9d5c50dc4330b6bc90560e307515efa1ef07675cce59cfd2c933acf7b9fed"
related: []
---

## What happens

This Angle staker token (agstk-crvFRAX) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Permit is live: it has no pause, only the signer's deadline and nonce. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1be3026fb5d9574bd839dc2c933c81002f957e99#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1be3026fb5d9574bd839dc2c933c81002f957e99#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to ConvexFRAXBPStaker, which inherits BorrowStaker and ERC20PermitUpgradeable. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline (line 65), uses the holder's nonce, builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71) and requires it to equal the holder (line 72) before setting the allowance. No pause, flag or role gates it. approve (ERC20Upgradeable.sol, lines 141-145) and increaseAllowance set the caller's own allowance directly. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. withdraw(amount, from, to) by a third party relies on that allowance, which the holder can still set directly. deposit (BorrowStaker.sol lines 99-105) mints the token for the caller's own Curve FRAX/USDC LP tokens, so balances are users' funds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no other function in the verified source recovers a signature.
- Ruled out: a fixed gas amount for the recovery: the library calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: this address is the proxy users call; it is initialized (symbol agstk-crvFRAX) and has a nonzero supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
