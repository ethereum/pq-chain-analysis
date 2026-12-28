---
id: clippercaravelexchange-cc12532e-fixed-signer
format: 2
title: ClipperDirect pool's quote signer is fixed at deployment
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the swap, deposit or one-asset exit and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  name: ClipperCaravelExchange
  code: verified
  code_url: https://etherscan.io/address/0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7#code
  copies: 1
  admin: '0x6538118df30c16e638ada9b2ee36d71d95c85600'
value:
  usd: 228
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: 'Before moving the signer key''s account to real code, retire this pool: liquidity providers exit with burnToWithdraw
  and unlockDeposit.'
evidence_level: source
checks:
- id: verify
  source: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  file: contracts/ClipperCommonExchange.sol
  lines:
  - 350
  - 354
  has: require(signingAddress==DESIGNATED_SIGNER, "Message signed by incorrect address");
  says: the recovered address must equal DESIGNATED_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  file: contracts/ClipperCommonExchange.sol
  line: 36
  has: address immutable public DESIGNATED_SIGNER;
  says: the signer is immutable
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  file: contracts/ClipperCommonExchange.sol
  line: 106
  has: DESIGNATED_SIGNER = theSigner;
  says: set only in the constructor
  for:
  - what
- id: signer
  call: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  says: the signer at the block
  for:
  - what
- id: signer-code
  code: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  is: empty
  says: the signer has no code today
  for:
  - justification
  - what
- id: burn-src
  source: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  file: contracts/ClipperCommonExchange.sol
  lines:
  - 236
  - 259
  has: function burnToWithdraw(uint256 amount) external {
  says: burnToWithdraw pays a holder its share of every asset with no signature
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: burn-works
  call: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  fn: burnToWithdraw(uint256)()
  args:
  - '0'
  from: '0x0000000000000000000000000000000000000001'
  is: ''
  says: burnToWithdraw runs for a plain address
  for:
  - action
  - evidence-2
  - justification
- id: unlock-src
  source: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  file: contracts/ClipperCommonExchange.sol
  lines:
  - 185
  - 191
  has: _transfer(address(this), msg.sender, poolTokens);
  says: unlockDeposit releases vested pool tokens to the depositor
  for:
  - action
  - whose
- id: lp-self
  call: '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7'
  is: '250723198277898993664'
  says: most pool tokens are vesting deposits of depositors
  for:
  - whose
- id: "who-sends"
  source: "0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7"
  file: "contracts/ClipperCaravelExchange.sol"
  line: 80
  has: "require(msg.sender==sender, \"Listed sender does not match msg.sender\");"
  says: "deposit acts for its sender: traders send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-cc12532e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClipperDirect pool: swaps need a quote from a signer set once at deployment, no setter; liquidity
    providers exit unsigned through burnToWithdraw and unlockDeposit: liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Traders bring the key's signature and lose the swap, deposit or one-asset exit; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "9788d5ea74b943f76fe0465ca7ab614c0f65cb955fcd3e4b32863a61dccae800"
related: []
---

## What happens

This ClipperDirect pool accepts swaps, deposits and single-asset withdrawals only with an ECDSA signature of a signer set at deployment, with no setter. If that key's account takes real code, those functions stop. Traders cannot make it vouch. It saw no calls in the 90 days to the block.

## Evidence

- [verifyDigestSignature](https://etherscan.io/address/0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7#code) recovers with ecrecover and requires DESIGNATED_SIGNER, an immutable.
- [burnToWithdraw](https://etherscan.io/address/0xcc12532e95c2a6a4c53af153b9b739a3cc9218a7#code) pays a holder its share of every pool token with no signature.

## Reviewer notes

### Mechanism

Every signed function (deposit, depositSingleAsset, withdrawSingleAsset, sellEthForToken, sellTokenForEth, the transmitAnd variants, swap) calls verifyDigestSignature (ClipperCommonExchange.sol 350-354), which runs ecrecover and requires DESIGNATED_SIGNER. DESIGNATED_SIGNER is immutable, set in the constructor (line 106); the contract is not a proxy. At the block the signer 0x0893...f1f8 has no code and nonce 0. burnToWithdraw (250-259) burns pool tokens and pays the holder its fraction of WBTC, USDC, USDT, DAI and WETH with no signature; unlockDeposit (185-191) releases vested pool tokens to their depositor once the lock ends. The pool holds 250.72 of its 268.58 pool tokens as vesting deposits. The owner (a Safe proxy) can only add assets. Amended text: traders need the key's signature and lose the swap, deposit or one-asset exit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds locked: burnToWithdraw needs no signature and a simulated call from a plain address succeeds.
- Ruled out: an ERC-1271 route for a signer with code: verifyDigestSignature uses ecrecover only.
- Ruled out: a direct path for swaps or deposits: each requires the signature; the caller checks only bind sender to msg.sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
