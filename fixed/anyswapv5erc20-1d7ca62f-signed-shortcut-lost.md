---
id: anyswapv5erc20-1d7ca62f-signed-shortcut-lost
format: 2
title: START permit and transferWithPermit stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed paths; approve and transfer stay
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  name: AnyswapV5ERC20
  code: verified
  code_url: https://etherscan.io/address/0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1#code
  copies: 136
  family: 2a50f3ee8b70086917b9e445154ef075
  upgradeable: 'no'
  admin: '0xb16e3336699a636dd6c8246a3a12b813bfa0a3ad'
value:
  usd: 4590
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve or transfer directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: permit-req
  source: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  file: AnyswapV5ERC20.sol
  line: 473
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: twp-req
  source: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  file: AnyswapV5ERC20.sol
  line: 492
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires the signature to recover the target named in the call
  for:
  - evidence-1
  - what
- id: verify712
  source: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  file: AnyswapV5ERC20.sol
  lines:
  - 512
  - 513
  has: return (signer != address(0) && signer == target);
  says: the typed-data check recovers with ecrecover and requires a non-zero signer equal to the target
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-personal
  source: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  file: AnyswapV5ERC20.sol
  lines:
  - 518
  - 519
  has: return (signer != address(0) && signer == target);
  says: the personal-sign check also recovers with ecrecover and requires the target
  for:
  - justification
- id: approve-direct
  source: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  file: AnyswapV5ERC20.sol
  lines:
  - 431
  - 433
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  file: AnyswapV5ERC20.sol
  lines:
  - 533
  - 540
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  fn: symbol()(string)
  is: START
  says: the token's symbol at the block
  for:
  - what
- id: supply
  call: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  fn: totalSupply()(uint256)
  is: '42540187534332491964614'
  says: 42,540.19 START are outstanding at the block
  for:
  - what
- id: supply-old
  call: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  fn: totalSupply()(uint256)
  is: '42540187534332491964614'
  at: 20000000
  says: the same supply at block 20,000,000
  for:
  - what
- id: no-1271
  bytecode: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit require ecrecover == target (AnyswapV5ERC20.sol:473,492,512,518); no ERC-1271; approve/transfer stay direct, matching PQ-19."
  claims: "6cf7cf8c676533f3b632f79aa2ac6c178fa24b6a822e1ad9e35afa3d2b37a7db"
related: []
---

## What happens

This START token has a supply that has not moved since block 20,000,000. permit and transferWithPermit accept only an ECDSA signature of the named holder, no ERC-1271. A holder whose account takes real code loses them; approve and transfer stay open.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x1d7ca62f6af49ec66f6680b8606e634e55ef22c1#code) require ecrecover to return the named holder; approve and transfer act for the caller unsigned.

## Reviewer notes

### Mechanism

permit (lines 461-478) and transferWithPermit (480-504) require verifyEIP712 or verifyPersonalSign (506-520): each calls ecrecover and requires a non-zero result equal to the target named in the call, then sets the allowance or moves the target's balance. Under EIP-8151 both revert for a target whose account has real code; an EIP-7702 delegation still recovers. approve (431-437) and transfer (533-543) act for msg.sender with no signature. Same code as the anySCLP card's token, a different deployment: here the name is BSCstarter, there is no underlying token and the supply is 42,540 START.

### Checks

- Header facts: this address alone, at block 26,438,999; 136 addresses run this code.
- Ruled out: an ERC-1271 path: both checks call only ecrecover; neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: Solidity ecrecover forwards all gas.
- Ruled out: a proxy or upgrade: none read; not upgradeable.
- Ruled out: a vault (mpc) with code: the vault 0xb16e3336... is an account with no code at the block (key holder), and it holds none of the supply; who holds the supply needs logs and is not stated.
- Ruled out: the other copies of this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
