---
id: contract-31a1540e-signer-upgrade-only
format: 2
title: RFQ quotes stop filling if their fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the trade and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31a1540ee18f186eafe032e6cf8ebd2132764087'
  code: bytecode
  code_url: https://etherscan.io/address/0x31a1540ee18f186eafe032e6cf8ebd2132764087#code
  proxy_of: '0x3b1246dce88a07ea58f95701f9fa89be040c0fd0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x99c7bfdfaab25514e491fb962e1c3c9b1be2ed1e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the contract to a new quote signer before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x3b1246dce88a07ea58f95701f9fa89be040c0fd0'
  has: 73651ed4cc2557d2956f1e98e2dbe57c755403ce26
  says: the implementation pushes the quote signer 0x651ed4cc as a constant
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x3b1246dce88a07ea58f95701f9fa89be040c0fd0'
  has: '62616420736967'
  says: the code reverts with "bad sig" when the recovered signature does not match
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: admin-slot
  storage: '0x31a1540ee18f186eafe032e6cf8ebd2132764087'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000099c7bfdfaab25514e491fb962e1c3c9b1be2ed1e'
  says: the proxy's EIP-1967 admin is 0x99c7bfdf
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-owner
  call: '0x99c7bfdfaab25514e491fb962e1c3c9b1be2ed1e'
  fn: owner()(address)
  args: []
  is: '0x651ED4cc2557d2956f1e98E2DbE57c755403cE26'
  says: the proxy admin is owned by the quote signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-fn
  selector: '0x99c7bfdfaab25514e491fb962e1c3c9b1be2ed1e'
  fn: upgradeAndCall(address,address,bytes)
  says: the proxy admin has upgradeAndCall, by which its owner replaces the implementation
  for:
  - action
  - justification
  - what
- id: pair-set
  call: '0x31a1540ee18f186eafe032e6cf8ebd2132764087'
  data: '0xd9bd722abf035aa1e4a5595cca7558c4f2e8c500177c0929bdcd046d78a7500b314f756a'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: one USDC/WETH pair is configured and enabled
  for:
  - what
- id: weth-zero
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31a1540ee18f186eafe032e6cf8ebd2132764087'
  is: '0'
  says: the contract holds no WETH to fill with
  for:
  - what
  - whose
- id: proxy-owner
  call: '0x31a1540ee18f186eafe032e6cf8ebd2132764087'
  fn: owner()(address)
  args: []
  is: '0x651ed4cc2557d2956f1e98e2dbe57c755403ce26'
  says: the proxy is initialized and owned by the signer key
  for:
  - whose
- id: "who-sends"
  call: "0x31a1540ee18f186eafe032e6cf8ebd2132764087"
  data: "0xf4677cd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "caller!=taker"
  says: "a quote is filled only by the taker it names: takers bring the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-31a1540e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and the card overall: the contract is dormant (0 WETH and 0 USDC held, 0 transactions
    in 90 days, one USDC/WETH pair set); the notice must say so; whose: the card should say the inventory is the
    operator''s own deposit (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RFQ proxy (implementation 0x3b1246dc, unverified): fills need a quote signed by a key constant in
    the code (0x651ed4cc, plain), recovered with all gas, no ERC-1271; the same key owns the proxy admin and the
    proxy, so it can upgrade to a new signer: moved from fixed-signer MEDIUM to signer-upgrade-only, INFORMATIONAL
    PQ-17. The refuter''s objections are corrected: the card now states the dormancy (one USDC/WETH pair on, no
    WETH held, no calls in 90 days) and whose = operator. Stays a candidate (bytecode only).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer 0x651ed4cc is a code constant with a bad-sig revert, ecrecover forwards all gas (PUSH1 1 GAS STATICCALL), and the ProxyAdmin is owned by that key: PQ-17."
  claims: "48cfbf475e4b294a41d1736bd3976d1ad61f2d83cb781f2eeca0fdc28c8ab3f7"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl pushes constant signer 0x651ed4cc and reverts bad sig (bytecode); proxy admin owned by that key has upgradeAndCall; pair on, no WETH; signer EOA no code; takers lose, unfixed third-party"
  claims: "d5587773832d75b02c76e1d8b0b4a5536b518c1727fb8ca310a3d7b03cb71fa3"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl pushes constant signer 0x651ed4cc and reverts bad sig (bytecode); proxy admin owned by that key has upgradeAndCall; pair on, no WETH; signer EOA no code; takers lose, unfixed third-party"
  claims: "29455d44c469e7bfec19f535410076356506651355ab3d8454c9c051c3d181c8"
related: []
---

## What happens

This RFQ contract fills a trade only on a quote signed by one key in its code. If that key takes real code, no trade fills until its owner upgrades, and takers can't make it vouch; a 7702 delegation keeps working. A USDC/WETH pair is on, but it holds no WETH.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x3b1246dce88a07ea58f95701f9fa89be040c0fd0#code) holds the quote signer as a constant and rejects a quote with "bad sig".
- The [proxy admin](https://etherscan.io/address/0x99c7bfdfaab25514e491fb962e1c3c9b1be2ed1e#readContract) is owned by that same signer key.

## Reviewer notes

### Mechanism

Decompiled implementation 0x3b1246dc: the fill function (selector 0xf4677cd0) takes a quote struct, requires msg.sender == quote.taker ("caller!=taker"), quote.maker == constant 0x651ed4cc2557d2956f1e98e2dbe57c755403ce26 ("maker!=signer"), not expired, then recovers the EIP-712 signature with ecrecover, forwarding all gas (GAS before STATICCALL to 0x01), and reverts "bad sig" on a mismatch. The signer cannot be changed by any function; only an upgrade of the EIP-1967 proxy can replace it. The proxy's admin slot holds ProxyAdmin 0x99c7bfdf, whose owner() is the same key 0x651ed4cc, an EOA with nonce 902; that admin has upgradeAndCall (0x9623609d). The key's upgrade is a direct call, which keeps working after it migrates. Amended text: takers need the key's signature and lose the trade when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile call is preceded by GAS (5afa), so the recovery gets all gas; no fixed-gas card applies.
- Ruled out: fixed-signer: the key is a constant, but the proxy is upgradeable by a ProxyAdmin that the same key owns, so it is replaceable by upgrade.
- Ruled out: a direct path for the signer: in the decompiled fill the caller must be the quote's taker, so the maker cannot fill by calling; withdrawInventory and sweepToken are owner-only direct calls and stay open.
- Ruled out: no pair configured: pair-set shows one USDC/WETH pair configured and enabled, and the contract holds no WETH.
- Nobody called it in the 90 days to the block, and it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
