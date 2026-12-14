---
id: contract-8e23f55e-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit here
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  code: bytecode
  code_url: https://etherscan.io/address/0x8e23f55e54a49ccdb4c1215beec54759580299c4#code
  copies: 4
  family: ea6ae617faf14d0722f538e00982f238
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve from the holder's own account instead of signing a permit once that account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: name()(string)
  is: Uniswap V2
  says: the contract names itself Uniswap V2
  for:
  - what
- id: token0
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: its token0 is WETH
  for:
  - what
- id: token1
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: its token1 is USDT
  for:
  - what
- id: getpair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852'
  says: Uniswap V2's factory lists another address as the WETH/USDT pair
  for:
  - what
- id: permit-ok
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b6d4ca7b903cc394bca4b6903303e602f2097925494e272ea939577d0b234bea97749a8f75b75251941b8d48cc3829847a8d16270322f1e53fde7d554df2d4a19'
  is: 0x
  says: a permit signed with ECDSA by the owner it names succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b6d4ca7b903cc394bca4b6903303e602f2097925494e272ea939577d0b234bea97749a8f75b75251941b8d48cc3829847a8d16270322f1e53fde7d554df2d4a19'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature over a changed value recovers another address and is refused
  for:
  - evidence-1
  - what
- id: sig-msg
  bytecode: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: the code carries the invalid-signature revert of the recovery check
  for:
  - what
- id: no-1271
  selector: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-2
- id: approve-code
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: approve succeeds when called from an account with real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the account approve was called from holds real code
  for:
  - evidence-2
  - what
- id: supply
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 pool tokens exist
  for:
  - what
- id: zero-bal
  call: '0x8e23f55e54a49ccdb4c1215beec54759580299c4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all of them sit at the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8e23f55e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the supply is 1,000 base units of an 18-decimal token (0.000000000000001 UNI-V2), not
    1,000 pool tokens; the card should say a dust supply of 1,000 base units sits at the zero address (the card
    was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified pool posing as Uniswap V2''s WETH/USDT pair: permit accepts only ECDSA, no ERC-1271; a
    holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. The
    refuter''s objection was applied: the supply is a dust 1,000 base units (18 decimals), all at the zero address.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad show the ECDSA-only permit live at the block, no ERC-1271 selector in code, and approve-code shows approve works from a code account"
  claims: "64a877f4e7896a9d19662b5e7ca509b7d692a0c3299cb3ee2d769647c77a88f3"
related: []
---

## What happens

It poses as Uniswap V2's WETH/USDT pair; Uniswap's factory lists another. Its permit takes only the holder's ECDSA signature and works at the block; a holder whose account takes real code loses it. Its whole supply, a dust 1,000 base units, sits at the zero address; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x8e23f55e54a49ccdb4c1215beec54759580299c4#code) accepts a valid ECDSA permit at the block and rejects a changed one with "UniswapV2: INVALID_SIGNATURE".
- The [code](https://etherscan.io/address/0x8e23f55e54a49ccdb4c1215beec54759580299c4#code) has no ERC-1271 call, and approve works when called from an account with real code.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) builds the EIP-712 digest from the stored domain separator and the owner's nonce, recovers the signer with ecrecover, and reverts with UniswapV2: INVALID_SIGNATURE unless the recovered address equals the owner argument; it then sets the allowance. A permit signed by a known test key for spender 0xdead succeeds at the block; the same signature with a changed value reverts. approve sets the caller's own allowance with no signature, and succeeds when called from WETH's address, which holds real code. totalSupply is 1,000 and balanceOf(zero address) is 1,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: that the path is paused: a valid permit succeeds at the block.

### Questions

- The code is unverified. Can anyone other than its operator mint new pool tokens through mint(address), so that holders could exist later? The decompiled mint path is unclear.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
