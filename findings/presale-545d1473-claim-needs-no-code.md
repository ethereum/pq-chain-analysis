---
id: presale-545d1473-claim-needs-no-code
format: 2
title: "Buyers who move their account to code cannot claim their presale tokens"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a buyer moves its account to code; then claimToken refuses it, and only the owner can pay it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-21
block: 26679000
contract:
  address: "0x545d1473467c28882243927cd271acd872a8d317"
  name: "Presale"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x545d1473467c28882243927cd271acd872a8d317#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell buyers to claim their HABE tokens before they move their accounts to code; the owner can pay the rest."
evidence_level: onchain
checks:
- id: gate-require
  source: "0x545d1473467c28882243927cd271acd872a8d317"
  file: "updatedPresale.sol"
  line: 347
  has: "msg.sender.code.length == 0,"
  says: "claimToken refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: claim-gated
  source: "0x545d1473467c28882243927cd271acd872a8d317"
  file: "updatedPresale.sol"
  line: 345
  has: "function claimToken() external nonReentrant {"
  says: "claimToken is the entry that pays the recorded HABE claim"
  for:
  - what
  - evidence-1
  - action
- id: payout
  source: "0x545d1473467c28882243927cd271acd872a8d317"
  file: "updatedPresale.sol"
  line: 361
  has: "IERC20(HABE).safeTransfer(msg.sender, pending);"
  says: "claimToken pays the caller's recorded HABE claim"
  for:
  - what
  - evidence-1
  - notes
- id: start-claim
  source: "0x545d1473467c28882243927cd271acd872a8d317"
  file: "updatedPresale.sol"
  line: 396
  has: "IERC20(HABE).balanceOf(address(this)) >="
  says: "the owner must fund the contract with HABE before the claim opens"
  for:
  - notes
- id: owner-sweep
  source: "0x545d1473467c28882243927cd271acd872a8d317"
  file: "updatedPresale.sol"
  line: 410
  has: "IERC20(token).safeTransfer(to, balance);"
  says: "the owner's withdrawToken can pay any token balance to any address"
  for:
  - justification
  - notes
- id: claim-status
  call: "0x545d1473467c28882243927cd271acd872a8d317"
  fn: "claimStatus()(bool)"
  is: false
  says: "the claim has not started at the block"
  for:
  - what
  - evidence-3
  - notes
- id: token-sold
  call: "0x545d1473467c28882243927cd271acd872a8d317"
  fn: "tokenSold()(uint256)"
  is: 18357764980599999999999985
  says: "the presale recorded 18,357,764.98 HABE of claims"
  for:
  - what
  - evidence-3
  - notes
- id: habe-balance
  call: "0x1757cd0b3e7d8c3c8e7c02613960a52a5c2554ff"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x545d1473467c28882243927cd271acd872a8d317"
  is: 0
  says: "the contract holds no HABE at the block"
  for:
  - what
  - evidence-3
  - notes
- id: buyer-claim
  call: "0x545d1473467c28882243927cd271acd872a8d317"
  fn: "mapBuyInfo(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0x8cc22505687941aec66019c4f0d5d304482dd74b"
  is:
  - 624410461
  - 514402968166666666666664
  - 7033031318004449451905175
  - 0
  - 7925656026275715358076816
  - 0
  says: "buyer 0x8cc2 has 514,402.97 HABE bought and 7,033,031.32 HABE rewards recorded, none claimed"
  for:
  - evidence-2
  - notes
- id: claim-with-code
  call: "0x545d1473467c28882243927cd271acd872a8d317"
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
  call: "0x545d1473467c28882243927cd271acd872a8d317"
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
- id: owner-sweep-nonowner
  call: "0x545d1473467c28882243927cd271acd872a8d317"
  data: "0x3aeac4e10000000000000000000000001757cd0b3e7d8c3c8e7c02613960a52a5c2554ff0000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts: true
  says: "withdrawToken refuses an address other than the owner"
  for:
  - notes
- id: owner-sweep-usdt
  call: "0x545d1473467c28882243927cd271acd872a8d317"
  data: "0x3aeac4e1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b"
  from: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  is: "0x"
  says: "the owner can move the contract's token balance to the buyer with withdrawToken"
  for:
  - justification
  - notes
- id: owner-sweep-habe
  call: "0x545d1473467c28882243927cd271acd872a8d317"
  data: "0x3aeac4e10000000000000000000000001757cd0b3e7d8c3c8e7c02613960a52a5c2554ff0000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b"
  from: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  reverts_with: "No balance to withdraw"
  says: "the owner passes withdrawToken's owner check for HABE and stops only at the empty balance"
  for:
  - notes
- id: owner-code
  code: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
