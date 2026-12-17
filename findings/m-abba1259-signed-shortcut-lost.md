---
id: m-abba1259-signed-shortcut-lost
format: 2
title: CIV1 permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  name: M
  code: verified
  code_url: https://etherscan.io/address/0xabba1259e6afd3a8122bece379b2bf32eef6b962#code
  copies: 2
  family: a68011bc914e74289d0041eb5863cdda
  upgradeable: 'no'
  admin: '0xa3362704e740085b20d34c051bd2594c0dcc8985'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and to call approve directly instead.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it equals owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0xa3362704e740085b20d34c051bd2594c0dcc8985'
  is: true
  says: a direct approve from the owner succeeds at the block
  for:
  - justification
- id: no1271
  bytecode: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  has: 1626ba7e
  absent: true
  says: the runtime code does not hold the ERC-1271 selector
  for:
  - what
- id: name
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  fn: symbol()(string)
  is: CIV1
  says: the token's symbol is CIV1
  for:
  - what
- id: trading
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  fn: tradingEnabledAt()(uint256)
  is: 0
  says: trading has never been enabled
  for:
  - evidence-2
  - what
- id: trade-gate
  source: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  file: M.sol
  lines:
  - 74
  - 76
  has: require(tradingEnabledAt > 0, "Trading not enabled");
  says: transfers between non-excluded accounts revert until trading is enabled
  for:
  - what
- id: transfer-blocked
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0xa3362704e740085b20d34c051bd2594c0dcc8985'
  reverts_with: Trading not enabled
  says: a transfer from the owner reverts with 'Trading not enabled'
  for:
  - what
- id: supply
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 base units (1,000,000,000 tokens of 18 decimals)
  for:
  - evidence-2
  - what
- id: owner-bal
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3362704e740085b20d34c051bd2594c0dcc8985'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-2
  - what
- id: owner
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  fn: owner()(address)
  is: '0xa3362704e740085b20d34c051bd2594c0dcc8985'
  says: owner() returns 0xa3362704e740085b20d34c051bd2594c0dcc8985
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0xa3362704e740085b20d34c051bd2594c0dcc8985'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xa3362704e740085b20d34c051bd2594c0dcc8985'
  is: 29
  says: the owner account has sent 29 transactions
  for:
  - what
- id: enable-src
  source: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  file: M.sol
  lines:
  - 57
  - 60
  has: function enableTrading() public onlyOwner { require(tradingEnabledAt == 0, "Trading already enabled"); tradingEnabledAt
    = block.timestamp;
  says: the owner can enable trading once
  for:
  - what
- id: enable-call
  call: '0xabba1259e6afd3a8122bece379b2bf32eef6b962'
  data: '0x8a8c523c'
  from: '0xa3362704e740085b20d34c051bd2594c0dcc8985'
  is: 0x
  says: enableTrading called from the owner succeeds at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-abba1259, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "bd61f3e44440cc7a12a3e66258a05fa2879d955e367171342e16b55b82de0e8c"
related: []
---

## What happens

This token lets a holder set an allowance by an ECDSA-signed permit or by calling approve. Trading was never enabled; the owner holds the whole supply and can still enable it. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xabba1259e6afd3a8122bece379b2bf32eef6b962#code) accepts only an ECDSA signature whose recovered address is the owner; approve needs none.
- [Token state](https://etherscan.io/address/0xabba1259e6afd3a8122bece379b2bf32eef6b962#readContract): trading not enabled, and the owner holds all 1,000,000,000 CIV1.

## Reviewer notes

### Mechanism

M is an OpenZeppelin 5 ERC20 with ERC20Permit, Burnable, Pausable and Ownable. permit (ERC20Permit.sol, lines 50-65) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 148, all gas) and reverts unless it equals owner; then it sets the allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) sets the caller's own allowance without a signature. Neither permit nor approve passes through _update, so the pause and the trading gate do not guard them; paused() is false at the block anyway. M._update (M.sol, lines 70-79) reverts transfers between non-excluded accounts while tradingEnabledAt is 0, which it is at the block; the owner 0xa3362704e740085b20d34c051bd2594c0dcc8985 (an account without code, 29 transactions sent) holds the full 1e27 supply, is not excluded, and can call enableTrading (lines 57-60), which succeeds in a call from it at the block. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit.sol lines 50-65) and the runtime code lacks 0x1626ba7e.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a signature held and relied on later by another party: permit uses the signature in the same call.
- Ruled out: closed for good: the owner key is live (account without code, nonce 29) and enableTrading succeeds when called from it, so transfers can open; permit itself is not gated by trading or pause.
- Ruled out: a fault usable today: none seen; transfers from the owner revert with 'Trading not enabled'.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
