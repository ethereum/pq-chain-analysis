---
id: zebeccard-b4f6e946-sender-gas-limits
format: 2
title: ZebecCard purchases with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Buyers' wallets set the gas limit; a real purchase 202 gas above the least that passes fails under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  name: ZebecCard
  code: verified
  code_url: https://etherscan.io/address/0xaa0878e38caeafc390876479f5a14c4705c7a54a#code
  proxy_of: '0xaa0878e38caeafc390876479f5a14c4705c7a54a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5f95d41554edcaff8b3b952590ca4045750f2080'
value:
  usd: 2373
  basis: held
activity: {}
impact: liveness
action: Have buyers' wallets, or the app that builds buyCardDirectV2 transactions, re-estimate gas after EIP-8151
  activates or pad tight limits.
evidence_level: executed
checks:
- id: recover
  source: '0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  file: contracts/ZebecCard.sol
  line: 1406
  has: address recoveredSigner = digest.recover(signature);
  says: _verifySignature recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  file: contracts/ZebecCard.sol
  line: 1407
  has: return recoveredSigner == admin;
  says: the recovered address must equal the stored admin
  for:
  - evidence-1
  - what
- id: v2-verify
  source: '0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  file: contracts/ZebecCard.sol
  lines:
  - 1418
  - 1449
  has: require(_verifySignature(digest, signature), "Invalid signature");
  says: buyCardDirectV2 requires the admin's signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - what
- id: setadmin
  source: '0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  file: contracts/ZebecCard.sol
  lines:
  - 508
  - 510
  has: admin = _admin;
  says: the owner can replace the admin
  for:
  - notes
- id: rec-gas
  bytecode: '0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  has: 60015afa
  at: 26538999
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - justification
  - what
- id: sel-v2
  selector: '0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  fn: buyCardDirectV2(uint256,uint256,uint256,string,string,bytes)
  at: 26538999
  says: today's implementation has buyCardDirectV2
  for:
  - evidence-3
- id: impl-block
  storage: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aa0878e38caeafc390876479f5a14c4705c7a54a'
  says: at the block the proxy ran 0xaa0878e3
  for:
  - notes
- id: impl-today
  storage: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  at: 26538999
  says: the proxy now runs 0xe7c0bb8f
  for:
  - evidence-1
  - evidence-3
- id: upgraded
  logs: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  topics:
  - '0x000000000000000000000000e7c0bb8f11b8aacc0d7200904add9e6490d47b32'
  from: 26484288
  to: 26484288
  count: 1
  says: the proxy was upgraded to 0xe7c0bb8f at block 26,484,288
  for:
  - evidence-3
- id: admin-block
  call: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  fn: admin()(address)
  is: '0x5f95d41554edcaff8b3b952590ca4045750f2080'
  says: at the block the admin was 0x5f95d415
  for:
  - notes
- id: admin-today
  call: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  fn: admin()(address)
  is: '0x742aa05ad5c51434abe1e5e9f376286c2a863005'
  at: 26538999
  says: the admin is now 0x742aa05a
  for:
  - what
- id: admin-code
  code: '0x742aa05ad5c51434abe1e5e9f376286c2a863005'
  is: empty
  at: 26538999
  says: the admin has no code, so its signatures recover today
  for:
  - what
- id: owner-today
  call: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  fn: owner()(address)
  is: '0xf6f1c0399c5a1a5e01f5498831dc7b4105302130'
  at: 26538999
  says: the owner is now 0xf6f1c039
  for:
  - notes
- id: tx
  tx: '0x9900d8295f6e37e7845262707baed0dddc307011f4a8b059445f8ceb93217d80'
  to: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  ok: true
  says: a real buyCardDirectV2 sent to this proxy, limit 188,796, gasUsed 186,151, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xcd0fdfbe5b54b9fce088d7b392ea4d30b1e0b904'
  is: empty
  says: 'the buyer is an EOA: its own wallet sets the gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: r-today
  replay: '0x9900d8295f6e37e7845262707baed0dddc307011f4a8b059445f8ceb93217d80'
  run: today
  ok: true
  says: the purchase succeeds replayed as sent, 186,151 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x9900d8295f6e37e7845262707baed0dddc307011f4a8b059445f8ceb93217d80'
  run: eip8151
  ok: false
  says: under EIP-8151 the same purchase fails at its limit of 188,796
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0xac6d32148148986fee8776f45d196474475022b990d2840d5857df104dc6e6a6'
  to: '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  ok: true
  says: a buyCardDirectV2 after the upgrade, limit 188,796, gasUsed 186,151, succeeded
  for:
  - action
  - evidence-3
