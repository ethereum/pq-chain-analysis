---
id: rugme-00ff3380-fixed-signer
format: 2
title: RUGME rug and refund never open if the fixed rug-signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the refund that a rug opens and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  name: RUGME
  code: verified
  code_url: https://etherscan.io/address/0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfaded72464d6e76e37300b467673b36ecc4d2ccf'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the rug-signer account 0x00f0…fb7c free of real code while the game runs; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: const
  source: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  file: RUGME.sol
  line: 291
  has: address constant private RUG_SIGNER = 0x00F01dA987bab23Cfe2DCe67FE527631f108fb7c;
  says: the rug signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pct
  source: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  file: RUGME.sol
  line: 295
  has: uint256 constant private RUGGER_PERCENT = 20;
  says: the rugger gets 20%
  for:
  - what
- id: rug
  source: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  file: RUGME.sol
  line: 416
  has: == RUG_SIGNER);
  says: rug needs the rug signer's ECDSA signature over the caller
  for:
  - evidence-1
  - justification
  - what
- id: refund
  source: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  file: RUGME.sol
  lines:
  - 469
  - 472
  has: require(rugged());
  says: refund needs the contract to be rugged
  for:
  - what
- id: rugged
  call: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  fn: rugged()(bool)
  is: 'false'
  says: not rugged at the block
  for:
  - what
- id: signer-eoa
  code: '0x00f01da987bab23cfe2dce67fe527631f108fb7c'
  is: empty
  says: the rug signer has no code today
  for:
  - action
  - what
- id: positions-owner
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: ownerOf(uint256)(address)
  args:
  - 515179
  is: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  says: LP position 515179 is owned by the RUGME contract itself
  for:
  - whose
- id: sell-path
  source: '0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382'
  file: RUGME.sol
  lines:
  - 587
  - 596
  has: if (!(_from == _this || _to == _this || _to == pool())) {
  says: transfers to the pool (selling) pay no special fee and need no signature; the market-sell path is independent
    of rug/refund
  for:
  - whose
- id: "who-sends"
  source: "0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382"
  file: "RUGME.sol"
  line: 416
  has: "require(ecrecover(keccak256(abi.encodePacked(\"\\x19Ethereum Signed Message:\\n32\", keccak256(abi.encodePacked(msg.sender)))), v, r, s) == RUG_SIGNER);"
  says: "rug acts for its sender: token holders send it with the signature"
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
- who: RefuterB57b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: value-whose: `whose` should not be left empty; the pool positions hold the contract''s own RUGME+WETH
    liquidity (not users''), and because the pool keeps active liquidity and selling RUGME into it needs no signature,
    impact stays `liveness` (not `funds-locked`) even once the signer migrates -- the card should say this explicitly
    instead of leaving whose blank (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RugMe: rug() needs a signature from a constant rug signer (a plain account), and refunds open
    only after a rug, which has not happened; if the signer takes code no rug can happen. The LP positions hold
    the contract''s own RUGME and WETH liquidity (the operator''s; position 515179 is owned by the contract), and
    holders can sell to the pool with no signature, so impact stays liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. The refuter''s objection (whose) was applied by the reader with the refuter''s checks.'
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant rug signer; no deposit is held behind it: holders can still sell into the pool (sell-path check) and the contract holds no ETH. Only the game's rug and refund stop."
  claims: "5585ad1ab7bcbdbe2f4259a97c40ca58d64ff3c52aae9254f8d440d168c803b9"
related: []
---

## What happens

rug pulls the pool liquidity, pays the caller 20% and opens refunds, only with a signature of a constant rug signer over the caller's address. It has not been rugged. If the rug-signer account takes real code, rug can never run, so refund never opens. Token holders cannot make it vouch.

## Evidence

- [rug](https://etherscan.io/address/0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382#code) requires ecrecover of the caller's hash to equal the constant RUG_SIGNER.

## Reviewer notes

### Mechanism

rug (RUGME.sol 407-467) requires !rugged, a 65-byte signature and ecrecover(EIP-191 hash of keccak(msg.sender)) == RUG_SIGNER (line 416), a constant (line 291). It then removes both Uniswap V3 positions, burns the returned tokens, sends 20% of the WETH to the caller and sets rugged. refund (469-480) requires rugged. setOwner and collectTradingFees (343-362) are owner-only and do not touch the signer. Amended text: token holders need the key's signature and lose the refund that a rug opens when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check is a raw ecrecover (line 416).
- Ruled out: a direct path: rug checks no caller other than through the signature, and no owner function sets rugged.
- Ruled out: locked funds held here: the contract's own ETH is zero; the owner still collects trading fees without a signature (lines 347-362).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
