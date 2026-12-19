---
id: contract-630d0c9c-signed-shortcut-lost
format: 2
title: Tomswap pair permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signed path dies for a holder who moves their own account to real code; the direct call survives,
  so it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  code: bytecode
  code_url: https://etherscan.io/address/0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396#code
  copies: 7
  family: 65f078156393b066f54fee2b490195ca
  upgradeable: 'no'
value:
  usd: 87
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct approve call for approvals once a holder account has real code; permit stops for it.
evidence_level: executed
checks:
- id: permit-selector
  selector: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair's dispatch table has a permit entry
  for:
  - what
- id: approve-selector
  selector: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: approve(address,uint256)
  says: the same act is open by a direct call
  for:
  - evidence-3
  - what
- id: no-erc1271-final
  selector: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'no ERC-1271 signature check: an owner with code is asked only through the precompile'
  for:
  - evidence-1
  - what
- id: no-erc1271-legacy
  selector: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy signature-approval selector is absent too
  for:
  - notes
- id: typehash
  bytecode: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the permit digest is built from the standard Permit(address owner,address spender,uint256 value,uint256
    nonce,uint256 deadline) struct hash
  for:
  - notes
- id: eip191
  bytecode: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  has: 61190160f0
  says: the digest carries the EIP-191 prefix 0x1901 before the domain separator
  for:
  - notes
- id: invalid-sig-string
  bytecode: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: the rejected-signature revert text is in the runtime code
  for:
  - evidence-1
- id: permit-ok
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x24dc824234f397e0241e0330b09fb7ae7749d065'
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  - '9999999999'
  - 27
  - '0xa50308cbdb8a8724c5f8e18ecefdf237031019da50c5b32a8fc5a69a756feb85'
  - '0x2b20463e7ce7ec0261fd8b5a3ed7b045f14e0e7f868eb207870ffbbcb869bf8e'
  is: null
  says: 'a permit signed over the pair''s stored domain separator and its nonce 0 runs without reverting: the recovery
    returned the named owner'
  for:
  - evidence-2
- id: permit-expired
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x24dc824234f397e0241e0330b09fb7ae7749d065'
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  - '0'
  - 27
  - '0xa50308cbdb8a8724c5f8e18ecefdf237031019da50c5b32a8fc5a69a756feb85'
  - '0x2b20463e7ce7ec0261fd8b5a3ed7b045f14e0e7f868eb207870ffbbcb869bf8e'
  reverts_with: 'UniswapV2: EXPIRED'
  says: the only window is the deadline each signature itself sets
  for:
  - notes
- id: permit-wrongsig
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x73f2262a8e4f05ac304706f5f1f0c1fad3389b06'
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'a signature that recovers another address reverts: the guard a holder''s migrated account hits, since the
    recovery then returns nothing'
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  from: '0x24dc824234f397e0241e0330b09fb7ae7749d065'
  is: true
  says: the direct approve call works with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nonces-zero
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: nonces(address)(uint256)
  args:
  - '0x24dc824234f397e0241e0330b09fb7ae7749d065'
  is: 0
  says: each signature binds a per-owner counter the pair stores; a fresh owner's counter is 0
  for:
  - notes
- id: typehash-getter
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the pair serves the standard permit struct hash
  for:
  - notes
- id: domain-sep
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x86202cbb8a62e3992e5400df205b0d82f9bac577128cfae57c6af1ad14ad0713'
  says: the pair stores the domain separator the signed digest must carry
  for:
  - notes
- id: reserves
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 48068431759235923
  - 1125998407952437269
  - 1615879553
  says: the pair holds a pool whose reserves were last touched at 1615879553 (2021-03-16)
  for:
  - evidence-2
  - whose
- id: token0
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's first token
  for:
  - notes
- id: token1
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: token1()(address)
  is: '0xdEB7B15eCc6c8F2e22A22e2252789A0E4713A7A8'
  says: the pool's second token
  for:
  - notes
- id: token0-symbol
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: the first pool token names itself WETH
  for:
  - whose
- id: token1-symbol
  call: '0xdeb7b15ecc6c8f2e22a22e2252789a0e4713a7a8'
  fn: symbol()(string)
  is: TOM2
  says: the second pool token names itself TOM2
  for:
  - whose
- id: supply
  call: '0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396'
  fn: totalSupply()(uint256)
  is: 228035085019827595
  says: LP tokens remain outstanding, so the notice has holders to reach
  for:
  - whose
