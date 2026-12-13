---
id: contract-4361a9df-signed-shortcut-lost
format: 2
title: Best Dex LP permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit is lost when a holder's account takes real code; approve stays open and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  code: bytecode
  code_url: https://etherscan.io/address/0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835#code
  copies: 6
  family: c05d2adcc33384fe43238d8b43855d3b
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders by a direct approve call, not permit, once their accounts take real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  fn: name()(string)
  is: Best Dex LP
  says: the share token is named Best Dex LP
  for:
  - what
- id: token0
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  fn: token0()(address)
  is: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  says: token0 is SHIB
  for:
  - what
- id: token1
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: token1 is WETH
  for:
  - what
- id: pair
  call: '0xe859a7685c906dd7a53919da5891cae0cb531f6e'
  fn: getPair(address,address)(address)
  args:
  - '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  says: the factory names this address its SHIB/WETH pair
  for:
  - notes
- id: no-proxy
  storage: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: compare
  bytecode: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  has: 6001600160a01b038116158015906117355750886001600160a01b0316816001600160a01b0316145b
  says: after the recovery, permit requires the recovered address to be nonzero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revert-str
  bytecode: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  has: 7f4265737444657856323a20494e56414c49445f5349474e415455524500000000
  says: 'a failed comparison reverts with BestDexV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-ok
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b0832456970e80a935a81579db7cdf3e079966365a186092d984eaedea1e026532cecb3a912221d9884048fb7403e018e010dd23cbe8ebafcc4ef4eec0ab36ffc'
  is: 0x
  says: a permit signed with ECDSA by a test key for its own address succeeds
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b0832456970e80a935a81579db7cdf3e079966365a186092d984eaedea1e026532cecb3a912221d9884048fb7403e018e010dd23cbe8ebafcc4ef4eec0ab36ffc'
  reverts_with: 'BestDexV2: INVALID_SIGNATURE'
  says: 'the same signature with another owner named reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: approve-sel
  selector: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  fn: approve(address,uint256)
  says: the code has approve(address,uint256)
  for:
  - action
  - justification
- id: approve-call
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder sets an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 shares exist
  for:
  - what
- id: zero-bal
  call: '0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 shares are held by the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4361a9df, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Best Dex SHIB/WETH Uniswap-V2-style pair: permit accepts only an ECDSA signature recovering
    the owner, no ERC-1271 path; approve works directly. All 1,000 shares sit at the zero address, but anyone can
    still add liquidity. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed.
    Candidate on bytecode evidence; whose open. Five copies not read.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5d135758630b3402b83255260a857b405c966a7d35b0e9d9dc708bcdcf645fcf"
related: []
---

## What happens

This Best Dex SHIB/WETH pair lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. All 1,000 shares sit at the zero address at the block.

## Evidence

- permit in the [contract's bytecode](https://etherscan.io/address/0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835#code) reverts with INVALID_SIGNATURE unless the recovered address is nonzero and equals the owner.
- The [contract](https://etherscan.io/address/0x4361a9dfa0e7d2a1e8141fe24dc4648c39866835#code) has no ERC-1271 path, and approve sets an allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 style pair (BestDexV2 revert strings). permit(owner,spender,value,deadline,v,r,s) checks the deadline, builds the EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH 0x6e71edae... with nonces[owner]++, calls the ecrecover precompile with all gas (bytecode 0x16ed GAS STATICCALL), then requires recovered != 0 and recovered == owner (bytes at 0x170d-0x1735), else reverts BestDexV2: INVALID_SIGNATURE, and on success sets the allowance. A simulated permit signed by a test key for its own address succeeds at the block; the same signature with another owner reverts with INVALID_SIGNATURE. approve(address,uint256) sets the caller's allowance with no signature (simulated call returns true). Under EIP-8151 a holder whose account has real code gets no recovery, so permit reverts for it; approve, transfer and transferFrom stay open.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the code.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty; the factory 0xe859a768...1f6e returns this address as its SHIB/WETH pair.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount fails; the signature is checked in the same call that uses it, so nothing is rechecked later.
- Ruled out: the five other addresses the study counts with this code were not reviewed here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
