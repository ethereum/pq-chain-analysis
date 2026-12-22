---
id: contract-965edf99-signed-shortcut-lost
format: 2
title: WPL liquidity-token holders must use approve before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x965edf99db14686656b564dd12343a12e1bec51f'
  code: bytecode
  code_url: https://etherscan.io/address/0x965edf99db14686656b564dd12343a12e1bec51f#code
  copies: 2
  family: 9644487e80861509e53d1470c0cf0689
  upgradeable: 'no'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the LP holder to use approve, not permit, before its account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - justification
  - what
- id: approve-fn
  selector: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: match
  bytecode: '0x965edf99db14686656b564dd12343a12e1bec51f'
  has: 6001600160a01b0381161580159061170d5750886001600160a01b0316816001600160a01b0316145b611757576040805162461bcd60e51b81526020
  says: permit requires the recovered address to be non-zero and equal to the owner argument, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: sigfail
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x5Cc8C164F0cB14bf72E15C8021c27fdEb3313c8a'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Dex: INVALID_SIGNATURE'
  says: a permit with no valid signature for the holder reverts with the signature error
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x965edf99db14686656b564dd12343a12e1bec51f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x965edf99db14686656b564dd12343a12e1bec51f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: symbol
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: symbol()(string)
  is: WPL
  says: the token symbol is WPL
  for:
  - what
- id: token1
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's second token is WETH
  for:
  - what
- id: supply
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: totalSupply()(uint256)
  is: '15811388300840'
  says: the pair has liquidity tokens in circulation
  for:
  - whose
- id: holder-bal
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5Cc8C164F0cB14bf72E15C8021c27fdEb3313c8a'
  is: '15811388299840'
  says: one account holds all liquidity tokens but the 1,000 locked at the zero address
  for:
  - whose
- id: fee-setter
  call: '0x3cec6cf5012db25f2dd0fb57732ad4b03486780a'
  fn: feeToSetter()(address)
  is: '0x5Cc8C164F0cB14bf72E15C8021c27fdEb3313c8a'
  says: the factory that made this pair names the same account its fee setter
  for:
  - whose
- id: no-permits-a
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: nonces(address)(uint256)
  args:
  - '0x5Cc8C164F0cB14bf72E15C8021c27fdEb3313c8a'
  is: '0'
  at: 26338999
  says: the holder's permit nonce is 0 at block 26,338,999
  for:
  - whose
- id: no-permits
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: nonces(address)(uint256)
  args:
  - '0x5Cc8C164F0cB14bf72E15C8021c27fdEb3313c8a'
  is: '0'
  says: the holder's permit nonce is still 0 at the block
  for:
  - whose
- id: token0
  call: '0x965edf99db14686656b564dd12343a12e1bec51f'
  fn: token0()(address)
  is: '0x041B56a53EeaBA4C5490A1d20D00a1E2d076a6f3'
  says: the pair's first token is 0x041B…, not a token named WIZPROTOCOL
  for:
  - what
- id: token0-sym
  call: '0x041b56a53eeaba4c5490a1d20d00a1e2d076a6f3'
  fn: symbol()(string)
  is: UFC
  says: that token is UFC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-965edf99, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the pair''s tokens are UFC (Unicorn Foundation Coin) and WETH; WIZPROTOCOL/WPL
    is only the LP token''s own name, so ''WIZPROTOCOL/WETH pair'' is wrong; say ''the LP token named WIZPROTOCOL
    (WPL) of a UFC/WETH pair'' (the card was edited after this answer)'
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified pair''s liquidity token (WPL, tokens UFC and WETH): permit recovers with ECDSA
    and requires the holder, no ERC-1271 path; approve does the same act by a direct call, so PQ-19, re-rated from
    the old LOW to INFORMATIONAL; a candidate. The refuter objected that the card called it a ''WIZPROTOCOL/WETH''
    pair when the pair''s tokens are UFC and WETH (WIZPROTOCOL is only the LP token''s name): the reader fixed the
    title and What happens with the refuter''s checks. Copy 0xb9fd7a2fcce688318fb988babb8e55684aa7046c (same code,
    in use) is listed on the task.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered==owner (bytecode match, sigfail reverts Dex: INVALID_SIGNATURE), no 1271 selectors, approve (0x095ea7b3) is a direct twin; no other card for this address."
  claims: "11058698be9cc72fa4d1b231bb757f789a167ea1143911046787df767bf98b08"
related: []
---

## What happens

This UFC/WETH pair's liquidity token (WPL) lets a holder approve by an ECDSA-signed permit or a direct approve. Permit needs the recovered address to equal the holder; the holder's account is never asked. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [Pair code](https://etherscan.io/address/0x965edf99db14686656b564dd12343a12e1bec51f#code) (unverified) reverts with INVALID_SIGNATURE unless the recovered address is the holder.
- [Pair code](https://etherscan.io/address/0x965edf99db14686656b564dd12343a12e1bec51f#code) has approve, which sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode (a Uniswap V2 style pair: name WIZPROTOCOL, symbol WPL). permit(owner,spender,value,deadline,v,r,s) is in the dispatcher. It hashes the typed data and recovers a signer with a call to a precompile that forwards all gas; the bytes after it require the recovered address to be non-zero and equal to the owner argument, else revert 'Dex: INVALID_SIGNATURE'. A call with an empty signature reverts with that text at the block. Neither isValidSignature selector is in the code, so a holder with real code is never asked. approve(spender,value) sets the caller's allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the call is made with GAS (all remaining gas) in the bytecode, so this is not a fixed-gas-recovery case.
- Ruled out: another signed function: the dispatcher lists only permit as a signed entry point; all other functions are the pair's standard ones.
- Ruled out: an unused copy: the totalSupply is non-zero here; the pair has no transaction of its own in the last 90 days and the holder's permit nonce is 0 at blocks 26,338,999 and 26,438,999, so permit has not been used by that holder in that span.
- Ruled out: another copy of this code, 0xb9fd7a2fcce688318fb988babb8e55684aa7046c, is a separate address; its own state was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
