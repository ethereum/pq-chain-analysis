---
id: crowdsale-07c4ff9c-fixed-gas-recovery
format: 2
title: Token sale's winner draw can never complete once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: Its random-number proof check gets a fixed 3,000 gas, too little under EIP-8151, and the code cannot
  change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  name: Crowdsale
  code: verified
  code_url: https://etherscan.io/address/0x07c4ff9ce6fe629d41a091b047629427caf4f342#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the reward tokens with withdrawTokens and run any draw on a new contract; this one cannot change.
evidence_level: source
checks:
- id: fixed-gas
  source: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  file: Crowdsale.sol
  line: 1176
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile is called with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-code
  bytecode: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  has: 6001610bb8f1
  says: the deployed code calls address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: verify-sig
  source: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  file: Crowdsale.sol
  lines:
  - 1014
  - 1018
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: the proof's signatures are checked only by comparing the recovered address with the key's
  for:
  - what
- id: callback
  source: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  file: Crowdsale.sol
  lines:
  - 1524
  - 1525
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: the oracle's callback acts only when the proof verifies
  for:
  - evidence-2
  - what
- id: seed-set
  source: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  file: Crowdsale.sol
  line: 1543
  has: isRandomSeedSet = true;
  says: the random seed is set only in the verified branch of the callback
  for:
  - evidence-2
  - what
- id: find-winners
  source: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  file: Crowdsale.sol
  line: 1376
  has: require(msg.sender == wallet && isRandomSeedSet && !areWinnersFound);
  says: winners can be drawn only after the seed is set
  for:
  - evidence-2
- id: end-ico
  source: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  file: Crowdsale.sol
  line: 1367
  has: require(msg.sender == wallet && started && lastIndex >= numberOfWinners);
  says: the draw is requested by the wallet once there are as many buyers as winners
  for:
  - what
- id: last-index
  call: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  fn: lastIndex()(uint256)
  is: 0
  says: no buyer has been recorded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: tokens
  call: '0xb50902ba2f7f71b203e44bf766f4a5cee98f45ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  is: 500000000000000000000000000
  says: the contract holds the sale's reward tokens
  for:
  - whose
- id: withdraw-tokens
  source: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  file: Crowdsale.sol
  lines:
  - 1514
  - 1516
  has: tokenReward.transfer(wallet, _amount);
  says: the wallet can take the reward tokens out
  for:
  - action
  - whose
- id: wallet
  call: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  fn: wallet()(address)
  is: '0xbaca637033cfc458505b6c694184deb1d1294a94'
  says: the sale's wallet, which runs it
  for:
  - action
- id: wallet-nonce
  nonce: '0xbaca637033cfc458505b6c694184deb1d1294a94'
  is: 9
  says: the wallet has sent transactions
  for:
  - action
- id: wallet-code
  code: '0xbaca637033cfc458505b6c694184deb1d1294a94'
  is: empty
  says: the wallet is a key-held account
  for:
  - action
- id: no-proxy
  storage: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x07c4ff9ce6fe629d41a091b047629427caf4f342'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: oraclize-1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Oraclize callback sender count at block 12,000,000
  for:
  - what
- id: oraclize-1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: oraclize-2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender at block 13,000,000
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the second sender at block 14,000,000 (January 2022)
  for:
  - what
- id: oraclize-2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since January 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-07c4ff9c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Crowdsale lottery that checks the Oraclize random-number proof with an ecrecover given a fixed
    3,000 gas and ignores the call''s success; under EIP-8151 no proof verifies, the seed is never set and winners
    are never drawn. PQ-14 with no update path (not a proxy, no upgrade): CRITICAL from MEDIUM by the fixed-gas
    rule; impact liveness, since the wallet can call lotteryFailed for refunds and withdraw its reward tokens. Dormant
    (no buyer yet, no callback sender registered) but not closed for good: the connector''s admin can register one.
    Refuter agrees.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed 3,000-gas ecrecover in the proof check (source line and bytecode 6001610bb8f1), no proxy or upgrade; all checks pass at the block"
  claims: "180e14a428155a68558d00369409ecbc02cce6a241b8144997c99a103cf87cf1"
related: []
---

## What happens

This sale picks 50 winners from a random number an oracle sends back, after checking its proof with a fixed 3,000 gas per signature. Under EIP-8151 every proof fails and no draw happens. Nobody has bought yet, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [verified source](https://etherscan.io/address/0x07c4ff9ce6fe629d41a091b047629427caf4f342#code) calls the signature check with 3,000 gas; the deployed code does the same.
- The [callback](https://etherscan.io/address/0x07c4ff9ce6fe629d41a091b047629427caf4f342#code) sets the random seed only when the proof verifies; the winners can be drawn only after that.

## Reviewer notes

### Mechanism

endIco (line 1367, wallet only, needs 50 buyers) asks Oraclize for a Ledger-proven random number. __callback (lines 1524-1544) checks the proof with oraclize_randomDS_proofVerify__returnCode; verifySig (lines 1014-1018) recovers through safer_ecrecover, which calls 0x01 with a constant 3,000 gas (line 1176; bytecode 6001610bb8f1). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the output buffer still holds the hash, the address compared is not the key's, and verification returns false. The callback then does nothing: isRandomSeedSet stays false, so findWinners (line 1376) and sendOutEther (line 1389) can never run. Step 4 deletes the query's commitment before the signature check, so each query fails once; the wallet can ask again but every proof fails the same way. The wallet can still call lotteryFailed (line 1408) so that buyers withdraw their contributions (line 1415), and withdrawTokens (lines 1514-1516) returns the reward tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 implementation slot is empty and the code has no upgradeTo; the wallet can change only the price and the wallet address.
- Ruled out: an ERC-1271 or second path for the proof: verifySig has only the two ecrecover attempts (lines 1014-1018).
- Ruled out: a closed path: at the block the sale is still open (started is true), the contract holds 5e26 reward-token units, and the wallet is an account with no code that has sent 9 transactions, so buyers and a draw remain possible.
- Ruled out: funds locked: the contract holds no ETH, and if buyers arrive, the wallet can declare the lottery failed so they withdraw their contributions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
