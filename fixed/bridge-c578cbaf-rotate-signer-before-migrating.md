---
id: bridge-c578cbaf-rotate-signer-before-migrating
format: 2
title: 'Bridge: replace its one signer key before that account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the signer or the owner can install a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  name: Bridge
  label: 'Celer Network: cBridge 2.0'
  code: verified
  code_url: https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code
  copies: 2
  family: 17b7191db2bcbe0e28b3d38e9a806905
  upgradeable: 'no'
  admin: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
value:
  usd: 110674
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer key with updateSigners, or the owner's notifyResetSigners then resetSigners, before
  the signer moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 98
  has: address signer = _hash.recover(_sigs[i]);
  says: each signature is recovered with ECDSA and matched against the signer list
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 92
  has: uint256 quorum = (totalPower * 2) / 3 + 1;
  says: the signers that sign must hold two thirds of the power plus one
  for:
  - evidence-1
  - what
- id: sshash
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  lines:
  - 37
  - 38
  has: require(ssHash == h, "Mismatch current signers");
  says: the signer list given in the call must hash to the stored ssHash
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: relayverify
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Bridge.sol
  line: 72
  has: verifySigs(_relayRequest, _sigs, _signers, _powers);
  says: relay checks the signers' signatures first
  for:
  - what
- id: wdverify
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 94
  has: verifySigs(_wdmsg, _sigs, _signers, _powers);
  says: withdraw checks the signers' signatures first
  for:
  - what
- id: addliq
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 84
  has: IERC20(_token).safeTransferFrom(msg.sender, address(this), _amount);
  says: liquidity providers deposit their own tokens
  for:
  - whose
- id: wdpay
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 108
  has: IERC20(wdmsg.token).safeTransfer(wdmsg.receiver, wdmsg.amount);
  says: a signed withdrawal pays the receiver named in the message
  for:
  - whose
- id: relaypay
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Bridge.sol
  line: 100
  has: IERC20(request.token).safeTransfer(request.receiver, request.amount);
  says: a signed relay pays the bridging user's receiver
  for:
  - whose
- id: update
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  lines:
  - 50
  - 58
  has: _updateSigners(_newSigners, _newPowers);
  says: updateSigners installs a new signer set signed by the current one
  for:
  - action
  - justification
  - what
