---
id: borrowable-52bc3aa9-signed-shortcut-lost
format: 2
title: Pool token holders moving to real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct approve and borrowApprove still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  name: Borrowable
  code: verified
  code_url: https://etherscan.io/address/0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d#code
  copies: 2
  family: ae0839e7adaa642f5dfa55a9828e79de
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who move their accounts to real code to use approve and borrowApprove directly instead of signed
  permits.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  file: contracts/TarotERC20.sol
  lines:
  - 137
  - 141
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover and must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  file: contracts/TarotERC20.sol
  lines:
  - 148
  - 168
  has: _approve(owner, spender, value);
  says: permit sets the owner's token allowance after the signature check
  for:
  - evidence-1
  - what
- id: borrow-permit
  source: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  file: contracts/BAllowance.sol
  lines:
  - 46
  - 66
  has: _borrowApprove(owner, spender, value);
  says: borrowPermit sets the owner's borrow allowance after the same signature check
  for:
  - evidence-1
  - what
- id: approve
  source: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  file: contracts/TarotERC20.sol
  lines:
  - 84
  - 87
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's token allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: borrow-approve
  source: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  file: contracts/BAllowance.sol
  lines:
  - 22
  - 28
  has: _borrowApprove(msg.sender, spender, value);
  says: borrowApprove sets the caller's borrow allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  file: contracts/PoolToken.sol
  lines:
  - 52
  - 70
  has: _mint(minter, mintTokens);
  says: depositors receive pool tokens for the underlying they put in
  for:
  - whose
- id: redeem
  source: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  file: contracts/PoolToken.sol
  lines:
  - 73
  - 87
  has: _safeTransfer(redeemer, redeemAmount);
  says: pool tokens are redeemed for the underlying, so what the pool holds is its depositors'
  for:
  - whose
- id: no-1271
  selector: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - notes
- id: borrow-permit-sel
  selector: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: borrowPermit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has borrowPermit
  for:
  - notes
- id: full-gas
  bytecode: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  has: 855afa158015
  says: the recovery's STATICCALL at 0x2f98 forwards all remaining gas (DUP6 GAS STATICCALL)
  for:
  - notes
- id: factory
  call: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: factory()(address)
  is: '0x4b6dae049a35196a773028b2e835cccce9dd4723'
  says: the factory that initialized the pool (zero means never initialized)
  for:
  - what
- id: underlying
  call: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the token the pool lends
  for:
  - what
- id: supply
  call: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: totalSupply()(uint256)
  is: '6786'
  says: the pool token's supply is 6,786 units
  for:
  - whose
- id: zero-holder
  call: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 units, the 1,000-unit minimum, sit at the zero address; the other 5,786 belong to holders
  for:
  - whose
- id: borrows
  call: '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  fn: totalBorrows()(uint112)
  is: '0'
  says: nothing is lent out
  for:
  - what
- id: cash
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d'
  is: '6795'
  says: the pool holds 6,795 units (0.006795 USDC) of its underlying
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52bc3aa9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Lending-pool token (verified Borrowable; no team named): borrowPermit too, beside borrowApprove; supply
    beyond the minimum, so whose users. Refuter agreed. Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/borrowPermit need ecrecover == owner (TarotERC20.sol 137-141, no 1271); approve and borrowApprove set the same allowances for msg.sender (TarotERC20.sol 84, BAllowance.sol 22)"
  claims: "3bef4467ca94b3eecafdbffe6ecd4538a03e9ad74100cc1ab1ab25c9c68e24df"
related: []
---

## What happens

Holders of this USDC lending pool's token can approve spending or borrowing by ECDSA-signed permit or by direct call. Holders whose accounts take real code lose the permits; direct calls and EIP-7702 delegations still work. It holds 0.006795 USDC and lends nothing.

## Evidence

- [permit and borrowPermit](https://etherscan.io/address/0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d#code) accept a signature only if ecrecover returns the owner named in the call.
- [approve and borrowApprove](https://etherscan.io/address/0x52bc3aa9d3b1b778c5efcad9c6a21ab19667199d#code) set the same allowances for the caller with no signature.

## Reviewer notes

### Mechanism

permit (TarotERC20.sol 148-168) and borrowPermit (BAllowance.sol 46-66) both call _checkSignature (TarotERC20.sol 109-142), which builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires a non-zero result equal to the owner named in the call; then the allowance (allowance or borrowAllowance) is set for that owner. approve (84-87) and borrowApprove (BAllowance.sol 22-28) set the same mappings for msg.sender with no signature. _checkBorrowAllowance (BAllowance.sol 30-40) lets a borrower borrow for itself with no allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert with INVALID_SIGNATURE; the direct calls stay open to it. The precompile is called with all remaining gas (GAS STATICCALL), so nothing fails with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _checkSignature has none (TarotERC20.sol 137-141) and the code holds no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the ecrecover call at 0x2f98 is GAS STATICCALL, all remaining gas forwarded.
- Ruled out: a signature held and rechecked later: a permit is checked and spent in the same call that sets the allowance; nobody holds it afterwards.
- Ruled out: an owner sweep of the underlying: Borrowable has no admin function that moves tokens out; skim sends only the excess over totalBalance, to any caller, by design.
- Ruled out: an uninitialized template: factory is set to 0x4b6dae049a35196a773028b2e835cccce9dd4723 and underlying to USDC; of 6,786 pool token units, 1,000 are the minimum at the zero address and 5,786 sit with other holders (not identified). The one other address with this code is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
