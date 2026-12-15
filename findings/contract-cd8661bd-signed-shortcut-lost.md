---
id: contract-cd8661bd-signed-shortcut-lost
format: 2
title: WETH-KSX pool shares lose permit for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; direct approve stays open and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd8661bd750ddeb38524390c91ea8a88f6f62337#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: token0
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is 0xc02a...6cc2
  for:
  - what
- id: token1
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  fn: token1()(address)
  is: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  says: the pool's second token is 0x51d7...c11f
  for:
  - what
- id: sym-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the first token's symbol is WETH
  for:
  - what
- id: sym-ksx
  call: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  fn: symbol()(string)
  is: KSX
  says: the second token's symbol is KSX
  for:
  - what
- id: permit-ok
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c474e1e6a9035aa2acf9c9c25b9b69f0dc48492dddd757af6bea99c7d2eb7b8d36bbe262c093751b4d899eaa676070370bd7ce5192209f56356cac91824d91576'
  is: 0x
  says: permit succeeds with an ECDSA signature by the owner it names (a test key, nonce 0, the stored domain separator)
  for:
  - action
  - evidence-1
  - what
- id: permit-wrong
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c474e1e6a9035aa2acf9c9c25b9b69f0dc48492dddd757af6bea99c7d2eb7b8d36bbe262c093751b4d899eaa676070370bd7ce5192209f56356cac91824d91576'
  reverts_with: INVALID_SIGNATURE
  says: 'the same signature with another owner reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  has: 60015afa
  says: the code calls address 1 (ecrecover) with a staticcall that forwards all remaining gas
  for:
  - justification
  - what
- id: no1271
  selector: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - what
- id: approve-direct
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x000000000000000000000000000000000000beef'
  is: true
  says: a holder can approve a spender by calling approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 pool shares exist
  for:
  - evidence-2
  - what
- id: bal0
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 shares are held by the zero address
  for:
  - evidence-2
  - what
- id: mint-empty
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  data: '0x6a627842000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: INSUFFICIENT_LIQUIDITY_MINTED
  says: mint without new deposits reverts on the amount, not on who calls
  for:
  - what
- id: mint-open
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  data: '0x6a627842000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xcd8661bd750ddeb38524390c91ea8a88f6f62337':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x6941602700000000000000000000000000010000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000007d0'
  says: with the stored reserves lowered so the held tokens count as a deposit, mint by an arbitrary caller issues
    2,000 shares
  for:
  - what
- id: factory
  call: '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  fn: factory()(address)
  is: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  says: the contract reports 0x5c69...aa6f as its factory
  for:
  - notes
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  is: '0xb9e1e7a38eddc0e3fd6aef46fcaf7d38544761c7'
  says: that factory lists another address for these two tokens
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  is: 3
  says: it holds 3 wei of WETH
  for:
  - notes
- id: ksx-bal
  call: '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd8661bd750ddeb38524390c91ea8a88f6f62337'
  is: 420182
  says: it holds 420,182 base units of KSX
  for:
  - notes