- id: owner-nonce
  nonce: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  is: 49
  says: "the owner's key has sent transactions"
  for:
  - notes
- id: rewards
  call: '0x545d1473467c28882243927cd271acd872a8d317'
  fn: rewardDistributed()(uint256)
  is: '359849874999999998976723360'
  says: 359,849,875.00 HABE of rewards is recorded on top of the tokens sold
  for:
  - evidence-3
  - notes
- id: buyer-reward
  call: '0x545d1473467c28882243927cd271acd872a8d317'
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at block 26,679,000 and the header facts match the tool. claimToken requires msg.sender.code.length == 0 and is the only function that pays a buyer's recorded HABE; withdrawToken lets the owner pay one after funding, which under the lead's 12-20 ruling keeps impact funds-locked. The claim is dormant (not open, no HABE held), not closed. Corrected in this reading: impact liveness to funds-locked."
  claims: "19fe5acb3875459c44e5cab4603b267a6fab66e646e9bded034fd748111a6b27"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the HABE total is tokens sold; buyers and rewards read from state."
  claims: "ff442b243c8910f06e3e215240468ac8fdcabc81fe41b145c051e99346561031"
related: []
---

## What happens

This presale recorded buyers' HABE claims and pays them in claimToken, which refuses a caller with code. The claim has not started and the contract holds no HABE; once funded and opened, a buyer whose account has moved to code cannot claim, though the owner can still pay it through withdrawToken.

## Evidence

- The verified [source](https://etherscan.io/address/0x545d1473467c28882243927cd271acd872a8d317#code) puts the caller code-size check on claimToken and pays the caller's recorded HABE with safeTransfer.
- Called from a contract, [claimToken](https://etherscan.io/address/0x545d1473467c28882243927cd271acd872a8d317#code) reverts with "Only externally owned accounts (EOA) are allowed"; from a codeless buyer it passes the check and stops at "Token claim has not started yet".
- The [presale](https://etherscan.io/address/0x545d1473467c28882243927cd271acd872a8d317#code) has recorded 18,357,764.98 HABE sold, with rewards owed on top, holds no HABE, and the owner can move any token with withdrawToken.

## Reviewer notes

### Mechanism

The verified source is updatedPresale.sol. claimToken (line 345) requires msg.sender.code.length == 0 (lines 346-349) and claimStatus (line 350), then pays pendingReward plus mapBuyInfo[msg.sender] tokenFromBuy, tokenFromReward and tokenFromAirdrop minus tokenClaimed with IERC20(HABE).safeTransfer(msg.sender, pending) (line 361). buyWithToken and buyWithETH carry the same code check. HABE is 0x1757cd0b3e7d8c3c8e7c02613960a52a5c2554ff. startClaim (lines 390-401) is onlyOwner and requires the contract's HABE balance to cover tokenSold + rewardDistributed + airdropDistributed. withdrawToken (lines 403-411) is onlyOwner and transfers the contract's whole balance of any token to any address, so the owner can pay a coded buyer after funding the contract; withdrawETH (lines 413-421) does the same for ETH. No other function transfers HABE to a buyer. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- Header facts: this address alone, at block 26,679,000; verified name Presale; owner 0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc (no code, 49 transactions); not a proxy, no upgrade selector; value $1 = 0.00036 ETH + 0.001 USDT.
- At block 26,679,000: claimStatus is false, tokenSold is 18,357,764.98 HABE, HABE balance is 0. Buyer 0x8cc22505687941aec66019c4f0d5d304482dd74b (no code, 371 transactions) has mapBuyInfo tokenFromBuy 514,402.97 HABE, tokenFromReward 7,033,031.32 HABE and tokenClaimed 0.
- claimToken from WETH reverts "Only externally owned accounts (EOA) are allowed"; from the buyer it reverts "Token claim has not started yet".
- withdrawToken from WETH reverts with the Ownable error; from the owner it reverts "No balance to withdraw" because the contract holds no HABE.
- Claims: mapBuyInfo and pendingReward read for every address in calls and events: 478 buyers are owed 1 HABE or more, 400,189,841 HABE with accrued rewards; 65 of them already have code or a delegation.

### History

- 2026-12-21: filed from #4208's ranking of #3514's inactive matches (PQ-26), read at block 26,679,000.
- 2026-12-21: second reading (#4295): impact liveness to funds-locked (the contract keeps the buyers' recorded claims; PQ-26 stays funds-locked even when the owner can pay out, the lead's ruling of 12-20).
- 2026-12-23: #4849: the HABE total is tokens sold; buyers and rewards read from state.
- 2026-12-24: #5097: at 26,690,000, 478 accounts; at 26,699,774, 65 are refused.
