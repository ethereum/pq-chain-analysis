---
id: presale-a01a5bfa-claim-needs-no-code
format: 2
title: "Buyers who move their account to code cannot claim their presale tokens"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a buyer moves its account to code; then claimToken refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-21
block: 26679000
contract:
  address: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  name: "Presale"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7d76adb3c14c0e5d50abb9451291a0e06fd6b835"
value:
  usd: 16
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell buyers to claim their HABE tokens before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate-require
  source: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  file: "contracts/Presale.sol"
  line: 209
  has: "require(msg.sender.code.length == 0, \"Only externally owned accounts (EOA) are allowed\");"
  says: "claimToken refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: claim-gated
  source: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  file: "contracts/Presale.sol"
  line: 208
  has: "function claimToken() external nonReentrant {"
  says: "claimToken is the entry that pays the recorded HABE claim"
  for:
  - what
  - evidence-1
  - action
- id: payout
  source: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  file: "contracts/Presale.sol"
  line: 217
  has: "IERC20(HABE).safeTransfer(msg.sender, pending);"
  says: "claimToken pays the caller's recorded HABE claim"
  for:
  - what
  - evidence-1
  - notes
- id: start-claim
  source: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  file: "contracts/Presale.sol"
  line: 246
  has: "require(IERC20(HABE).balanceOf(address(this)) >= (tokenSold + rewardDistributed + airdropDistributed), \"Tokens is not available to start claim\");"
  says: "the owner must fund the contract with HABE before the claim opens"
  for:
  - notes
- id: sweep-scope
  source: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  file: "contracts/Presale.sol"
  line: 260
  has: "IERC20(USDC).safeTransfer(receiver, usdcBalance);"
  says: "the owner's withdrawFunds moves USDT, USDC and ETH only"
  for:
  - justification
  - notes
- id: claim-status
  call: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  fn: "claimStatus()(bool)"
  is: false
  says: "the claim has not started at the block"
  for:
  - what
  - evidence-3
  - notes
- id: sale-status
  call: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  fn: "saleStatus()(bool)"
  is: true
  says: "the sale is still marked active at the block"
  for:
  - notes
- id: token-sold
  call: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  fn: "tokenSold()(uint256)"
  is: 18316201348599999999999988
  says: "the presale recorded 18,316,201.35 HABE of claims"
  for:
  - what
  - evidence-3
  - notes
- id: habe-balance
  call: "0x1757cd0b3e7d8c3c8e7c02613960a52a5c2554ff"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  is: 0
  says: "the contract holds no HABE at the block"
  for:
  - what
  - evidence-3
  - notes
- id: buyer-claim
  call: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  fn: "mapBuyInfo(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is:
  - 623870822
  - 514223088499999999999997
  - 2673351661209808008679057
  - 0
  - 3930012852777808787089277
  - 0
  says: "buyer 0x8cc2 has 514,223.09 HABE bought and 2,673,351.66 HABE rewards recorded, none claimed"
  for:
  - evidence-2
  - notes
- id: claim-with-code
  call: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  data: "0x4451d89f"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Only externally owned accounts (EOA) are allowed"
  says: "claimToken called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: claim-without-code
  call: "0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5"
  data: "0x4451d89f"
  from: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  reverts_with: "Token claim has not started yet"
  says: "claimToken from a codeless buyer passes the code-size check and stops at the claim status"
  for:
  - what
  - evidence-2
  - justification
- id: buyer-code
  code: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is: "empty"
  says: "the buyer's account has no code today"
  for:
  - evidence-2
- id: buyer-nonce
  nonce: "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is: 371
  says: "the buyer's key has sent transactions"
  for:
  - notes
- id: owner-code
  code: "0x7d76adb3c14c0e5d50abb9451291a0e06fd6b835"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
- id: owner-nonce
  nonce: "0x7d76adb3c14c0e5d50abb9451291a0e06fd6b835"
  is: 424
  says: "the owner's key has sent transactions"
  for:
  - notes
- id: rewards
  call: '0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5'
  fn: rewardDistributed()(uint256)
  is: '105681625000000000000000000'
  says: 105,681,625.00 HABE of rewards is recorded on top of the tokens sold
  for:
  - evidence-3
  - notes
