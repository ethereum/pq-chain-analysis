---
id: contract-3fb287d2-claim-needs-no-code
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
  address: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  name:
  project:
  label:
  code: decompiled
  code_url: code/8598f180c7c8cae60e359229dbf1171428c901b0f57e884a55fb3a2e1fd1713e.sol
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
- id: gate
  bytecode: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  has: "333b15"
  says: "the runtime code reads the code size of the caller (CALLER, EXTCODESIZE, ISZERO) in three places"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  has: "4f6e6c7920454f41"
  says: "the runtime code carries the revert reason Only EOA"
  for:
  - what
  - evidence-1
- id: claim-selector
  bytecode: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  has: "634451d89f"
  says: "the dispatcher pushes the selector 0x4451d89f of claimToken"
  for:
  - what
  - evidence-1
- id: withdraw-token-selector
  bytecode: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  has: "633aeac4e1"
  says: "the dispatcher pushes the selector 0x3aeac4e1 of withdrawToken"
  for:
  - notes
- id: withdraw-eth-selector
  bytecode: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  has: "63690d8320"
  says: "the dispatcher pushes the selector 0x690d8320 of withdrawETH"
  for:
  - notes
- id: withdraw-reason
  bytecode: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  has: "4e6f2062616c616e636520746f207769746864726177"
  says: "the runtime code carries the revert reason No balance to withdraw"
  for:
  - notes
- id: claim-status
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  fn: "claimStatus()(bool)"
  is: false
  says: "the claim has not started at the block"
  for:
  - what
  - evidence-3
  - notes
- id: sale-status
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  fn: "saleStatus()(bool)"
  is: true
  says: "the sale is still marked active at the block"
  for:
  - notes
- id: token-sold
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  fn: "tokenSold()(uint256)"
  is: 3493540463825777857137
  says: "the presale recorded 3,493.54 HABE of claims"
  for:
  - what
  - evidence-3
  - notes
- id: habe-balance
  call: "0x1757cd0b3e7d8c3c8e7c02613960a52a5c2554ff"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  is: 0
  says: "the contract holds no HABE at the block"
  for:
  - what
  - evidence-3
  - notes
- id: buyer-claim
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  fn: "mapBuyInfo(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0x35dd7ef4dcf7ad16aeb076571d7526aba69b43e0"
  is:
  - 1188
  - 3397911798517585714284
  - 3855496909710328065039
  - 0
  - 159125266330271012139946425
  - 0
  says: "buyer 0x35dd has 3,397.91 HABE bought and 3,855.50 HABE rewards recorded, none claimed"
  for:
  - evidence-2
  - notes
- id: claim-with-code
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  data: "0x4451d89f"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Only EOA"
  says: "claimToken called from an address with code reverts at the code-size check"
  for:
  - action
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
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  data: "0x4451d89f"
  from: "0x35dd7ef4dcf7ad16aeb076571d7526aba69b43e0"
  reverts_with: "Token claim has not started yet"
  says: "claimToken from a codeless buyer passes the code-size check and stops at the claim status"
  for:
  - what
  - evidence-2
  - justification
- id: buyer-code
  code: "0x35dd7ef4dcf7ad16aeb076571d7526aba69b43e0"
  is: "empty"
  says: "the buyer's account has no code today"
  for:
  - evidence-2
- id: buyer-nonce
  nonce: "0x35dd7ef4dcf7ad16aeb076571d7526aba69b43e0"
  is: 22
  says: "the buyer's key has sent transactions"
  for:
  - notes
- id: start-claim-empty
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  data: "0xecbfc077"
  from: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  reverts_with: "Insufficient tokens"
  says: "the owner cannot open the claim while the contract holds no HABE"
  for:
  - notes
- id: owner-sweep-nonowner
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  data: "0x3aeac4e1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts: true
  says: "withdrawToken refuses an address other than the owner"
  for:
  - notes