- id: reset
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 64
  has: function resetSigners(address[] calldata _signers, uint256[] calldata _powers) external onlyOwner {
  says: the owner can replace the signer set
  for:
  - action
  - justification
  - what
- id: resettime
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  lines:
  - 65
  - 71
  has: resetTime = block.timestamp + noticePeriod;
  says: a reset needs a prior notice that sets resetTime to now plus the notice period
  for:
  - action
- id: notice
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: noticePeriod()(uint256)
  is: '0'
  says: the notice period for a reset is 0 seconds
  for:
  - action
  - evidence-3
- id: owner
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: owner()(address)
  is: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  says: the owner that can reset the signers
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  is: 832
  says: the owner has nonce 832
  for:
  - evidence-3
- id: notify-ok
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  data: '0x25c38b9f'
  from: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  is: 0x
  says: the owner can call notifyResetSigners at the block
  for:
  - action
  - evidence-3
  - justification
- id: notify-other
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  data: '0x25c38b9f'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot start a reset
  for:
  - notes
- id: reset-wait
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  data: '0xa7bdf45a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000021e19e0c9bab2400000'
  from: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  reverts_with: not reach reset time
  says: without a fresh notice the owner's reset reverts
  for:
  - action
  - evidence-3
- id: resettime-now
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: resetTime()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 'no reset is pending: resetTime is the maximum value'
  for:
  - notes
- id: sshash-now
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: ssHash()(bytes32)
  is: '0xcb78d9c66163360a35cdccf49a63aec61964ac35ede75440110c327d6d713889'
  says: the stored hash is that of the one signer 0xa58988e4 with power 1e22
  for:
  - notes
- id: setlog
  logs: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  topic: '0xf126123539a68393c55697f617e7d1148e371988daed246c2f41da99965a23f8'
  from: 14390248
  to: 14390248
  count: 1
  has: a58988e42413763a13d25b465a01b06666dc7d19
  says: at block 14,390,248 the signer set became 0xa58988e4 alone
  for:
  - evidence-2
  - justification
  - what
- id: settx
  tx: '0xfaba7ccdf2ab34856401c19b4055bbb948fdad745db9c74a3841bc5cfa2e844e'
  to: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  ok: true
  says: the owner's resetSigners transaction that set the current signer
  for:
  - evidence-2
- id: signer-code
  code: '0xa58988e42413763a13d25b465a01b06666dc7d19'
  is: empty
  says: the signer key is a plain account today
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xa58988e42413763a13d25b465a01b06666dc7d19'
  is: 799
  says: the signer key has nonce 799
  for:
  - evidence-2
- id: no1271
  bytecode: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: paused
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - notes
- id: lastwd
  tx: '0xf3a2058dca39563569ee291001b79fe62443fa052e81f8894d283b31ad84269a'
  to: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  ok: true
  says: a signed liquidity withdrawal from this bridge that succeeded
  for:
  - evidence-3
- id: lastwdlog
  logs: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  topic: '0x48a1ab26f3aa7b62bb6b6e8eed182f292b84eb7b006c0254386b268af20774be'
  from: 15066983
  to: 15066983
  count: 1
  says: that withdrawal is at block 15,066,983
  for:
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  is: '26725386463632486408'
  says: the bridge holds 26.73 WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  is: '29356997580'
  says: the bridge holds 29,356.99 USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  is: '33130153413'
  says: the bridge holds 33,130.15 USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c578cbaf, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Celer-style Bridge: relay and withdraw pay only after verifySigs matches the stored signer-set
    hash, now a single key 0xa589...7d19 (no code, nonce 799) set by the owner''s resetSigners; ECDSA only, no ERC-1271.
    The key can updateSigners, or the owner 0x1b9d...911c (live) can reset after a 0-second notice; releases are
    marked used only after verification, so pending ones can be re-signed: PQ-17 not PQ-15. Holds 26.73 WETH, 29,356.99
    USDC, 33,130.15 USDT of users; last withdrawal found at 15,066,983 (a refuter''s scan found no WithdrawDone/Relay/SignersUpdated
    logs 24.7M-26.44M). Re-rated LOW -> INFORMATIONAL PQ-17, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

This Bridge pays out relays and liquidity withdrawals on an ECDSA signature of its one stored signer key. It holds 26.7 WETH, 29,356 USDC and 33,130 USDT. If that key's account takes real code, payouts stop until a new key is set and pending ones are re-signed; an EIP-7702 delegation keeps working.

## Evidence

- [verifySigs](https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code) recovers each signature with ECDSA, checks the stored signer-set hash and needs two thirds of the power plus one.
- [A reset by the owner](https://etherscan.io/tx/0xfaba7ccdf2ab34856401c19b4055bbb948fdad745db9c74a3841bc5cfa2e844e) at block 14,390,248 left one signer, 0xa58988e42413763a13d25b465a01b06666dc7d19.
- [The last withdrawal found](https://etherscan.io/tx/0xf3a2058dca39563569ee291001b79fe62443fa052e81f8894d283b31ad84269a) is at block 15,066,983; the owner can reset the signers after a 0-second notice.

## Reviewer notes

### Mechanism

relay (Bridge.sol 66-113) and withdraw (Pool.sol 88-111) call verifySigs, which requires keccak256 of the signer and power lists given in the call to equal the stored ssHash, then recovers each signature with OpenZeppelin ECDSA (Signers.sol 98), sums the power of matched signers in ascending order and requires two thirds of the total plus one. The stored hash at the block is that of one signer, 0xa58988e42413763a13d25b465a01b06666dc7d19, with power 1e22, set by the owner's resetSigners at block 14,390,248. updateSigners (50-59) installs a new set signed by the current quorum, here that one key. resetSigners (64-68, onlyOwner) needs block.timestamp > resetTime; resetTime is MAX after the last reset, so the owner first calls notifyResetSigners (70-73), which sets resetTime to now plus noticePeriod, 0 seconds, and resets in a later block. The owner 0x1b9dfc56e38b0f92448659c114e2347bd803911c is a plain account with nonce 832. A relay request carries no signer data, so a new key can sign a pending relay or withdrawal again. Tokens leave the contract through relay, withdraw and executeDelayedTransfer of transfers those two queued; there is no owner sweep.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the code recovers with OpenZeppelin ECDSA only; the runtime holds no 0x1626ba7e.
- Ruled out: rechecked-later: relays are signed after a send on another chain, but the owner can reset the signers and a new key can sign the same relay request, whose transfer id holds no signer data; a migration notice, not a rated finding.
- Ruled out: direct-path: no function pays tokens out without the signers' signature; executeDelayedTransfer only pays transfers that relay or withdraw already queued, and the owner has no sweep.
- Ruled out: breaks-by-itself: ECDSA.recover gives the precompile all remaining gas; the fixed 50,000 gas in relay is the ETH payment to the receiver, not the recovery.
- Ruled out: path-closed: the contract is not paused and its signer key is a plain account with nonce 799.
- Ruled out: copies: the row covers 2 addresses with this code; the dossier names no other copy and the family's value is all at this address.
- Ruled out: old card rated LOW; a signer that must move its own account to real code is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
