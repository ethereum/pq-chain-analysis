---
id: fastexchange-51ef66b2-signed-shortcut-lost
format: 2
title: FastExchange traders with real-code accounts lose their own order signatures
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a trader with real code; its developers share a 2% fee, so the operator calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51ef66b20105054543fcf71ae96c268f46ba6342'
  name: FastExchange
  code: verified
  code_url: https://etherscan.io/address/0x8ea6055f43b1993410e3207b497abf06d0f974f4#code
  proxy_of: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1f1335e3f24915d6693aef51ff737bcf0748199f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders to register an EOA session key on Sessions before their account takes real code; direct close
  and withdraw calls remain.
evidence_level: source
checks:
- id: recover
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/base/Intents.sol
  line: 144
  has: (address signer, ECDSA.RecoverError err,) = ECDSA.tryRecover(digest, signature);
  says: each order signature is recovered with ECDSA.tryRecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-err
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/base/Intents.sol
  line: 145
  has: if (err != ECDSA.RecoverError.NoError) revert BadSignature();
  says: a failed recovery reverts the order
  for:
  - what
- id: signer-owner
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/base/Intents.sol
  line: 146
  has: if (signer != owner && !sessions.isValid(owner, signer, timestamp)) revert BadSignature();
  says: the recovered signer must be the order's owner or a valid session key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: open
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  lines:
  - 466
  - 474
  has: function open(OpenIntent calldata it, bytes calldata signature, bytes[] calldata update) external onlyOperator
    nonReentrant returns (bytes32 id) { id = _hashOpen(it); if (usedIntent[id]) revert IntentUsed(); _requireTradeAuth(it.owner,
    id, signature, it.timestamp);
  says: open is onlyOperator and checks the signed order against its owner
  for:
  - evidence-2
  - what
- id: close
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  lines:
  - 576
  - 584
  has: function close(CloseIntent calldata it, bytes calldata signature, bytes[] calldata update) external onlyOperator
    nonReentrant { Position memory p = _positions[it.positionId]; if (p.owner == address(0)) revert NoPosition();
    if (p.owner != it.owner) revert NotPositionOwner(); _requireTradeAuth(it.owner, _hashClose(it), signature, it.timestamp);
  says: close is onlyOperator and checks the signed close against the position owner
  for:
  - evidence-2
  - what
- id: trigger
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  lines:
  - 597
  - 607
  has: _requireTradeAuth(p.owner, _hashTrigger(it), signature, it.timestamp);
  says: closeOnTrigger is onlyOperator and checks the trigger against the position owner
  for:
  - evidence-2
  - what
- id: onlyop
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  lines:
  - 371
  - 374
  has: modifier onlyOperator() { if (!isOperator[msg.sender]) revert NotOperator(); _; }
  says: only an operator the owner allows may call the order functions
  for:
  - evidence-2
  - what
- id: request-close
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  lines:
  - 625
  - 631
  has: function requestClose(bytes32 id) external { if (_positions[id].owner != msg.sender) revert NotPositionOwner();
  says: the position owner can request a close by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: exec-close
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  line: 638
  has: function executeClose(bytes32 id, bytes[] calldata update) external nonReentrant {
  says: anyone can execute the requested close after the delay
  for:
  - action
  - evidence-3
  - what
- id: request-withdraw
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  line: 417
  has: function requestWithdraw(uint128 amount) external {
  says: a trader requests a withdrawal by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: execute-withdraw
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  line: 433
  has: function executeWithdraw(address to) external nonReentrant {
  says: the trader completes the withdrawal by a direct call
  for:
  - action
  - evidence-3
  - what
- id: sessions-valid
  source: '0x4572813721eafa4d3dc06f4e7d1963f01a2db5eb'
  file: src/Sessions.sol
  lines:
  - 62
  - 65
  has: function isValid(address owner, address key, uint64 timestamp) external view override returns (bool) { SessionKey
    memory session = sessionKeys[owner][key]; return timestamp >= session.validFrom && timestamp < session.validUntil;
    }
  says: a session key validates only by its stored window, whatever the owner's code
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: set-session
  source: '0x4572813721eafa4d3dc06f4e7d1963f01a2db5eb'
  file: src/Sessions.sol
  lines:
  - 68
  - 70
  has: function setSessionKey(address key, uint64 validUntil) external { _set(msg.sender, key, validUntil); }
  says: an account registers a session key for itself by a direct call
  for:
  - action
  - justification
  - what
- id: set-session-sig
  source: '0x4572813721eafa4d3dc06f4e7d1963f01a2db5eb'
  file: src/Sessions.sol
  line: 79
  has: if (!SignatureChecker.isValidSignatureNow(owner, digest, signature)) revert BadSignature();
  says: a session key can be registered from the owner's wallet signature, ERC-1271 for a code account
  for:
  - notes
- id: sessions-addr
  call: '0x51ef66b20105054543fcf71ae96c268f46ba6342'
  fn: sessions()(address)
  is: '0x4572813721EAFa4d3Dc06F4E7d1963F01a2Db5eb'
  says: the exchange's session registry is the Sessions contract
  for:
  - evidence-3
- id: wallet-auth
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/FastExchange.sol
  lines:
  - 36
  - 42
  has: if (!ExecutionOracle(address(oracle)).checkWalletSignature(owner, digest, signature)) revert BadSignature();
  says: the signed withdrawal goes through the oracle's wallet-signature helper
  for:
  - notes
- id: check-wallet
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/ExecutionOracle.sol
  lines:
  - 28
  - 34
  has: return SignatureChecker.isValidSignatureNow(owner, digest, signature);
  says: the helper is OpenZeppelin's SignatureChecker
  for:
  - notes
- id: sigchecker
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 22
  - 29
  has: if (signer.code.length == 0) { (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(hash, signature);
    return err == ECDSA.RecoverError.NoError && recovered == signer; } else { return isValidERC1271SignatureNow(signer,
    hash, signature); }
  says: an account with code is asked through ERC-1271, not ecrecover
  for:
  - notes
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51ef66b20105054543fcf71ae96c268f46ba6342'
  is: 0
  says: the exchange holds no USDC at the block
  for:
  - evidence-3
- id: treasury
  call: '0x51ef66b20105054543fcf71ae96c268f46ba6342'
  fn: treasury()(uint256)
  is: 0
  says: the exchange accounts for no USDC at the block
  for:
  - evidence-3
- id: total-balances
  call: '0x51ef66b20105054543fcf71ae96c268f46ba6342'
  fn: totalBalances()(uint256)
  is: 0
  says: no trader balance is owed at the block
  for:
  - evidence-3
- id: opens-paused
  call: '0x51ef66b20105054543fcf71ae96c268f46ba6342'
  fn: opensPaused()(bool)
  is: false
  says: opens are not paused at the block
  for:
  - notes
- id: market-count
  call: '0x51ef66b20105054543fcf71ae96c268f46ba6342'
  fn: marketCount()(uint256)
  is: 10
  says: ten markets are listed at the block
  for:
  - notes
- id: user-funds
  source: '0x8ea6055f43b1993410e3207b497abf06d0f974f4'
  file: src/Exchange.sol
  lines:
  - 212
  - 213
  has: A trader's free collateral. Always fully backed and always theirs to withdraw.
  says: balances are traders' own collateral, theirs to withdraw
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets an account's own code vouch for one signature in the same transaction
  for:
  - evidence-1
  - what
- id: "pays"
  source: "0x8ea6055f43b1993410e3207b497abf06d0f974f4"
  file: "src/Exchange.sol"
  line: 153
  has: "uint256 public constant FEE_BPS = 200;"
  says: "the fee is 2% of a gain or a loss at settlement"
  for:
  - what
  - justification
- id: "fee-to"
  source: "0x8ea6055f43b1993410e3207b497abf06d0f974f4"
  file: "src/Exchange.sol"
  line: 1212
  has: "devFees += fee - toStakers;"
  says: "half of the fee is kept for the developers"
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
- who: r-51ef66b2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FastExchange proxy (766 bytes, implementation 0x8ea6055f verified, upgradeable; admin 0x1f1335e3,
    operator set): Intents._requireTradeAuth (Intents.sol 140-147) recovers each order signature with ECDSA.tryRecover
    and requires the signer to be the order''s owner or a session key Sessions reports valid. open, close and closeOnTrigger
    are onlyOperator, so an operator sends each order and nothing calls the trader''s account first; a trader whose
    account takes real code loses its own order signature and cannot vouch (unfixed: no-vouch). Direct requestClose/executeClose
    and requestWithdraw/executeWithdraw stay open; an EOA session key still signs orders; withdrawBySig uses SignatureChecker
    (ERC-1271 for a code account). PQ-19 INFORMATIONAL, impact liveness, confirmed (source). At the block the exchange
    holds no USDC and reports no trader balances (treasury 0, totalBalances 0), opens unpaused, 10 markets. Refuter
    agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: order signatures are recovered with ECDSA, onlyOperator sends open/close/closeOnTrigger, and direct close/withdraw plus EOA session keys remain."
  claims: "032fcb36a5ea8bc55ab1e29e11c916633db3d6f62cb7d2b403e0f2569521d405"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator sends the call and its developers share a 2% fee, so it calls the trader's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The operator sends the call and its developers share a 2% fee, so by the sender ruling it can call the trader's wallet first: covered."
  claims: "6d5b53b7ad7bbdf177c7b6dab52936e4282c9887acd9d64a9d5f2f172d272a36"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: open, close and trigger are onlyOperator, and fee-to shows half of the 2% settlement fee is kept for the developers, so the sender's side earns: covered"
  claims: "6d5b53b7ad7bbdf177c7b6dab52936e4282c9887acd9d64a9d5f2f172d272a36"
related: []
---

## What happens

FastExchange fills signed perp orders of a trader or its session key. The trader can also close and withdraw directly. The operator sends the call and its developers share a 2% fee, so it loses if the signature fails and can call the trader's wallet first, which vouches.

## Evidence

- [verified source](https://etherscan.io/address/0x8ea6055f43b1993410e3207b497abf06d0f974f4#code) recovers each order's signer with ECDSA and accepts the order's owner or a session key; an EIP-7702 delegation still recovers.
- [open, close and closeOnTrigger](https://etherscan.io/address/0x8ea6055f43b1993410e3207b497abf06d0f974f4#code) are onlyOperator, so an operator, not the trader, sends each signed order.
- [Direct close and withdraw](https://etherscan.io/address/0x8ea6055f43b1993410e3207b497abf06d0f974f4#code) calls remain, and a session key on Sessions still signs orders; at the block the exchange holds no USDC and reports no trader balances.

## Reviewer notes

### Mechanism

Proxy 0x51ef... delegates to FastExchange 0x8ea6.... Intents._requireTradeAuth (Intents.sol 140-147) recovers the signature with ECDSA.tryRecover (144), reverts on a recovery error (145), and requires the signer to be the order's owner or a session key Sessions (0x4572...) reports valid (146). open (466-474), close (576-584) and closeOnTrigger (597-607) are onlyOperator (371-374) and call it; the operator sends, not the trader, and none calls the trader's account. ECDSA.tryRecover calls ecrecover (ECDSA.sol 148), which under EIP-8151 returns nothing for an account with real code, so the owner's own signature fails. The operator sends the call and its developers share a 2% fee, so it loses by a failure and can call the trader's wallet first, whose code vouches. Direct paths: requestClose (625-631) then executeClose (638-646); requestWithdraw (417) then executeWithdraw (433). A session key (an EOA) still signs: Sessions.isValid (62-65) checks only the stored window; setSessionKey (68-70) is a direct call; setSessionKeyBySig (73-81) asks SignatureChecker, ERC-1271 for a code owner. withdrawBySig (397-410) goes through FastExchange._requireWalletAuth (36-42) to SignatureChecker.isValidSignatureNow (22-29), which asks ERC-1271 for a code account. At the block: opensPaused false, marketCount 10, treasury 0, totalBalances 0, totalCashMargin 0, totalQueued 0, USDC balance 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for orders: _requireTradeAuth calls ECDSA.tryRecover directly (Intents.sol 144) and never asks the owner's account.
- Ruled out: the signed withdrawal: withdrawBySig uses SignatureChecker, which asks ERC-1271 for an account with code; not affected.
- Ruled out: a stored signer: the signer is compared with the order's owner, not a stored key. The price signer is a stored key in the separate oracle 0x1a86..., replaceable by the Exchange owner through setSigner, and is the oracle's own row.
- Ruled out: a fixed gas amount: ECDSA.tryRecover forwards all gas; no gas limit in the code and no replay in the dossier.
- Ruled out: a sender-gas-limits failure: the dossier has no scan or use leads and no transaction is cited.
- Ruled out: an unused implementation: 0x8ea6... alone has owner 0x...dead and marketCount 0 (settled as its own row); the proxy has owner 0x53a4... (EOA, nonce 7), 10 markets and opensPaused false.
- Ruled out: funds at stake: treasury, totalBalances, totalCashMargin, totalQueued and the USDC balance are 0 at the block; a migration notice.
- Ruled out: a 2,300-gas transfer lock: the direct withdraw pays USDC by transfer; no ETH exit is involved.
- Ruled out: other copies: copies 1 and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
