---
id: poolcontract-95d97888-fixed-signer
format: 2
title: Pool withdrawals stop if its fixed signing key moves to real code
status: confirmed
severity: HIGH
justification: "Users take their deposits back only with this key's signature; only the owner's choice to pay them prevents a loss."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  name: PoolContract
  code: verified
  code_url: https://etherscan.io/address/0x95d978884a13c666708835105a9cbb9b6afd2436#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1253d017410edab9808c37fb746918b75e2daa9'
value:
  usd: 4995
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Pay every user back with dealRedemption before the signing key takes real code; the USDT held can't be paid by this code."
evidence_level: source
checks:
- id: key
  source: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  file: PoolContract.sol
  line: 966
  has: address constant private _key = address(0x90c48BfcfA1F52D9B3109091a98781188d12A598);
  says: the signing key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: redeem
  source: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  file: PoolContract.sol
  line: 1048
  has: 'require(ECDSA.recover(message, sign) == _key,"PTD: PROCEEDING");'
  says: redemption requires the recovered signer to be _key
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  file: PoolContract.sol
  line: 1061
  has: 'require(ECDSA.recover(message, sign) == _key,"PTD: PROCEEDING");'
  says: withdraw requires the recovered signer to be _key
  for:
  - evidence-1
  - justification
  - what
- id: deal
  source: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  file: PoolContract.sol
  line: 1024
  has: function dealRedemption(uint256 random,address token,address recive,uint256 amount) external onlyOwner{
  says: the owner can pay any recipient without a signature
  for:
  - justification
  - what
- id: owner
  call: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  fn: owner()(address)
  is: '0xe1253d017410edab9808c37fb746918b75e2daa9'
  says: the owner is set at the block
  for:
  - what
- id: keycode
  code: '0x90c48bfcfa1f52d9b3109091a98781188d12a598'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
- id: "who-sends"
  source: "0x95d978884a13c666708835105a9cbb9b6afd2436"
  file: "PoolContract.sol"
  line: 1060
  has: "bytes32 message = ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(address(this),\"INCOME\",random,nonce,token,amount,msg.sender)));"
  says: "withdraw acts for its sender: pool users send it with the signature"
  for:
  - what
  - justification
  - notes
- id: owner-pays
  call: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  data: '0x7dec78a500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000085d4780b73119b644ae5ecd22b376000000000000000000000000999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000005af3107a4000'
  from: '0xe1253d017410edab9808c37fb746918b75e2daa9'
  is: '0x'
  says: the owner pays a user in TUSD with no signature from the key
  for:
  - notes
  - what
  - justification
- id: usdt-stuck
  call: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  data: '0x7dec78a50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000f4240'
  from: '0xe1253d017410edab9808c37fb746918b75e2daa9'
  reverts: true
  says: 'the same call in USDT reverts: USDT returns no value from transfer, and the pool expects one'
  for:
  - notes
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95d978884a13c666708835105a9cbb9b6afd2436'
  is: '5000000000'
  says: the pool holds 5,000 USDT
  for:
  - notes
  - what
- id: redeem-transfer
  source: '0x95d978884a13c666708835105a9cbb9b6afd2436'
  file: PoolContract.sol
  line: 1053
  has: IERC20(token).transfer(msg.sender,amount);
  says: the signed redemption pays with the same transfer call, so it can't pay USDT either
  for:
  - notes
  - what
- id: "whose-money"
  source: "0x95d978884a13c666708835105a9cbb9b6afd2436"
  file: "PoolContract.sol"
  line: 1024
  has: "function dealRedemption(uint256 random,address token,address recive,uint256 amount) external onlyOwner{"
  says: "what the pool holds is paid back to its users"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95d97888, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PoolContract (verified): redemption and withdraw pay out only on a signature from a key constant
    in the code (line 966; plain, nonce 0), no setter, no ERC-1271: moved from rotate-signer-before-migrating to
    fixed-signer, INFORMATIONAL PQ-17. The owner''s dealRedemption/dealWithdrawIncome can pay anyone but are owner-only,
    so they do not replace the users'' path. Not paused; holds 5,000 USDT. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms redemption and withdraw require ECDSA.recover == constant _key with no setter, and owner-only dealRedemption/dealWithdrawIncome pay any recipient, so an INFORMATIONAL PQ-17 migration notice with liveness impact fits the rules."
  claims: "f1322ff3febff92b1c16934a5abbe6b6c9a1e2f40d58cb059b748f36919f7ab7"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redemption and withdraw require the constant key, the owner can pay via dealRedemption, and all payouts use IERC20.transfer which USDT does not return."
  claims: "6ce94d9b2b66eb51a2c8df9d662daa61d3fb9aeaef7a001f0348d2592098b6fa"
related: []
---

## What happens

Users get deposits and income from this pool only with a message signed by one key fixed in the code. If its account takes real code, these payouts stop and users can't make it vouch. The owner may pay them, but doesn't have to. The 5,000 USDT held is stuck already: the pool can't send USDT.

## Evidence

- [redemption and withdraw](https://etherscan.io/address/0x95d978884a13c666708835105a9cbb9b6afd2436#code) require ECDSA.recover of the signed message to equal the constant _key.

## Reviewer notes

### Mechanism

redemption (lines 1045-1056) and withdraw (1058-1065) build a message from the pool, a random value, the caller's nonce, token, amount and caller, recover it with OpenZeppelin ECDSA (ecrecover, all gas) and require it to equal _key, a constant (line 966). No setter exists; only a new deployment changes it. The owner can pay any recipient through dealRedemption and dealWithdrawIncome (lines 1019-1031) so what it can pay is not locked by the key. The 5,000 USDT held can't leave by any path, today or later: every payout calls IERC20.transfer and expects a returned value, which USDT doesn't give. The key's move changes nothing for it. Amended text: pool users lose the signed payout and can't make the key vouch; no function replaces the key: unfixed third-party (patterns.md PQ-17). Rated HIGH: deposits are behind the signature, and only an act of the live owner, which users can't force, gets them out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rotation function: _key is a constant and the contract has no setter (line 966)
- Ruled out: an ERC-1271 path: none, the result of ECDSA.recover is compared directly (line 1048)
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a normal precompile call (line 163)
- Ruled out: a direct call by the key holder for the same act: the signed functions pay msg.sender, and the owner-only payout path belongs to the owner, a different address

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: ran the owner's payout: it works in TUSD and reverts in USDT, so the USDT was stuck before any key moves (#6011).
- 2026-12-28: recorded whose money the contract holds (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH: the owner's choice to pay is no way out for users (census on #6039).
