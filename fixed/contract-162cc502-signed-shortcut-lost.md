---
id: contract-162cc502-signed-shortcut-lost
format: 2
title: LP holders of this WETH/SPX pair whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  code: bytecode
  code_url: https://etherscan.io/address/0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb#code
  copies: 6
  family: 3bcd5965ad385d5bd0debdb27da970b6
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Tell LP holders whose accounts will take real code to approve spenders by a direct call, not by a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: name()(string)
  args: []
  is: Protocol8
  says: the pair's name is Protocol8 on chain
  for:
  - what
- id: t0
  call: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: token0()(address)
  args: []
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token0 is WETH
  for:
  - what
- id: t1
  call: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: token1()(address)
  args: []
  is: '0xe0f63a424a4439cbe457d80e4f4b51ad25b2c56c'
  says: token1 is the pair's second token
  for:
  - what
- id: reserves
  call: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: getReserves()(uint112,uint112,uint32)
  args: []
  is:
  - '675306440765133'
  - '443032272'
  - '1794924587'
  says: the pair holds reserves of both tokens at the block
  for:
  - what
  - whose
- id: supply
  call: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: totalSupply()(uint256)
  args: []
  is: '544995412824'
  says: LP tokens exist at the block
  for:
  - whose
- id: burned
  call: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: only the 1,000-unit minimum liquidity sits at the zero address; the rest of the LP supply belongs to holders
  for:
  - whose
- id: permit-sel
  selector: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - evidence-2
- id: approve
  call: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any account can call approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ecdsa
  bytecode: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  has: 5afa15801561169b573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906116d15750886001600160a01b0316816001600160a01b031614
  says: permit calls the precompile with all remaining gas and requires the recovered address to be non-zero and
    equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: sig-err
  bytecode: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  has: 50726f746f636f6c383a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text Protocol8: INVALID_SIGNATURE of permit''s recovered-owner check'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-162cc502, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Protocol8 WETH pair, unverified Uniswap V2 style: permit requires the ecrecover signer to equal
    the owner, no ERC-1271; approve stays direct; LP supply outstanding. LOW to INFORMATIONAL signed-shortcut notice
    (PQ-19), candidate (bytecode). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the recovered signer to equal the owner, else INVALID_SIGNATURE (permit-ecdsa, sig-err); approve is direct (approve)"
  claims: "5d8ddfad5476f813bab5cfa69ae0c0ad4fee02ce6d52f07ab23c638690540b1e"
related: []
---

## What happens

This unverified Uniswap V2-style pair, named Protocol8, holds WETH and a second token and lets LP holders approve by a signed permit. A holder whose account takes real code loses that path; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb#code) has permit, which requires the recovered signer to equal the owner, else Protocol8: INVALID_SIGNATURE.
- [The pair](https://etherscan.io/address/0x162cc5020b9843d4c603c12f5bbcb9f45f0a8acb) has approve, which any holder calls directly with no signature.

## Reviewer notes

### Mechanism

The code is a Uniswap V2 pair fork (revert texts prefixed Protocol8, factory 0x5ea229ddbfc871864af4e4acbeeca1826a6bfd91, token0 WETH, token1 0xe0f63a424a4439cbe457d80e4f4b51ad25b2c56c). permit (d505accf) builds the EIP-712 digest with the standard permit typehash, calls the ecrecover precompile forwarding all remaining gas (GAS, STATICCALL), and requires the recovered address to be non-zero and equal to the owner argument, else it reverts with Protocol8: INVALID_SIGNATURE; it then sets the allowance. No ERC-1271 path exists: neither isValidSignature selector is in the code. approve (095ea7b3) sets the same allowance from the caller with no signature. Under EIP-8151 an owner whose account has real code recovers nothing, so permit fails for it while approve remains; an EIP-7702 delegation still recovers. The pair has no pause or admin on permit; the only guard besides the signature is the deadline and the nonce, so the signed path is live at the block. LP supply is 544,995,412,824 units, of which 1,000 sit at the zero address (the locked minimum liquidity), so other accounts hold LP tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a fixed gas amount for ecrecover: the call forwards GAS, no constant (permit-ecdsa).
- Ruled out: an ERC-1271 path: neither 1626ba7e nor 20c13b0b is in the code (no-1271, no-1271-legacy).
- Ruled out: verified source: Sourcify and Blockscout had no verified source for this address on 2026-12-10, so the card rests on bytecode.
- Ruled out: a replay or recoveries: the dossier lists none; the five other addresses with this code are separate rows and not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