- id: owner-sweep-usdt
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  data: "0x3aeac4e1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b"
  from: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  is: "0x"
  says: "the owner can move the contract's token balance to the buyer with withdrawToken"
  for:
  - action
  - justification
  - notes
- id: owner-sweep-habe
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  data: "0x3aeac4e10000000000000000000000001757cd0b3e7d8c3c8e7c02613960a52a5c2554ff0000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b"
  from: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  reverts_with: "No balance to withdraw"
  says: "the owner passes withdrawToken's owner check for HABE and stops only at the empty balance"
  for:
  - notes
- id: owner-withdraw-eth
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  data: "0x690d83200000000000000000000000008cc22505687941aec66019c4f0d5d304482dd74b"
  from: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  is: "0x"
  says: "the owner can send the contract's ETH to the buyer with withdrawETH"
  for:
  - justification
  - notes
- id: owner-code
  code: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  is: "empty"
  says: "the owner is an account without code"
  for:
  - notes
- id: no-name
  call: "0x3fb287d2b9a433c4cda02cd1622c48032a1eba90"
  fn: "name()(string)"
  reverts: true
  says: "the contract gives no name on chain; the one on Etherscan is in the notes, because CI cannot read it"
  for:
  - name
  - notes
- id: owner-nonce
  nonce: "0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc"
  is: 49
  says: "the owner's key has sent transactions"
  for:
  - notes
- id: rewards
  call: '0x3fb287d2b9a433c4cda02cd1622c48032a1eba90'
  fn: rewardDistributed()(uint256)
  is: '7966764000000000000000000'
  says: 7,966,764.00 HABE of rewards is recorded on top of the tokens sold
  for:
  - evidence-3
  - notes
- id: buyer-reward
  call: '0x3fb287d2b9a433c4cda02cd1622c48032a1eba90'
  fn: pendingReward(address)(uint256)
  args:
  - '0x35dd7ef4dcf7ad16aeb076571d7526aba69b43e0'
  is: '18989177929866750094124722'
  says: the buyer 0x35dd7ef4 has 18,989,177.93 HABE of rewards accrued beside its recorded claim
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at block 26,679,000 and the header facts match the tool. claimToken refuses a caller with code ('Only EOA') and is the only path that pays a buyer's recorded HABE; the owner's withdrawToken can pay one after funding it, which under the lead's 12-20 ruling keeps impact funds-locked. The claim is not open and no HABE is held, but the owner can fund and open it, so the path is dormant, not closed. Corrected in this reading: impact liveness to funds-locked; name PresaleFixedV8 and code verified, as the tool now reads them."
  claims: "a7c2bee254bea9a6226c4d491c1f10db0a0041244feb3355957b83983a1ecb5b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs at block 26,679,000 and the header facts match the tool. claimToken refuses a caller with code ('Only EOA') and is the only path that pays a buyer's recorded HABE; the owner's withdrawToken can pay one after funding it, which under the lead's 12-20 ruling keeps impact funds-locked. The claim is dormant, not closed. Corrected in this reading: impact liveness to funds-locked; name PresaleFixedV8 and code verified, as the tool now reads them; the action is backed by the code-size refusal and the owner's withdrawToken checks."
  claims: "ce0e7e10ca5365bd8885046c2a2ebfc980ee76da62d33f65b2c0b77f009e08f9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok without an explorer key: claimToken refuses a caller with code, a codeless buyer passes, the claim is not open and holds no HABE, and the owner can pay by withdrawToken; funds-lo"
  claims: "337ca8e4072f44339f111f8c470a91dd47d4ae04ca193be72af2d6c04a75627c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the HABE total is tokens sold; buyers and rewards read from state."
  claims: "9c33979f88e53dca7bd0ae7420ce68e7bba6f1809fe6d8af9b9fa3395996c0bf"
related: []
---

## What happens

