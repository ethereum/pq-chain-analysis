---
id: nescrowexchangeservice-1860d43a-own-signature-only-exit
format: 2
title: Nescrow Exchange depositors whose accounts take real code cannot trade
status: confirmed
severity: INFORMATIONAL
justification: Works until a depositor's account takes real code; an admin sends the signed calls, so the depositor
  cannot vouch.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  name: NescrowExchangeService
  code: verified
  code_url: https://etherscan.io/address/0x1860d43a2a1b9b03907eb6a6b92ce256694dd315#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell depositors to finish signed trades and transfers before their accounts take real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: admin-gate
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 46
  has: require(msg.sender == owner || admins[msg.sender]);
  says: onlyAdmin admits only the owner or an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-gate
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 266
  - 271
  has: ) external onlyAdmin {
  says: trade can be sent only by the owner or an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay-gate
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 315
  - 320
  has: ) external onlyAdmin {
  says: exchangeAndPay can be sent only by the owner or an admin
  for:
  - evidence-1
  - what
- id: tips-gate
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 355
  - 360
  has: ) external onlyAdmin {
  says: tradeWithTips can be sent only by the owner or an admin
  for:
  - evidence-1
  - what
- id: transfer-gate
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 135
  - 136
  has: external onlyAdmin {
  says: transfer can be sent only by the owner or an admin
  for:
  - action
  - evidence-1
  - what
- id: transfertips-gate
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 120
  - 121
  has: external onlyAdmin {
  says: transferTips can be sent only by the owner or an admin
  for:
  - evidence-1
  - what
- id: wadmin-gate
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 148
  - 149
  has: external onlyAdmin {
  says: withdrawByAdmin can be sent only by the owner or an admin
  for:
  - evidence-1
  - what
- id: trade-maker
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 280
  has: == addresses[0]);
  says: trade requires the maker's ecrecover signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 287
  has: == addresses[1]);
  says: trade requires the taker's ecrecover signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay-maker
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 329
  has: == addresses[0]);
  says: exchangeAndPay requires the exchanger's ecrecover signature
  for:
  - evidence-1
  - what
- id: pay-user
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 336
  has: == addresses[1]);
  says: exchangeAndPay requires the paying user's ecrecover signature
  for:
  - evidence-1
  - what
- id: tips-maker
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 371
  has: == addresses[0]);
  says: tradeWithTips requires the maker's ecrecover signature
  for:
  - evidence-1
  - what
- id: tips-taker
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 380
  has: == addresses[1]);
  says: tradeWithTips requires the taker's ecrecover signature
  for:
  - evidence-1
  - what
- id: transfer-sig
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 141
  has: == fromUser);
  says: transfer requires the depositor's ecrecover signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tips-sig
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 126
  has: == fromUser);
  says: transferTips requires the depositor's ecrecover signature
  for:
  - evidence-1
  - what
- id: wadmin-sig
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 153
  has: == user);
  says: withdrawByAdmin requires the depositor's ecrecover signature
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 96
  has: increaseBalance(msg.sender, address(0), amount);
  says: a deposit is credited to the user who sends it
  for:
  - what
- id: withdraw
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 162
  - 169
  has: require(reduceBalance(msg.sender, token, amount));
  says: withdraw pays the caller from its own balance, with no signature
  for:
  - action
  - evidence-2
  - what
- id: withdraw-window
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 165
  has: require(tradesLocked[msg.sender] > block.number);
  says: withdraw needs the caller's own trades lock to be running
  for:
  - evidence-2
  - what
- id: lock-set
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 242
  - 246
  has: tradesLocked[user] = block.number + 20000;
  says: tradesLock opens a 20,000-block window for the caller alone
  for:
  - action
  - evidence-2
  - what
- id: send
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 192
  has: return user.send(toTokenAmount(address(0), amount));
  says: ETH leaves withdraw by a 2,300-gas send
  for:
  - notes
- id: name
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  line: 71
  has: 'name: "Nescrow Exchange",'
  says: the contract's signing domain names Nescrow Exchange
  for:
  - notes
- id: set-admin
  source: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  file: NescrowExchangeService.sol
  lines:
  - 89
  - 91
  has: admins[admin] = isAdmin;
  says: the owner sets admins; the function emits no event
  for:
  - notes
- id: no-1271
  selector: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the runtime code
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  fn: upgradeTo(address)
  absent: true
  says: the upgradeTo selector is not in the runtime code
  for:
  - notes
- id: no-upgrade2
  selector: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the upgradeToAndCall selector is not in the runtime code
  for:
  - notes
- id: owner
  call: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  fn: getOwner()(address)
  is: '0xBD25C99a13bb0C64F76EE03a43a4063937a7878B'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xbd25c99a13bb0c64f76ee03a43a4063937a7878b'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: owner-idle-then
  nonce: '0xbd25c99a13bb0c64f76ee03a43a4063937a7878b'
  at: 8200000
  is: 15
  says: the owner had sent 15 transactions by block 8,200,000 (July 2019)
  for:
  - what
