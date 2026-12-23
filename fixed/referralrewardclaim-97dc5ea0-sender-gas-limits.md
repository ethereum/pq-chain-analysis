---
id: referralrewardclaim-97dc5ea0-sender-gas-limits
format: 2
title: ReferralRewardClaim claims with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Claimants' wallets set the gas limit; a real claim with 936 gas of margin fails under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  name: ReferralRewardClaim
  code: verified
  code_url: https://etherscan.io/address/0x97dc5ea031f0424e3a8994a66316c736bb99d8f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcde1efd73175ed0e36d3db86c323ef3480389378'
value:
  usd: 2994
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Have claimants' wallets, or whatever builds claimReward transactions, re-estimate gas after EIP-8151 activates
  or pad tight limits.
evidence_level: executed
checks:
- id: recover
  source: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  file: remittixclaim.sol
  line: 63
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: recoverSigner recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  file: remittixclaim.sol
  line: 37
  has: require(recovered == signer, "Invalid signature");
  says: claimReward requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - what
- id: token
  source: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  file: remittixclaim.sol
  line: 42
  has: rewardToken.safeTransfer(msg.sender, amount);
  says: a passing claim pays rewardToken to the caller
  for:
  - what
- id: rec-gas
  bytecode: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  has: 60809060015afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  fn: signer()(address)
  is: '0x54cf128c53b8d9c001d4fd1294151bdf1de30843'
  says: the stored signer is 0x54cf...0843
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x54cf128c53b8d9c001d4fd1294151bdf1de30843'
  is: empty
  says: the signer has no code, so its signatures recover today
  for:
  - what
- id: usdt-addr
  call: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  fn: rewardToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the reward token is USDT
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  is: '2996635162'
  says: the contract holds 2,996.64 USDT
  for:
  - notes
- id: owner
  call: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  fn: owner()(address)
  is: '0xcde1efd73175ed0e36d3db86c323ef3480389378'
  says: the owner is 0xcde1...9378
  for:
  - notes
- id: tx
  tx: '0xb1936595af466fb47b3201d92c90ca443176b36bbb6a1920deb90d2b240c15af'
  to: '0x97dc5ea031f0424e3a8994a66316c736bb99d8f7'
  ok: true
  says: a real claimReward sent to this contract, limit 89,820, gasUsed 88,884, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xbfbd674687ceeaf584faa4470072a0b260703d0a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the claimant is an EOA with an EIP-7702 delegation: its own wallet sets the gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: r-today
  replay: '0xb1936595af466fb47b3201d92c90ca443176b36bbb6a1920deb90d2b240c15af'
  run: today
  ok: true
  says: the claim succeeds replayed as sent, 88,884 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xb1936595af466fb47b3201d92c90ca443176b36bbb6a1920deb90d2b240c15af'
  run: eip8151
  ok: false
  says: under EIP-8151 the same claim fails at its limit of 89,820
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-97dc5ea0, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ReferralRewardClaim: claimReward recovers the stored signer (cold, +3,100) with no fixed gas; claim
    0xb1936595 (sender''s own wallet, EIP-7702 account) had a limit 936 above the least that passes (author''s and
    refuter''s bisects) and fails in the EIP-8151 replay; path still in use. LOW PQ-18, liveness, candidate (no
    more-gas run); whose unset (only owner control shown). Refuter agreed with no objection.'
related: []
---

## What happens

ReferralRewardClaim pays a USDT reward only with a signature of its stored signer, recovered with ecrecover; the code fixes no gas amount for the recovery. A real claim whose gas limit was 936 above the least that passes succeeds today and runs out of gas under EIP-8151.

## Evidence

- [claimReward](https://etherscan.io/address/0x97dc5ea031f0424e3a8994a66316c736bb99d8f7#code) recovers the signature with ecrecover and requires it to equal the stored signer.
- [A real claim](https://etherscan.io/tx/0xb1936595af466fb47b3201d92c90ca443176b36bbb6a1920deb90d2b240c15af) with an 89,820 gas limit, 936 above the least that passes, succeeds replayed today and runs out of gas under EIP-8151.

## Reviewer notes

### Mechanism

claimReward (remittixclaim.sol, lines 27-45) builds a hash of the caller, amount and nonce, recovers it in recoverSigner (line 63, ecrecover) and requires the result to equal signer (line 37), then pays rewardToken (USDT) to the caller. Solidity's ecrecover is a STATICCALL to address 1 given GAS (bytes 60809060015afa), so the code fixes no gas amount. The stored signer 0x54cf128c53b8d9c001d4fd1294151bdf1de30843 has no code and is only read from storage, never touched as an account, so under EIP-8151 its recovery is cold and costs 3,100 more. Transaction 0xb1936595 (block 26,406,778) is 0xbfbd674687ceeaf584faa4470072a0b260703d0a (an EOA with an EIP-7702 delegation to 0x63c0c19a...e32b) calling claimReward directly, value 0, empty access list, gas limit 89,820, gasUsed 88,884. Author's bisect with eth_call at block 26,406,777 from the same sender, same calldata and value 0: 88,884 passes, 88,883 fails, so the limit was 936 above the least that passes, below the 3,100 added. The dossier's replay agrees: today ok (88,884), eip8151 reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given all but 1/64 of the remaining gas (bytes 60809060015afa).
- Ruled out: a bundled signature in 0xb1936595: it is the sender's direct call of claimReward; the only signature checked is the stored signer's.
- Ruled out: a claim about every claim: only the replayed claim's margin is measured; limits more than 3,100 above the least that passes, and estimates made after activation, pass.
- Ruled out: the signer's migration notice is the separate card referralrewardclaim-97dc5ea0-rotate-signer-before-migrating, not folded here.
- Ruled out: whose: the 2,996.64 USDT held is paid to claimants and the owner 0xcde1efd7...9378 can withdraw it with withdrawTokens; that shows control, not whose money it is, so whose is left unset.

### Questions

- Replay 0xb1936595af466fb47b3201d92c90ca443176b36bbb6a1920deb90d2b240c15af with run eip8151_more_gas: the dossier has only today and eip8151, so the gas this claim needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