This presale recorded buyers' HABE claims and pays them in claimToken, which refuses a caller with code. The claim has not started and the contract holds no HABE; once funded and opened, a buyer whose account has moved to code cannot claim, though the owner can still pay it through withdrawToken.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3fb287d2b9a433c4cda02cd1622c48032a1eba90#code) reads the caller's code size and carries the revert reason "Only EOA".
- Called from a contract, [claimToken](https://etherscan.io/address/0x3fb287d2b9a433c4cda02cd1622c48032a1eba90#code) reverts with "Only EOA"; from a codeless buyer it passes the check and stops at "Token claim has not started yet".
- The [presale](https://etherscan.io/address/0x3fb287d2b9a433c4cda02cd1622c48032a1eba90#code) has recorded 3,493.54 HABE sold, with rewards owed on top, holds no HABE, and the owner can move tokens with withdrawToken.

## Reviewer notes

### Mechanism

The code was read from its decompilation and its runtime bytecode. Etherscan has verified source for it, under the name PresaleFixedV8; CI cannot read that site, so the card rests on the bytecode and on calls. The dispatcher has a claimToken 0x4451d89f, buy functions 0x94dc9cf3 and 0x4ff53cdc, an owner token sweep 0x3aeac4e1 (withdrawToken), an owner ETH sweep 0x690d8320, and the owner's migration setters. The code reads CALLER EXTCODESIZE in claimToken and the buy functions and reverts "Only EOA" when the caller has code. claimToken then requires claimStatus and pays mapBuyInfo[msg.sender] tokenFromBuy, tokenFromReward and tokenFromAirdrop minus tokenClaimed with the HABE token 0x1757cd0b3e7d8c3c8e7c02613960a52a5c2554ff. startClaim 0xecbfc077 is onlyOwner and reverts "Insufficient tokens" while the contract holds no HABE. withdrawToken 0x3aeac4e1 and withdrawETH 0x690d8320 are onlyOwner and send the contract's token balance or ETH to any address, so the owner can pay a coded buyer after funding the contract. No other function transfers HABE to a buyer. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- Header facts: this address alone, at block 26,679,000; not a proxy, no upgrade selector; owner 0xf01bf89810d2f185a3c161f69ef5d7ced7f64bfc (no code, 49 transactions); value $1 = 0.00005 ETH + 1 USDT.
- At block 26,679,000: claimStatus is false, saleStatus is true, tokenSold is 3,493.54 HABE, HABE balance is 0. Buyer 0x35dd7ef4dcf7ad16aeb076571d7526aba69b43e0 (no code, 22 transactions) has mapBuyInfo tokenFromBuy 3,397.91 HABE, tokenFromReward 3,855.50 HABE and tokenClaimed 0.
- claimToken from WETH reverts "Only EOA"; from the buyer it reverts "Token claim has not started yet".
- withdrawToken from WETH reverts with the Ownable error; from the owner with USDT it succeeds, and with HABE it reverts "No balance to withdraw" because the contract holds no HABE. withdrawETH from the owner to the buyer succeeds, and startClaim from the owner reverts "Insufficient tokens".
- Claims: mapBuyInfo and pendingReward read for every address in calls and events: 5 buyers are owed 1 HABE or more (383 others have less), 253,236,844 HABE with accrued rewards; 1 of them already has code or a delegation.

### History

- 2026-12-21: filed from #4208's ranking of #3514's inactive matches (PQ-26), read at block 26,679,000.
- 2026-12-21: second reading (#4295): impact liveness to funds-locked (the contract keeps the buyers' recorded claims; PQ-26 stays funds-locked even when the owner can pay out, the lead's ruling of 12-20); name and code updated to the tool's reading (verified on Etherscan since filing).
- 2026-12-22: code verified to decompiled and the name left empty, because only Etherscan has the source and CI has no key for it. What the card claims is the same.
- 2026-12-23: #4849: the HABE total is tokens sold; buyers and rewards read from state.