- id: owner-idle-now
  nonce: '0xbd25c99a13bb0c64f76ee03a43a4063937a7878b'
  is: 15
  says: the owner has still sent 15 at the block
  for:
  - what
- id: admin-on
  call: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  fn: admins(address)(bool)
  args:
  - '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  is: true
  says: this account is an admin at the block
  for:
  - evidence-3
  - what
- id: admin-eoa
  code: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  is: empty
  says: that admin's account has no code
  for:
  - evidence-3
  - what
- id: admin-idle-then
  nonce: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  at: 9500000
  is: 63
  says: the named admin had sent 63 transactions by block 9,500,000 (17 February 2020)
  for:
  - evidence-3
  - what
- id: admin-idle-now
  nonce: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  is: 63
  says: the named admin has still sent 63 at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: code
  code: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  is: contract
  bytes: 13741
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: signed-ok
  call: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  data: '0xfcfe6af100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001b5cae281a48f52826f192210316b4ba3191b81afeb890b463734fc11f328771fb2404db3e93e1c8857bcc86f4ac6c0ebcea0aae3e683c4249e6de6a03df615cc4'
  from: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  override:
    '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315':
      stateDiff:
        '0xa546eacc2e5b7117ad1339c2af5715c25903db07da226315d74142c32ff53b25': '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: 0x
  says: at the block, a transfer signed by the depositor passes when the admin sends it
  for:
  - evidence-1
- id: user-refused
  call: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  data: '0xfcfe6af100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001b5cae281a48f52826f192210316b4ba3191b81afeb890b463734fc11f328771fb2404db3e93e1c8857bcc86f4ac6c0ebcea0aae3e683c4249e6de6a03df615cc4'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315':
      stateDiff:
        '0xa546eacc2e5b7117ad1339c2af5715c25903db07da226315d74142c32ff53b25': '0x000000000000000000000000000000000000000000000000000000000000000a'
  reverts: true
  says: the same transfer reverts when the depositor sends it itself
  for:
  - evidence-1
- id: wrong-sig
  call: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  data: '0xfcfe6af100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001b5cae281a48f52826f192210316b4ba3191b81afeb890b463734fc11f328771fb2404db3e93e1c8857bcc86f4ac6c0ebcea0aae3e683c4249e6de6a03df615cc4'
  from: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  override:
    '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315':
      stateDiff:
        '0x2a86299f2a1523fdfedafa2ea10b121fc590048e8aa35bef0769a34d714c57fd': '0x000000000000000000000000000000000000000000000000000000000000000a'
  reverts: true
  says: a signature that recovers to another address is refused
  for:
  - evidence-1
- id: withdraw-ok
  call: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  data: '0xf3fef3a3000000000000000000000000000000000000000000000000000000000000c0de0000000000000000000000000000000000000000000000000000000000000005'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315':
      stateDiff:
        '0x4b0420ae83995fa5cdbeff458b7748cd0e56f61dfeab6d6117345aa59f3e5bae': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xe7ce88ef48b0d66a4545d8df99759c816b3d865ab700f4d3fc53e32b1a3b2a33': '0x0000000000000000000000000000000000000000000000000000000000000008'
        '0xf61aeec37604fe73faabfe467b86fc7671751b860d9ceff595bbc4ccb4828afe': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x9be9675a147d72867ea1293acad7715c16306f931497c1e3e18706f6ab355d20': '0x000000000000000000000000000000000000000000000000000000000193713f'
    '0x000000000000000000000000000000000000c0de':
      code: '0x600160005260206000f3'
  is: 0x
  says: at the block, a depositor with a running lock withdraws its balance by its own call (token stubbed)
  for:
  - evidence-2
  - what
- id: withdraw-locked
  call: '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315'
  data: '0xf3fef3a3000000000000000000000000000000000000000000000000000000000000c0de0000000000000000000000000000000000000000000000000000000000000005'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x1860d43a2a1b9b03907eb6a6b92ce256694dd315':
      stateDiff:
        '0x4b0420ae83995fa5cdbeff458b7748cd0e56f61dfeab6d6117345aa59f3e5bae': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xe7ce88ef48b0d66a4545d8df99759c816b3d865ab700f4d3fc53e32b1a3b2a33': '0x0000000000000000000000000000000000000000000000000000000000000008'
        '0xf61aeec37604fe73faabfe467b86fc7671751b860d9ceff595bbc4ccb4828afe': '0x0000000000000000000000000000000000000000000000000000000000000005'
    '0x000000000000000000000000000000000000c0de':
      code: '0x600160005260206000f3'
  reverts: true
  says: without a running trades lock, the same withdraw reverts
  for:
  - evidence-2
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 7 recoveries on this code, the last at block 7,025,054
  for:
  - what
