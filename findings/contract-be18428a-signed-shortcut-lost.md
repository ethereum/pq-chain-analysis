---
id: contract-be18428a-signed-shortcut-lost
format: 2
title: RYZRSwap LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed permit; approve keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe18428a15f95cff7b5dd2a75e259e2101c18061#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call from any holding account that takes real code; its signed permits
  stop working.
evidence_level: bytecode
checks:
- id: name
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: name()(string)
  is: RYZRSwap-LP
  says: the contract names itself RYZRSwap-LP
  for:
  - what
- id: t0
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: token0()(address)
  is: '0x5a9f325209743b6ff75d2e9545d84929e50e8ac6'
  says: the pair's first token is 0x5a9f…8ac6
  for:
  - notes
- id: t0sym
  call: '0x5a9f325209743b6ff75d2e9545d84929e50e8ac6'
  fn: symbol()(string)
  is: RYZR
  says: the first token's symbol is RYZR
  for:
  - notes
- id: t1
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pair's second token is WETH
  for:
  - notes
- id: sel-permit
  selector: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the LP token has an EIP-2612 permit
  for:
  - what
- id: sel-approve
  selector: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: approve(address,uint256)
  says: the LP token has approve
  for:
  - what
- id: permit-body
  bytecode: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  has: 5b428410156113735760405162461bcd60e51b8152602060048201526024808201527f52595a52537761703a2054494d455354414d505f444541444c494e455f4558506044820152631254915160e21b606482015260840161060c565b6001600160a01b038716600090815260036020526040812080547f344e0b6beeffea8ac2f1b7682889ec03a3c2ed81fdb4ec34e643b98ed91df49a917f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9918b918b918b91876113e183612f4f565b909155506040805160208101969096526001600160a01b0394851690860152929091166060840152608083015260a082015260c0810187905260e0016040516020818303038152906040528051906020012060405160200161145a92919061190160f01b81526002810192909252602282015260420190565b6040516020818303038152906040528051906020012090506000611480828686866129bd565b90506001600160a01b038116158015906114ab5750886001600160a01b0316816001600160a01b0316145b6114f75760405162461bcd60e51b815260206004820152601f60248201527f52595a52537761703a205349474e41545552455f49535f494e5656414c494400604482015260640161060c565b611502898989611d9e565b50505050505050505056
  says: 'permit''s whole body: deadline check, nonce increment, digest, recovery, owner match, allowance; no other
    guard'
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer is recovered by a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  has: 6001600160a01b038116158015906114ab5750886001600160a01b0316816001600160a01b0316145b6114f757
  says: permit requires the recovered address to be non-zero and equal to the owner named in the call, else it reverts
    with SIGNATURE_IS_INVALID
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271old
  selector: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  has: 5b600061059f338484611d9e565b
  says: approve calls the internal allowance setter with the caller as owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-approve
  bytecode: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  has: 611502898989611d9e565b
  says: permit ends in the same internal allowance setter, with the owner from the call
  for:
  - evidence-2
- id: nonimpl
  storage: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the address is not an EIP-1967 proxy
  for:
  - notes
- id: supply
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: totalSupply()(uint256)
  is: '3653901661225'
  says: the LP token's total supply in base units
  for:
  - evidence-3
  - what
- id: lp-fee
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3365462e61add570255749537749a37fb9ce856'
  is: '3653901660225'
  says: the fee recipient holds the whole LP supply except 1000 base units
  for:
  - evidence-3
  - what
- id: lp-zero
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the remaining 1000 base units sit at the zero address
  for:
  - evidence-3
  - what
- id: feeto
  call: '0x1b50eb0264dc7e90936e18894f5885381bb7eac3'
  fn: feeTo()(address)
  is: '0xf3365462e61add570255749537749a37fb9ce856'
  says: the pair's factory names 0xf336…e856 its fee recipient
  for:
  - what
- id: factory
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: factory()(address)
  is: '0x1b50eb0264dc7e90936e18894f5885381bb7eac3'
  says: the pair's factory is 0x1b50…eac3
  for:
  - what
- id: fee-code
  code: '0xf3365462e61add570255749537749a37fb9ce856'
  is: empty
  says: 'the fee recipient has no code: it is a key-held account'
  for:
  - evidence-3
  - what
- id: fee-nonce
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: nonces(address)(uint256)
  args:
  - '0xf3365462e61add570255749537749a37fb9ce856'
  is: 0
  says: the fee recipient has never used the permit
  for:
  - notes
- id: r0
  call: '0x5a9f325209743b6ff75d2e9545d84929e50e8ac6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  is: '396539276371'
  says: the pair holds RYZR reserves
  for:
  - notes
- id: r1
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  is: '33869780769282'
  says: the pair holds WETH reserves
  for:
  - notes
- id: selflp
  call: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  is: 0
  says: the pair holds none of its own LP token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  is: 0
  says: the pair holds no ETH
  for:
  - notes
- id: slot9
  storage: '0xbe18428a15f95cff7b5dd2a75e259e2101c18061'
  slot: 9
  is: '0x6337995b00000000000000001ecdec405a020000000000000000005c53952c53'
  says: the packed reserves; the top 32 bits, 0x6337995b, are the last update time 1664588123 (2022-10-01 UTC)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be18428a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit dispatch jumps straight to the checked body (deadline, nonce, ecrecover==owner, no 1271) and approve uses the same setter with msg.sender; path live, LP read"
  claims: "abd60782cddbab677cd9f7f20b7918711581fe0309600b01d81a2cfbb9e06a26"
related: []
---

## What happens

This RYZRSwap pair's LP token lets a holder approve a spender directly or by an ECDSA-only permit, live with only a deadline and a nonce. A holder whose account takes real code loses the permit and keeps approve. Its fee recipient, an account without code, holds all LP tokens but a locked minimum.

## Evidence

- [permit](https://etherscan.io/address/0xbe18428a15f95cff7b5dd2a75e259e2101c18061#code) requires the ecrecover result to equal the owner named in the call; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xbe18428a15f95cff7b5dd2a75e259e2101c18061#code) sets the caller's own allowance through the same internal step that permit uses.
- [The fee recipient](https://etherscan.io/address/0xf3365462e61add570255749537749a37fb9ce856) has no code and holds every LP token except those at the zero address.

## Reviewer notes

### Mechanism

The source is not verified; this reads the runtime bytecode. permit (selector 0xd505accf) checks the deadline, increments nonces[owner], builds the EIP-712 digest, recovers the signer through a staticcall to precompile 1 with all remaining gas, requires the result to be non-zero and equal to the owner argument, and calls the internal allowance setter. approve (0x095ea7b3) calls the same setter with the caller as owner. Nothing else guards permit. The pair's token0 is RYZR and token1 WETH; the factory's fee recipient holds all LP supply except the 1000 base units at the zero address, and has never used the permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a proxy or implementation behind proxies: the EIP-1967 implementation slot is empty and the pair holds its own reserves of RYZR and WETH.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards all remaining gas.
- Ruled out: use: the reserves last changed at 2022-10-01 (packed timestamp in slot 9); the pair holds no ETH and none of its own LP token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
