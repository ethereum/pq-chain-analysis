---
id: bridge-c578cbaf-operator-key
format: 2
title: A cBridge pool pays out on one key a quantum computer could forge
status: candidate
severity: MEDIUM
justification: One ECDSA key releases the whole pool at once, with no delay and no cap, and there is no upgrade path.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062"
  name: "Bridge"
  project:
  label: "Celer Network: cBridge 2.0"
  code: verified
  code_url: https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1b9dfc56e38b0f92448659c114e2347bd803911c"
value:
  usd: 102402
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum signatures and move the pool and its users to it.
evidence_level: source
checks:
- id: relay
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Bridge.sol
  line: 72
  has: verifySigs(_relayRequest, _sigs, _signers, _powers);
  says: relay checks the signer set before it pays a transfer
  for:
  - what
  - evidence-1
  - justification
- id: withdraw
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 94
  has: verifySigs(_wdmsg, _sigs, _signers, _powers);
  says: withdraw checks the same signer set
  for:
  - what
  - evidence-1
  - justification
- id: relaypay
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Bridge.sol
  line: 100
  has: IERC20(request.token).safeTransfer(request.receiver, request.amount);
  says: a relay pays the amount and receiver the signed request names
  for:
  - what
  - evidence-1
- id: wdpay
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 108
  has: IERC20(wdmsg.token).safeTransfer(wdmsg.receiver, wdmsg.amount);
  says: a withdrawal pays the amount and receiver the signed message names
  for:
  - what
  - evidence-1
- id: recover
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 98
  has: address signer = _hash.recover(_sigs[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
- id: quorum
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 92
  has: uint256 quorum = (totalPower * 2) / 3 + 1;
  says: a quorum is over two thirds of the total power
  for:
  - what
  - evidence-2
  - justification
- id: sshash
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 38
  has: require(ssHash == h, "Mismatch current signers");
  says: the signer list in the call must hash to the stored set
  for:
  - what
  - evidence-2
- id: sshash-value
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: ssHash()(bytes32)
  is: '0xcb78d9c66163360a35cdccf49a63aec61964ac35ede75440110c327d6d713889'
  says: the stored hash is that of the single signer 0xa58988e4 with power 1e22
  for:
  - evidence-2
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
  - notes
- id: delay-period
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: delayPeriod()(uint256)
  is: '0'
  says: there is no delay on a payout
  for:
  - what
  - evidence-3
  - justification
- id: threshold
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: delayThresholds(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0'
  says: no amount of USDT is held back for a delay
  for:
  - evidence-3
  - notes
- id: cap
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: epochVolumeCaps(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the USDT volume cap is the maximum, so it bounds nothing
  for:
  - what
  - evidence-3
  - justification
- id: paused
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: owner
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: owner()(address)
  is: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  says: the owner that can reset the signers
  for:
  - evidence-3
  - notes
  - action
- id: owner-code
  code: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-3
  - notes
- id: notice
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: noticePeriod()(uint256)
  is: '0'
  says: a reset needs no notice period
  for:
  - evidence-3
  - notes
- id: reset
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 64
  has: function resetSigners(address[] calldata _signers, uint256[] calldata _powers) external onlyOwner {
  says: the owner installs the signer set itself
  for:
  - evidence-3
  - action
- id: reset-time
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 71
  has: resetTime = block.timestamp + noticePeriod;
  says: a notice sets the reset time to now plus the notice period
  for:
  - notes
  - evidence-3
sources:
- who: "skylenet:T-01a2745a-9d12-759f-8d6d-741ffcc26b7a"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridge-c578cbaf-rotate-signer-before-migrating
- bridge-5427fefa-signer-quorum
---

## What happens

This Bridge pays a relay or a withdrawal when the signer set signs it, and at the block the set is one ECDSA key holding all the power. A quantum attacker who derives that key takes the pool in one transaction: there is no delay and no volume cap. The owner can only install another ECDSA key.

## Evidence

- [relay](https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code) checks one ECDSA signature, then pays the request; withdraw runs the same check.
- [Signers](https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code) compares the set's hash with the stored one, and the stored set is one key, 0xa58988e4, with all the power.
- The [delay period and the USDT cap](https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code) bound nothing, and the owner is a plain account that can replace the key at once.

## Reviewer notes

### Mechanism

relay(_relayRequest, _sigs, _signers, _powers) and withdraw(_wdmsg, _sigs, _signers, _powers) check keccak256(signers, powers) against the stored ssHash, recover each signature with ECDSA and sum the matching powers until over two thirds (Signers.sol 38, 92, 98), then record the id and send the token (Bridge.sol 100, Pool.sol 108). With one signer the quorum is that key's own power, so one signature passes. The set changes by updateSigners signed by the current set, or by resetSigners from the owner after notifyResetSigners and the notice period, which is zero here.

### Checks

- eth_getCode at block 26,620,000: 18,968 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not a clone; no DELEGATECALL, no upgrade selector
- ssHash() at the block equals keccak256 of the padded arrays for the single signer 0xa58988e42413763a13d25b465a01b06666dc7d19 with power 1e22, which the SignersUpdated event at block 14,390,248 installed
- owner() is 0x1b9dfc56, an account with no code; noticePeriod 0 and resetTime at its maximum, so the owner can notify and reset in consecutive blocks
- delayPeriod 0, the USDT delay threshold 0 and the USDT epoch cap at its maximum, so neither the delay nor the cap bounds one payout; epochLength is 1,800 seconds but only matters with a cap
- not paused at the block
- value at the block: 33,130.15 USDT, 29,357.00 USDC and 26.7254 WETH, $102,402 priced, and no ETH
- the relay check reads the request without a domain separator, unlike the Bridge at 0x5427fefa, so this is an older Bridge deployment
- the same contract has a PQ-17 card, which covers only its signer's move to real code
- Rated MEDIUM: the check cannot be changed, so the fix is a new deployment that the pool and its users move to

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26620000 and written from the checks above.

### Questions

- Who runs this bridge? The explorer labels it Celer Network: cBridge 2.0, but its owner is a plain account, its code differs from Celer's current Bridge, and Celer's address list does not name it, so no project is set.