- id: "rate"
  call: "0x1860d43a2a1b9b03907eb6a6b92ce256694dd315"
  fn: "makerFeeRate()(uint256)"
  is: "0"
  says: "the maker fee rate is 0 at the block"
  for:
  - what
  - justification
- id: "rate-taker"
  call: "0x1860d43a2a1b9b03907eb6a6b92ce256694dd315"
  fn: "takerFeeRate()(uint256)"
  is: "0"
  says: "the taker fee rate is 0 at the block"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1860d43a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: NescrowExchangeService 0x1860d43a (verified, not a proxy): its signed calls (trade, transfer,
    admin withdrawal) are limited to the owner or an admin and recover the maker, taker or depositor named in the
    call with ecrecover, with no ERC-1271 path. PQ-16 migration notice, INFORMATIONAL, impact liveness, unfixed:
    no-vouch: the depositor whose signature is required loses and an admin sends the call, so the depositor cannot
    send it or vouch. withdraw pays callers their own balance with no signature after tradesLock, so a direct exit
    stays. The admin 0x101d49cc... is still an admin at the block and quiet; the path is open but quiet. Refuter
    agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-sent signed calls recover ECDSA==maker/taker/depositor with no ERC-1271 path; withdraw after tradesLock stays direct; no other card."
  claims: "042870a24f8233f27b1985d182481fc99abade86a703048b4b627261e22764ee"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-sent signed calls recover ECDSA==maker/taker/depositor with no ERC-1271 path; withdraw after tradesLock stays direct; no other card."
  claims: "042870a24f8233f27b1985d182481fc99abade86a703048b4b627261e22764ee"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An admin sends the call and earns nothing: both fee rates are 0, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "f9f0a960eb3bb28c28abfc2e19287ad3317c1d2e072d37c9cc67c6881a70b4ff"
related: []
---

## What happens

Trades, transfers and admin withdrawals sent by the owner or an admin move a depositor's balance on its ECDSA signature. A depositor whose account takes real code cannot vouch, so they fail; an EIP-7702 delegation works. It can still withdraw after tradesLock. Trading is quiet; either key can send.

## Evidence

- [trade and the other signed functions](https://etherscan.io/address/0x1860d43a2a1b9b03907eb6a6b92ce256694dd315#code) are limited to the owner or an admin and recover the maker, taker or depositor named in the call.
- [withdraw](https://etherscan.io/address/0x1860d43a2a1b9b03907eb6a6b92ce256694dd315#code) pays callers their own balance with no signature after they call tradesLock.
- [This account](https://etherscan.io/address/0x101d49ccbe5ea26dea30f491568dad8326f98a42) is still an admin at the block and has sent nothing since February 2020, so the signed path is open but quiet.

## Reviewer notes

### Mechanism

trade (266-313), exchangeAndPay (315-353) and tradeWithTips (355-418) are onlyAdmin (line 46: msg.sender == owner || admins[msg.sender]). Each recovers two EIP-712 orders with ecrecover and requires them to equal the two traders named in the call (280, 287, 329, 336, 371, 380), then moves their balances. transfer (135-146), transferTips (120-133) and withdrawByAdmin (148-160) are also onlyAdmin and require ecrecover to equal fromUser (126, 141) or user (153). No function trades or transfers a balance by the depositor's own call. Under EIP-8151 a depositor whose account has real code recovers nothing and the call reverts; an EIP-7702 delegation still recovers. Only an admin can send the signed calls. Trading fees would go to feeAddress, but both rates are 0 at the block, and withdrawals and transfers have none, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The depositor's direct exit is tradesLock (242-246), setting tradesLocked[msg.sender] = block.number + 20000, then withdraw (162-169), which needs the lock and pays msg.sender its own balance; ETH leaves by send (192), 2,300 gas, sent by the holder. State: owner 0xBD25C99a... is code-less with nonce 15 at block 8,200,000 and at the block; admin 0x101d49cc... is enabled, code-less, nonce 63 at block 9,500,000 and at the block. Other admins cannot be ruled out: setAdmin emits no event. Holds 0 ETH; the tool reads $0 of priced tokens. The census records 7 recoveries on this code, the last at block 7,025,054.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a direct call for a trade or transfer: all six signed functions are onlyAdmin and need the named user's ecrecover signature.
- Ruled out: withdraw replaces the signed paths: it needs the caller's own trades lock (165, set by tradesLock at 242-246) and pays only its own balance (166-168), not a trade or a transfer.
- Ruled out: the depositor is called first: every signed function checks ecrecover before any call to it.
- Ruled out: a signature relied on earlier and checked later: each order signature is checked in the call that settles the trade.
- Ruled out: the amount held: 0 ETH and $0 of priced tokens read; unpriced tokens were not listed, so the card does not say it holds nothing.
- Ruled out: a 2,300-gas exit: withdraw pays ETH by send (192), but the holder sends that call itself, so its code runs first and impact is liveness.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's sender ruling of 2026-12-23: an admin sends the call and earns nothing: both fee rates are 0, so it stays no-vouch.
