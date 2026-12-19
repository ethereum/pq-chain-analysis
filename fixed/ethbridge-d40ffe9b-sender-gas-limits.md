---
id: ethbridge-d40ffe9b-sender-gas-limits
format: 2
title: EthBridge vouchers redeemed with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: The sender sets its gas limit; a real bridgeIn 957 gas above the least that passes runs out under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  project: trac-network
  name: EthBridge
  code: verified
  code_url: https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code
  copies: 2
  family: 496eb5b12890594133571ccc9bb31aba
  upgradeable: 'no'
value:
  usd: 9238
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Re-estimate bridgeIn gas limits under EIP-8151; a voucher whose bridgeIn ran out of gas stays unredeemed
  and can be sent again.
evidence_level: executed
checks:
- id: rec
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1714
  has: address signer = ECDSA.recover(messageHash, signature);
  says: bridgeIn recovers the voucher signature with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1715
  has: if (signer != CANISTER) revert AddressMismatch(CANISTER, signer);
  says: the recovered address must be CANISTER
  for:
  - evidence-1
  - what
- id: canister
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1667
  has: address immutable public CANISTER;
  says: CANISTER is immutable
  for:
  - what
- id: pay
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1723
  has: SafeERC20.safeTransfer(ERC20(token), account, amountToBridge);
  says: bridgeIn then pays the voucher's account
  for:
  - what
- id: redeemed
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  lines:
  - 1710
  - 1712
  has: revert VoucherAlreadyRedeemed(messageHash);
  says: only a voucher already marked redeemed is refused
  for:
  - action
- id: mark
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1720
  has: bridgedTokens[messageHash] = true;
  says: a voucher is marked inside bridgeIn, so a reverted call leaves it unmarked
  for:
  - action
- id: gas
  bytecode: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  has: 6020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - evidence-1
  - what
- id: cancode
  code: '0x0cd939706e49d8efe297cafc365f1d4a6d9622ca'
  is: empty
  says: the CANISTER key has no code
  for:
  - what
- id: tx
  tx: '0x839e0f56d1d115202f346503393f47f13760c6ea724c7800518d32e43de1fe17'
  to: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  ok: true
  says: a real bridgeIn, limit 95,184, gasUsed 94,227, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x77feaca3557d8e5133da707023afc9181bb68010'
  is: empty
  says: 'the sender has no code: it set its own gas limit'
  for:
  - evidence-2
  - justification
- id: call-before
  call: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  data: '0x89ca0f2f00000000000000000000000077feaca3557d8e5133da707023afc9181bb680100000000000000000000000000000000000000000000000000000000489563f00000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e70b97c89b03f9011fdc20f2d6052533ca76a7cc638eae547e90f36738cb685f1682fefa8277b04064b65f078199587adbb02065b7791556b132f4a811f38a821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x77feaca3557d8e5133da707023afc9181bb68010'
  at: 26416862
  is: 0x
  says: the same bridgeIn from the same sender succeeds as a call at block 26,416,862
  for:
  - justification
  - what
- id: r-today
  replay: '0x839e0f56d1d115202f346503393f47f13760c6ea724c7800518d32e43de1fe17'
  run: today
  ok: true
  says: the bridgeIn succeeds replayed as sent, 94,227 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x839e0f56d1d115202f346503393f47f13760c6ea724c7800518d32e43de1fe17'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas at its 95,184 limit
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
- id: team
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1605
  has: '@author Leonardo Cardoso - <leonardo.cardoso@trac.network>'
  says: the contract's author line gives a trac.network address
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d40ffe9b, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: EthBridge (2 addresses): bridgeIn recovers the CANISTER key (cold, +3,100) with no fixed gas; bridgeIn
    0x839e0f56, sent by the voucher''s own account (no code), had a 95,184 limit, 957 above the least that passes
    (author''s and refuter''s bisects), and runs out of gas in the EIP-8151 replay; a reverted voucher stays redeemable.
    LOW PQ-18, liveness, candidate (no more-gas run). Refuter agreed with no objection.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "4bcb3b5c81add1f080e257c44183f628c65e61d1ab62c90d5dce118aed2fd3e7"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trac-network: EthBridge.sol:1605 reads \"@author Leonardo Cardoso - <leonardo.cardoso@trac.network>\"; 12 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "47402efc675842d6bba86513f92e4f7fa91fafe808a2ccb2a3ac9db393bf2438"
related: []
---

## What happens

EthBridge pays out a voucher when its signature recovers, by ECDSA, to the immutable CANISTER key; the code fixes no gas amount for the recovery. A real bridgeIn sent 957 gas above the least that passes runs out of gas replayed under EIP-8151; it succeeds today.

## Evidence

- [bridgeIn](https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code) recovers the voucher signature with ECDSA, calling ecrecover with no fixed gas amount.
- [A real bridgeIn](https://etherscan.io/tx/0x839e0f56d1d115202f346503393f47f13760c6ea724c7800518d32e43de1fe17) sent with a 95,184 limit succeeds replayed today and runs out of gas under EIP-8151.

## Reviewer notes

### Mechanism

bridgeIn(account, value, token, nonce, signature) (EthBridge.sol lines 1696-1726) is open to any caller: it hashes the voucher, rejects one already redeemed (line 1710), recovers the signature with OpenZeppelin ECDSA (line 1714), requires the immutable CANISTER 0x0cd939706e49d8efe297cafc365f1d4a6d9622ca (line 1715), marks the voucher (line 1720) and pays the account (line 1723). The recovery compiles to a STATICCALL to address 1 given GAS. CANISTER is read from code, not touched before, so its recovery is cold: 3,100 more under EIP-8151. Transaction 0x839e0f56d1d115202f346503393f47f13760c6ea724c7800518d32e43de1fe17 (block 26,416,863) from 0x77feaca3557d8e5133da707023afc9181bb68010 (no code), the voucher's own account, redeemed USDT with limit 95,184 and gasUsed 94,227. An eth_call of the same calldata from the same sender at block 26,416,862 passes at 94,227 gas and fails at 94,226 (bisected; not re-runnable as a check), so the limit was 957 above the least that passes, below the 3,100 a cold recovery adds. The replay at its own position runs out of gas under EIP-8151 alone, also with the signer delegated.

### Checks

- Team: line 1605 of EthBridge.sol in the verified source reads "@author Leonardo Cardoso - <leonardo.cardoso@trac.network>".
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in code: the only STATICCALL to address 1 is given GAS (bytes 855afa); the other CALL is the token transfer.
- Ruled out: a signature refusal rather than gas: CANISTER has no code, and the eip8151 run fails with OutOfGasError at the full limit.
- Ruled out: the canister key's migration notice is the separate card ethbridge-d40ffe9b-fixed-signer; not folded here.
- Ruled out: the family's other address: the study puts all of the family's value at this one and reports no window calls for the other; not re-read here.

### Questions

- Replay 0x839e0f56d1d115202f346503393f47f13760c6ea724c7800518d32e43de1fe17 with run eip8151_more_gas: the dossier has only today, eip8151 and the signer runs, so that a higher limit fixes it rests on the eth_call bisect and on the recovery taking no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
