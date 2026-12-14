---
id: contract-0bce608d-signed-shortcut-lost
format: 2
title: WETHtest holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bce608dce5b99aa7cd89de09447a33b347aa294#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  fn: name()(string)
  is: DAOfi Test ERC20
  says: name() returns DAOfi Test ERC20
  for:
  - what
- id: symbol
  call: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  fn: symbol()(string)
  is: WETHtest
  says: symbol() returns WETHtest
  for:
  - what
- id: permit-owner
  call: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  data: '0xd505accf00000000000000000000000074a794719ddef273c539db221d78a5a0d95437ab000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b9de0dc41674bfdd01f691f66167ef3bb1eb06bc3cfc159079132db56bc4bae4703eaa9ca59763f59ffee67364f0804bca541b9cdf783079d5830bb173c038762'
  is: 0x
  says: a permit call for owner 0x74a794719ddef273c539db221d78a5a0d95437ab carrying that key's ECDSA signature returns
    without reverting
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-other
  call: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  data: '0xd505accf00000000000000000000000088ad09518695c6c3712ac10a214be5109a655671000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b9de0dc41674bfdd01f691f66167ef3bb1eb06bc3cfc159079132db56bc4bae4703eaa9ca59763f59ffee67364f0804bca541b9cdf783079d5830bb173c038762'
  reverts_with: 'WETH::permit: invalid permit'
  says: 'the same permit call with owner 0x88ad09518695c6c3712ac10a214be5109a655671 reverts with WETH::permit: invalid
    permit'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector 0x1626ba7e
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  has: 20c13b0b
  absent: true
  says: the runtime code does not contain the legacy ERC-1271 selector 0x20c13b0b
  for:
  - evidence-2
- id: approve-direct
  call: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x74a794719ddef273c539db221d78a5a0d95437ab'
  is: true
  says: approve called from 0x74a794719ddef273c539db221d78a5a0d95437ab returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  fn: totalSupply()(uint256)
  is: '500000000000000'
  says: totalSupply() is 500000000000000 (0.0005 WETHtest)
  for:
  - evidence-3
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  is: '500000000000000'
  says: the address holds 500000000000000 wei (0.0005 ETH)
  for:
  - evidence-3
  - whose
- id: holder
  call: '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ad09518695c6c3712ac10a214be5109a655671'
  is: '500000000000000'
  says: balanceOf(0x88ad09518695c6c3712ac10a214be5109a655671) is 500000000000000
  for:
  - evidence-3
  - what
  - whose
- id: holder-code
  code: '0x88ad09518695c6c3712ac10a214be5109a655671'
  is: contract
  says: 0x88ad09518695c6c3712ac10a214be5109a655671 holds contract code
  for:
  - what
- id: bridge-mode
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: getBridgeMode()(bytes4)
  is: '0xb1516c26'
  says: getBridgeMode() of 0x88ad09518695c6c3712ac10a214be5109a655671 returns 0xb1516c26, the OmniBridge mediator
    mode
  for:
  - whose
- id: escrow
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: mediatorBalance(address)(uint256)
  args:
  - '0x0bce608dce5b99aa7cd89de09447a33b347aa294'
  is: '500000000000000'
  says: mediatorBalance(this token) at 0x88ad09518695c6c3712ac10a214be5109a655671 is 500000000000000, its bridge
    escrow
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bce608d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: ''users'' is backed only by balance reads; add checks that 0x88ad09518695c6c3712ac10a214be5109a655671
    is the OmniBridge mediator holding the supply in escrow (getBridgeMode 0xb1516c26, mediatorBalance 5e14); what-2:
    the sole holder 0x88ad09518695c6c3712ac10a214be5109a655671 already has code and cannot sign a permit; the card
    should say no current holder uses permit (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: DAOfi test token permit is ECDSA-only, approve open; the only holder
    is the OmniBridge mediator (escrow), which has code. Refuter''s objections (whose; what-2) were fixed by the
    author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2219024d9e910a6ee52948152acbf66d0b6a4bd05901c6ff1d03d74c5ea9c835"
related: []
---

## What happens

This wrapped-ether test token, DAOfi Test ERC20 (WETHtest), sets an allowance through permit when the holder signs it with ECDSA. Its only holder, 0x88ad09518695c6c3712ac10a214be5109a655671, has real code, so no current holder uses permit; a holder moving to real code loses it; approve still works.

## Evidence

- A [permit](https://etherscan.io/address/0x0bce608dce5b99aa7cd89de09447a33b347aa294#code) signed by the holder's key passes; the same signature naming another holder reverts with "invalid permit".
- The [code](https://etherscan.io/address/0x0bce608dce5b99aa7cd89de09447a33b347aa294#code) has no ERC-1271 call, and approve called by the holder itself returns true.
- The supply, 0.0005 WETHtest, equals the 0.0005 ETH [held](https://etherscan.io/address/0x0bce608dce5b99aa7cd89de09447a33b347aa294) and sits with 0x88ad09518695c6c3712ac10a214be5109a655671.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler as a lead and confirmed by calls. permit(owner, spender, value, deadline, v, r, s) checks the deadline, builds the EIP-712 digest (domain name DAOfi Test ERC20, version 1, chain id, this address; the standard Permit typehash), increments nonces[owner], recovers the signer with the ecrecover precompile (a STATICCALL that forwards all gas) and requires it to be non-zero and equal to owner, else reverts with WETH::permit: invalid permit; it then sets the allowance. A permit signed with a throwaway key for that key's own address returns successfully at the block; the same signature with owner set to 0x88ad09518695c6c3712ac10a214be5109a655671 reverts. approve(spender, value) from the holder sets the allowance with no signature. The code is a WETH10-style wrapper: deposit, depositTo, withdraw, withdrawTo, withdrawFrom, transferAndCall, flash mint. Its only recovery is in permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the code, and the permit naming a contract as owner reverts without success.
- Ruled out: a fixed gas amount at the recovery: the STATICCALL to the precompile is preceded by GAS, so it forwards all gas; no gas finding.
- Ruled out: locked ether: withdraw and withdrawTo pay out with a CALL preceded by GAS (all gas), and need no signature, so nothing is locked by a migration.
- Ruled out: a proxy or upgrade: the tool reads no proxy and upgradeable no; the card does not depend on it.
- Ruled out: how recently permit was used: not read (no log scan); the card says only that it can still be called.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