- id: deposit-mint
  call: '0x000000000000000000000000000000000000beef'
  data: '0x00000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x608060405234801561000f575f5ffd5b505f3660605f73cd8661bd750ddeb38524390c91ea8a88f6f62337905073c02aaa39b223fe8d0a0e5c4f27ead9083c756cc273ffffffffffffffffffffffffffffffffffffffff1663a9059cbb82610bb86040518363ffffffff1660e01b815260040161007d929190610282565b6020604051808303815f875af1158015610099573d5f5f3e3d5ffd5b505050506040513d601f19601f820116820180604052508101906100bd91906102e2565b507351d7cb4104991fb7b50dc450fd0dd5096f8fc11f73ffffffffffffffffffffffffffffffffffffffff1663a9059cbb8263190b77f06040518363ffffffff1660e01b8152600401610111929190610346565b6020604051808303815f875af115801561012d573d5f5f3e3d5ffd5b505050506040513d601f19601f8201168201806040525081019061015191906102e2565b508073ffffffffffffffffffffffffffffffffffffffff16636a627842306040518263ffffffff1660e01b815260040161018b919061036d565b6020604051808303815f875af11580156101a7573d5f5f3e3d5ffd5b505050506040513d601f19601f820116820180604052508101906101cb91906103b0565b6040516020016101db91906103ea565b604051602081830303815290604052915050915050805190602001f35b5f73ffffffffffffffffffffffffffffffffffffffff82169050919050565b5f610221826101f8565b9050919050565b61023181610217565b82525050565b5f819050919050565b5f819050919050565b5f819050919050565b5f61026c61026761026284610237565b610249565b610240565b9050919050565b61027c81610252565b82525050565b5f6040820190506102955f830185610228565b6102a26020830184610273565b9392505050565b5f5ffd5b5f8115159050919050565b6102c1816102ad565b81146102cb575f5ffd5b50565b5f815190506102dc816102b8565b92915050565b5f602082840312156102f7576102f66102a9565b5b5f610304848285016102ce565b91505092915050565b5f819050919050565b5f61033061032b6103268461030d565b610249565b610240565b9050919050565b61034081610316565b82525050565b5f6040820190506103595f830185610228565b6103666020830184610337565b9392505050565b5f6020820190506103805f830184610228565b92915050565b61038f81610240565b8114610399575f5ffd5b50565b5f815190506103aa81610386565b92915050565b5f602082840312156103c5576103c46102a9565b5b5f6103d28482850161039c565b91505092915050565b6103e481610240565b82525050565b5f6020820190506103fd5f8301846103db565b9291505056fea26469706673582212200da7d09863545e9b5038c0d8464fd9c979bde27c1f54987d46f22a05341be34b64736f6c63430008230033'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0x2adece3ca4b697f84ffc288ceac1e38d78879787b6b486e335ee5f156ec60c4a': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
    '0x51d7cb4104991fb7b50dc450fd0dd5096f8fc11f':
      stateDiff:
        '0xf795696b84ec505a06e455ed35745d482b1c95debff7502f2dfa10a8a8820138': '0x000000000000000000000000000000000000000000000000000000ffffffffff'
  is: '0x00000000000000000000000000000000000000000000000000000000000f4240'
  says: an account funded with WETH and KSX transfers both to the pair and mints 1,000,000 shares
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd8661bd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees; its deposit-and-mint call check now backs the reopen claim. ECDSA-only permit, dormant
    path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-wrong show ECDSA owner check, no1271 both selectors absent, approve-direct keeps the act; dormant state backed by supply, bal0 and deposit-mint"
  claims: "fac848db55db560e1d28aedb59b50d71d49d47f2ff328125f7b3d507a100990a"
related: []
---

## What happens

This WETH-KSX pool's share token takes approvals by direct call or by ECDSA permit, with no ERC-1271 check. Holders whose accounts take real code lose permit; an EIP-7702 delegation keeps it. Dormant: all 1,000 shares sit at the zero address; anyone depositing both tokens can mint more.

## Evidence

- [permit](https://etherscan.io/address/0xcd8661bd750ddeb38524390c91ea8a88f6f62337#code) accepts the named owner's ECDSA signature, rejects others, and the code has no ERC-1271 selector.
- [Shares](https://etherscan.io/address/0xcd8661bd750ddeb38524390c91ea8a88f6f62337#code): the total supply is 1,000, all held by the zero address, so no holder can sign a permit today.

## Reviewer notes

### Mechanism

permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest over the stored domain separator and the owner's nonce, recovers the signer through a staticcall to address 1 that forwards all remaining gas, and reverts with INVALID_SIGNATURE unless the recovered address is the owner. A permit signed by a test key for its own address succeeds at the block; the same signature with another owner reverts. approve sets the caller's allowance without a signature. The total supply of 1,000 is all at the zero address; mint pays new shares to any caller's chosen address once both tokens are deposited above the reserves.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the recovery's staticcall to address 1 forwards all gas.
- Ruled out: a path closed for good: mint answers any caller with new shares when deposits exceed the reserves, so permit can become usable again.
- Ruled out: the factory() this contract reports does not list it: its getPair for these two tokens returns another address.
- Ruled out: holdings at the block: no ETH, 3 wei of WETH and 420,182 base units of KSX; the tool values them at 0 USD.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