- id: change
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8d89c1421c4c401879b90f925423361878733043/studies/eip-8151-impact/README.md
  says: 'the change: the recovery returns the address only for empty code or a 7702 delegation indicator, else returns
    nothing'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-630d0c9c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as candidate INFORMATIONAL PQ-19. The refuter agreed after 16 checks of its own. Mechanism:
    the Tomswap pair''s permit (selector 0xd505accf) recovers with ecrecover and requires the recovered address
    to equal the owner the call names, reverting ''UniswapV2: INVALID_SIGNATURE''; there is no ERC-1271 path (neither
    0x1626ba7e nor the legacy 0x20c13b0b is in the dispatch table); the direct approve call reaches the same allowance
    store with no signature. A fresh-key permit over the pair''s stored domain separator and its nonce 0 executes
    at block 26438999 (permit-ok), so the signed path is live at the block; the deadline is a parameter of each
    signature and the nonce a per-owner counter no function sets, so no guard can close or reopen it. A holder whose
    account takes real code loses permit (the recovery returns nothing) and keeps approve, so nothing is locked
    and an EIP-7702 delegation still recovers - the change only bites real code. The pool is real but small: reserves
    last touched 2021-03-16, 0.228 LP tokens outstanding, about 87 dollars pooled. whose is left empty: who holds
    the outstanding LP tokens needs a log scan the row cannot run, and the study''s tables show no call to this
    address in the 90 days before the block (recorded as an open question). verify_card accepted the card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block. The permit mechanism holds: the dispatch table carries permit and approve (permit-selector, approve-selector) and neither ERC-1271 selector (no-erc1271-final, no-erc1271-legacy), the digest is built from the standard permit typehash with the EIP-191 prefix (typehash, eip191, typehash-getter, domain-sep), each signature binds a per-owner counter (nonces-zero), and the only window is the deadline each signature itself sets (permit-expired). A signed permit over the stored domain separator and nonce 0 executes at the block (permit-ok), so the signed path is live with no guard that can close or reopen it. A recovery that returns another address reverts 'UniswapV2: INVALID_SIGNATURE' (permit-wrongsig, invalid-sig-string), the guard a holder's migrated account hits when the recovery returns nothing, while the direct approve call works with no signature (approve-direct) - the migration-notice condition (step 6) is stated through these guards."
  claims: "2a4281dadbb70cc7c0cdb773eeda2ea21466352bcc9405e580d54f153d3c2734"
related: []
---

## What happens

A holder can approve a spender of this pair's LP token by a signature (permit) or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; nothing is locked. An EIP-7702 delegation still recovers, so real code alone loses the signed path.

## Evidence

- [Permit](https://etherscan.io/address/0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396#code) reverts 'UniswapV2: INVALID_SIGNATURE' unless the recovery returns the owner the call names.
- [A signed permit](https://etherscan.io/address/0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396#code) executes at the block; the pool's reserves were last touched in March 2021.
- [Approve](https://etherscan.io/address/0x630d0c9c5c7b556a5dd0ddae22fd0f0821e18396#code) works with no signature, into the same allowance store.

## Reviewer notes

### Mechanism

Permit (selector 0xd505accf) loads owner, spender, value, deadline, v, r, s, requires the deadline not past the block's timestamp (revert 'UniswapV2: EXPIRED'), increments nonces[owner] (slot 4), and builds keccak256(0x1901, DOMAIN_SEPARATOR (slot 3), keccak256(abi.encode(PERMIT_TYPEHASH 0x6e71edae...126c9, owner, spender, value, nonce, deadline))). A staticcall to the ecrecover precompile forwards all remaining gas; the recovered address must be non-zero and equal the owner the call names (revert 'UniswapV2: INVALID_SIGNATURE'); then the allowance is written and Approval emitted. approve(spender, value) calls the same writer with msg.sender as owner. Guards at the block: the deadline is a parameter of each signature; the nonce is a per-owner counter no function sets; the domain separator is written at deployment; the dispatch table's 27 selectors are the standard pair and ERC20 surface, with no pause, owner or admin entry, and the reentrancy flag (slot 12) guards only the pool's liquidity functions; initialize(address,address) is factory-only and sets only the two tokens. The signed path is live: a permit from a fresh key executes at the block, and no read guard can close or reopen it. State: reserves last touched at 1615879553 (2021-03-16), 0.228 LP tokens outstanding, about 87 dollars pooled. The code is unverified; behavior claims rest on the executed calls below.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: An ERC-1271 path for an owner with code: neither signature-approval selector is in the runtime code (no-erc1271-final, no-erc1271-legacy), so the pair asks the precompile only.
- Ruled out: A fixed recovery gas: the recovery forwards all remaining gas, and a permit from a normal externally owned account still succeeds at the block (permit-ok), so nothing fails by itself on activation day.
- Ruled out: A signature checked after another party acted: permit checks the signature inside the call that takes the approval and stores nothing for later.
- Ruled out: An implementation not used on its own: this address runs its own pair with both tokens set and LP tokens outstanding (token0, reserves, supply); the tool read no proxy slot or delegation.
- Ruled out: Other copies: six more addresses run the same code; this card is this pair alone and every read here is this address's own state.
- Ruled out: Observed recoveries: the study lists no replay for this code family and no recovery by this address in its two-week window.

### Questions

- Who holds the outstanding LP tokens: a holders list needs an export or a log read this row cannot run.
- Whether any holder has used permit lately: the study's tables show no call to this address in the 90 days before the block, which this review cannot re-run without a log scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