- id: sender2-code
  code: '0xd994e1e875fb5ce86667cc2245c0c8cc629926a6'
  is: empty
  at: 26534812
  says: 'that buyer is an EOA: its own wallet sets the gas limit'
  for:
  - action
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4f6e946e12200f4e0ba3b352b8dbf0a66635b53'
  is: '2373317170'
  says: the proxy holds 2,373.32 USDC
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4f6e946, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (ZebecCard proxy; the failing transaction''s contract): buyCardDirectV2
    recovers the cold admin with no fixed gas; 0x9900d829 and, after the 2026-11-22 upgrade to identical code, 0xac6d3214
    had limits 202 above the least that passes (author''s and refuter''s bisects); the replay fails under EIP-8151.
    LOW PQ-18, liveness, candidate (no more-gas run). Refuter agreed (noted later purchases with no margin).'
related: []
---

## What happens

ZebecCard's buyCardDirectV2 sells a card only with a signature of its stored admin, recovered with ECDSA; the code fixes no gas amount for the recovery. A real purchase with a limit 202 above the least that passes succeeds today and fails under EIP-8151.

## Evidence

- [buyCardDirectV2](https://etherscan.io/address/0xe7c0bb8f11b8aacc0d7200904add9e6490d47b32#code) recovers the signature with ECDSA and requires it to equal the stored admin.
- [A real purchase](https://etherscan.io/tx/0x9900d8295f6e37e7845262707baed0dddc307011f4a8b059445f8ceb93217d80) with a 188,796 gas limit, 202 above the least that passes, succeeds replayed today and fails under EIP-8151.
- [A purchase after the upgrade](https://etherscan.io/tx/0xac6d32148148986fee8776f45d196474475022b990d2840d5857df104dc6e6a6) runs today's code with the same limit, again 202 above the least that passes.

## Reviewer notes

### Mechanism

buyCardDirectV2 (ZebecCard.sol lines 1418-1492) hashes the caller, USDC, amount, fee, validUntil and the caller's nonce, and requires _verifySignature (line 1449). _verifySignature (lines 1402-1408) calls ECDSA.recover (plain ecrecover, ECDSA.sol line 142) and compares the result with the stored admin. Solidity's ecrecover is a STATICCALL to address 1 given GAS (bytes 60015afa), so the code fixes no gas amount. The admin is only read from storage before the recovery and the transactions carry no access list, so under EIP-8151 its recovery is cold and costs 3,100 more. The proxy ran 0xaa0878e3 at block 26,438,999 and was upgraded at block 26,484,288 to 0xe7c0bb8f, whose verified source is the same file for file; the admin moved from 0x5f95d415 to 0x742aa05a (no code), and the owner, who can replace it with setAdmin (lines 508-510), is 0xf6f1c039. Margins are eth_call bisects at the block before each transaction, from its sender with the same calldata and value 0: 0x9900d829 (block 26,435,614, sender 0xcd0fdfbe, an EOA) limit 188,796, least that passes 188,594; replayed it uses 186,151 today and reverts under EIP-8151. 0xac6d3214 (block 26,534,813, sender 0xd994e1e8, an EOA, today's code) limit 188,796, least that passes 188,594. 0xbe6625e7 (block 26,534,827): 630 above. Purchases found after the upgrade (CardPurchased logs to block 26,538,999): 8, six of them buyCardDirectV2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to address 1 given GAS (60015afa in the running code).
- Ruled out: a path closed since the block: the proxy runs 0xe7c0bb8f with the same verified source, its admin is set to an account without code, and buyCardDirectV2 purchases continued.
- Ruled out: a bundled signature: 0x9900d829 and 0xac6d3214 are buyers' direct calls; only the admin's signature is checked.
- Ruled out: a claim about every purchase: limits more than 3,100 above the least that passes, and estimates made after activation, pass.
- Ruled out: the admin's migration notice is a separate matter.
- Ruled out: whose: the 2,373.32 USDC is only shown under the owner's control; left unset.

### Questions

- Replay 0x9900d8295f6e37e7845262707baed0dddc307011f4a8b059445f8ceb93217d80 with run eip8151_more_gas: only today and eip8151 exist, so that more gas fixes it rests on the code forwarding all but 1/64 of the remaining gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
