---
id: anyswapv6erc20-8d1e50bc-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed approvals and transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and transfer stay open by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  name: AnyswapV6ERC20
  code: verified
  code_url: https://etherscan.io/address/0x8d1e50bc4f5399f6012fd24a768a67f30630330a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbe8b19e417aa7715fdc0f82ac6252e39f3e1eae1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to use approve and transfer directly instead of signed permits.
evidence_level: source
checks:
- id: ecdsa-712
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 469
  has: address signer = ecrecover(hash, v, r, s);
  says: verifyEIP712 recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-personal
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 479
  has: address signer = ecrecover(hash, v, r, s);
  says: verifyPersonalSign recovers the signer with ecrecover
  for:
  - what
- id: match-target
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 470
  has: return (signer != address(0) && signer == target);
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-verify
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 430
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires one of the two ECDSA checks
  for:
  - action
  - evidence-1
  - what
- id: twp-verify
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 449
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires one of the two ECDSA checks
  for:
  - evidence-1
  - what
- id: permit-sets
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 433
  has: allowance[target][spender] = value;
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: twp-moves
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 456
  has: balanceOf[target] = balance - value;
  says: a valid transferWithPermit moves the holder's tokens
  for:
  - what
- id: deadline
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 419
  has: 'require(block.timestamp <= deadline, "AnyswapV3ERC20: Expired permit");'
  says: permit's first guard is the signer's own deadline
  for:
  - what
- id: approve-direct
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 390
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  file: AnyswapV6ERC20.sol
  line: 494
  has: balanceOf[msg.sender] = balance - value;
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  is: contract
  says: the token's code is in place at the block
  for:
  - what
- id: no-1271
  bytecode: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  has: 20c13b0b
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x8d1e50bc4f5399f6012fd24a768a67f30630330a'
  fn: totalSupply()(uint256)
  is: '6156671090000000000000000'
  says: totalSupply is non-zero at the block, so holders exist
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
- who: r-8d1e50bc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this AnyswapV6ERC20 token''s permit and
    transferWithPermit check ECDSA only against the named holder; approve and transfer do the same directly. Live:
    no pause, with tokens in supply. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithPermit need ecrecover == target (lines 430, 449, 469-470, 479-480), no ERC-1271; approve/transfer act for msg.sender (390, 494); no guard but deadline; supply non-zero"
  claims: "9833816acf0e89678efa21036587d578d6144564457708cc9fa41a8f6d545a55"
related: []
---

## What happens

This token lets a holder approve a spender or send tokens by an ECDSA-signed message, besides direct calls. A holder whose account takes real code can no longer use the signed messages; an EIP-7702 delegation keeps working. Nothing pauses the signed functions, and tokens are in circulation.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x8d1e50bc4f5399f6012fd24a768a67f30630330a#code) accept a signature only if it recovers to the holder; no ERC-1271 check.
- [approve and transfer](https://etherscan.io/address/0x8d1e50bc4f5399f6012fd24a768a67f30630330a#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 418-435) and transferWithPermit (lines 437-461) check only the deadline (lines 419, 438), build a hash with the holder's nonce, and require verifyEIP712 or verifyPersonalSign (lines 430, 449). Both recover with ecrecover (lines 469, 479) and require a non-zero result equal to the named holder (lines 470, 480); then permit sets the allowance (line 433) and transferWithPermit moves the balance (lines 456-457). approve (line 390) and transfer (line 494) do the same acts for msg.sender with no signature. The signature is checked when the permit is used, so a permit signed before migrating also fails after it. Supply comes from minters (mint, Swapin: lines 230-242) and from deposits of the underlying token (lines 307-323); the vault returned by mpc() adds minters (setMinter, applyMinter: lines 201-211). At the block totalSupply() is 6156671090000000000000000, so holders exist and the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature, and the runtime code has neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a pause or flag on the signed path: permit and transferWithPermit read only the deadline, the nonce and (for transfers) the balance; tradingOpen (line 578) is never read.
- Ruled out: a proxy: the contract sets everything in its constructor (lines 266-294) and has no upgrade function.
- Ruled out: a gas amount fixed in the code: ecrecover is called through Solidity with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