- id: buyer-reward
  call: '0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5'
  fn: pendingReward(address)(uint256)
  args:
  - '0x8cc22505687941aec66019c4f0d5d304482dd74b'
  is: '0'
  says: the buyer 0x8cc22505 has 0.00 HABE of rewards accrued beside its recorded claim
  for:
  - evidence-3
  - notes
sources:
- who: "skylenet:T-01a2992d-10f9-748f-a181-b290ce5f0c01, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at block 26,679,000 and the header facts match the tool. claimToken requires msg.sender.code.length == 0 and no other function transfers HABE (withdrawFunds moves only USDT, USDC and ETH), so a buyer with code cannot be paid; the claim is dormant, not closed. PQ-26, funds-locked, INFORMATIONAL; no correction."
  claims: "46d8b72c18f37a28b83c235479db7c582830f1569400fb68d9f3242379622e1c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the HABE total is tokens sold; buyers and rewards read from state."
  claims: "4efad36100f1d4baee47c81471efa756394f865b831a4cf5afe37d4c9deeafb3"
related: []
---

## What happens

This presale recorded buyers' HABE claims and pays them in claimToken, which refuses a caller with code. The claim has not started and the contract holds no HABE; once the owner funds it and opens the claim, a buyer whose account has moved to code cannot claim, and the owner cannot pay HABE out.

## Evidence

- The verified [source](https://etherscan.io/address/0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5#code) puts the caller code-size check on claimToken and pays the caller's recorded HABE with safeTransfer.
- Called from a contract, [claimToken](https://etherscan.io/address/0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5#code) reverts with "Only externally owned accounts (EOA) are allowed"; from a codeless buyer it passes the check and stops at "Token claim has not started yet".
- The [presale](https://etherscan.io/address/0xa01a5bfaae4cee91485abe9fdeafa74d0331ada5#code) has recorded 18,316,201.35 HABE sold, with rewards owed on top, holds no HABE, and the claim is not open.

## Reviewer notes

### Mechanism

The verified source is contracts/Presale.sol. claimToken (line 208) requires msg.sender.code.length == 0 (line 209) and claimStatus (line 210), then pays pendingReward plus mapBuyInfo[msg.sender] tokenFromBuy, tokenFromReward and tokenFromAirdrop minus tokenClaimed with IERC20(HABE).safeTransfer(msg.sender, pending) (line 217). buyWithUSDT, buyWithUSDC and buyWithETH carry the same code check. HABE is 0x1757cd0b3e7d8c3c8e7c02613960a52a5c2554ff. startClaim (lines 238-248) is onlyOwner and requires the contract's HABE balance to cover tokenSold + rewardDistributed + airdropDistributed. withdrawFunds (lines 250-268) is onlyOwner and moves only USDT, USDC and ETH; no function other than claimToken transfers HABE to a buyer. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- Header facts: this address alone, at block 26,679,000; verified name Presale; owner 0x7d76adb3c14c0e5d50abb9451291a0e06fd6b835 (no code, 424 transactions); not a proxy, no upgrade selector; value $16 = 0.01103 ETH + 0.1 USDT.
- At block 26,679,000: claimStatus is false, saleStatus is true, tokenSold is 18,316,201.35 HABE, HABE balance is 0, USDT balance is 0.1. Buyer 0x8cc22505687941aec66019c4f0d5d304482dd74b (no code, 371 transactions) has mapBuyInfo tokenFromBuy 514,223.0885 HABE, tokenFromReward 2,673,351.6612 HABE and tokenClaimed 0.
- claimToken from WETH reverts "Only externally owned accounts (EOA) are allowed"; from the buyer it reverts "Token claim has not started yet".
- withdrawFunds moves only USDT, USDC and ETH (lines 250-268); startClaim requires the HABE balance to cover the recorded claims (line 246).
- Claims: mapBuyInfo and pendingReward read for every address in calls and events: 519 buyers are owed 1 HABE or more, 226,315,058 HABE with accrued rewards; 65 of them already have code or a delegation.

### History

- 2026-12-21: filed from #4208's ranking of #3514's inactive matches (PQ-26), read at block 26,679,000.
- 2026-12-23: #4849: the HABE total is tokens sold; buyers and rewards read from state.
- 2026-12-24: #5097: at 26,690,000, 519 accounts; at 26,699,774, 65 are refused.
