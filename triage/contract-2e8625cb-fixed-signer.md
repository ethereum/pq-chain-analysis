---
id: contract-2e8625cb-fixed-signer
format: 2
title: Empty Blade pool's fixed signer must not move its account to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the swap or deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  name: BladeApproximateExchange
  code: verified
  code_url: https://etherscan.io/address/0x2e8625cb06218706049a30118fbd1f754cffd059#code
  copies: 1
  admin: '0xd8cc0304de58fce5147796606db14500d94b5ef2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the quote signer's account free of real code (an EIP-7702 delegation keeps working), or retire this pool first."
evidence_level: bytecode
checks:
- id: signer
  call: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x08938a61BA9523298dbCAceE0cda5B371FB7f1F8'
  says: the pool's designated signer
  for:
  - justification
  - what
- id: immutable-getter
  bytecode: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  has: 506105ae7f00000000000000000000000008938a61ba9523298dbcacee0cda5b371fb7f1f8
  says: the getter returns a constant built into the code
  for:
  - justification
- id: immutable-verify
  bytecode: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  has: 6121e682827f00000000000000000000000008938a61ba9523298dbcacee0cda5b371fb7f1f8613379
  says: the signature check is called with the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code staticcalls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: swap-sel
  selector: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  fn: swap(address,address,uint256,uint256,uint256,address,(uint8,bytes32,bytes32),bytes)
  says: swap takes a v,r,s signature
  for:
  - what
- id: deposit-sel
  selector: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  fn: transmitAndDepositSingleAsset(address,uint256,uint256,uint256,uint256,(uint8,bytes32,bytes32),bytes)
  says: deposit takes a v,r,s signature
  for:
  - what
- id: no1271
  bytecode: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call in the code
  for:
  - what
- id: no1271-shift
  bytecode: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for:
  - what
- id: signer-eoa
  code: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: supply
  call: '0x2e8625cb06218706049a30118fbd1f754cffd059'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens issued
  for:
  - what
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e8625cb06218706049a30118fbd1f754cffd059'
  is: '0'
  says: pool holds no WETH
  for:
  - what
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e8625cb06218706049a30118fbd1f754cffd059'
  is: '0'
  says: pool holds no USDC
  for:
  - what
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e8625cb06218706049a30118fbd1f754cffd059'
  is: '0'
  says: pool holds no USDT
  for:
  - what
- id: bal-t3
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e8625cb06218706049a30118fbd1f754cffd059'
  is: '0'
  says: pool holds none of its fourth token
  for:
  - what
- id: "who-sends"
  source: "0x2e8625cb06218706049a30118fbd1f754cffd059"
  file: "contracts/base/BladeCommonExchange.sol"
  line: 269
  has: "IERC20(tokenAt(i)).safeTransferFrom(msg.sender, address(this), transferAmount);"
  says: "transmitAndDeposit acts for its sender: traders send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-2e8625cb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Blade LP pool: swaps and deposits need an ECDSA signature from DESIGNATED_SIGNER,
    fixed in the code, with no ERC-1271 path. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the signer
    must move its account to code; the pool is empty at the block). Candidate on bytecode evidence; who holds the
    key is not shown. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode holds signer 0x08938a61 as an immutable PUSH32 at the getter and at the verify call before the ecrecover staticcall; signed swap/deposit selectors exist; no 1271, signer has no code"
  claims: "a0ba7cab02dde66cc5ff56f66c1c319c9e7a64d5dfb2efceb952e99de835edaf"
- who: "skylenet:T-01a2633e-06a3-75ad-983c-ed17f7faef1c, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DESIGNATED_SIGNER is an immutable passed to verifyDigestSignature (verified source and bytecode checks), the pool is empty at the block, and no ERC-1271 selector appears literally or shifted"
  claims: "dece8b45daced6721dcfc89db970bf0b2558000157f47bb13ddb58b62367d85b"
related: []
---

## What happens

This Blade LP pool takes swaps and deposits only with an ECDSA signature from a signer built into its code. If that signer's account takes real code, its signatures stop counting. Traders cannot make it vouch. At the block the pool is empty: no LP tokens and none of its four tokens.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2e8625cb06218706049a30118fbd1f754cffd059#code) holds the signer 0x08938a61…f1f8 as a constant and checks it after an ecrecover.

## Reviewer notes

### Mechanism

Blade LP pool code (BladeApproximateExchange; the source turned up verified on Sourcify after this card was filed).
DESIGNATED_SIGNER() returns 0x08938a61ba9523298dbcacee0cda5b371fb7f1f8, which the runtime code holds as an immutable PUSH32 twice: once in the getter and once at the internal verify call (PUSH2 0x21e6 DUP3 DUP3 PUSH32 signer PUSH2 0x3379 JUMP); the verified source shows the same immutable passed to BladeSignatureLib.verifyDigestSignature. The verify routine calls the ecrecover precompile (address 1) by STATICCALL forwarding all gas. Swap and deposit selectors (swap, transmitAndDepositSingleAsset and others) take a (v,r,s) signature. No storage slot holds the signer, so no function can replace it; only a new pool can. The code holds no ERC-1271 selector. The signer has no code and nonce 0 at the block. totalSupply is 0 and the pool's balances of WETH, USDC, USDT and its fourth token are 0. Amended text: traders need the key's signature and lose the swap or deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the runtime code holds no 0x1626ba7e selector, literal or built by a shift.
- Ruled out: setter: the signer is an immutable constant in the code, not a storage value, so no owner function replaces it.
- Ruled out: breaks-by-itself: ecrecover's STATICCALL forwards all remaining gas (GAS opcode), so no fixed gas amount fails under EIP-8151.
- Ruled out: delegatecall: the only 0xf4 and 0xfa bytes after the last ecrecover sit in the metadata trailer, not in code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: the no-ERC-1271 check rewritten as a boolean absence check (the old `absent` held a hex string that the
  tool ignored), plus the shifted-form check; both re-ran clean at the block. The source also turned up verified on
  Sourcify (BladeApproximateExchange, DESIGNATED_SIGNER an immutable passed to verifyDigestSignature), so the header's
  name and code facts were corrected, and the source answers the old owner-path question: its only owner-gated
  functions are setTriageRole (halts trade) and takeFees (a capped fee withdrawal); neither deposits or swaps (task
  #1649).
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-29: screened for a reader: the check on the fixed signer now backs the action (#209).
