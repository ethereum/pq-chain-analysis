---
id: bridge-c578cbaf-signer-quorum
format: 2
title: Bridge pays relays and liquidity withdrawals on its signers' ECDSA signatures
status: confirmed
severity: CRITICAL
justification: "A forged signer key empties the bridge; its check can't change, and users get out only on that key's signature."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1b9dfc56e38b0f92448659c114e2347bd803911c"
value:
  usd: 102111
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum signatures and ask liquidity providers to withdraw to it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 98
  has: address signer = _hash.recover(_sigs[i]);
  says: each signature is recovered with ECDSA and matched against the signer list
  for:
  - action
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 92
  has: uint256 quorum = (totalPower * 2) / 3 + 1;
  says: the signers that sign must hold two thirds of the power plus one
  for:
  - what
  - evidence-1
- id: sshash
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  lines:
  - 37
  - 38
  has: require(ssHash == h, "Mismatch current signers");
  says: the signer list given in the call must hash to the stored ssHash
  for:
  - what
  - evidence-1
- id: sshash-now
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: ssHash()(bytes32)
  is: '0xcb78d9c66163360a35cdccf49a63aec61964ac35ede75440110c327d6d713889'
  says: the stored hash is that of the one signer 0xa58988e4 with power 1e22
  for:
  - what
  - evidence-1
- id: relayverify
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Bridge.sol
  line: 72
  has: verifySigs(_relayRequest, _sigs, _signers, _powers);
  says: relay checks the signers' signatures first
  for:
  - what
  - evidence-2
- id: wdverify
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 94
  has: verifySigs(_wdmsg, _sigs, _signers, _powers);
  says: withdraw checks the signers' signatures first
  for:
  - what
  - evidence-2
- id: relaypay
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Bridge.sol
  line: 100
  has: IERC20(request.token).safeTransfer(request.receiver, request.amount);
  says: a signed relay pays the bridging user's receiver
  for:
  - what
  - evidence-2
  - justification
- id: wdpay
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 108
  has: IERC20(wdmsg.token).safeTransfer(wdmsg.receiver, wdmsg.amount);
  says: a signed withdrawal pays the receiver named in the message
  for:
  - what
  - evidence-2
  - justification
- id: addliq
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Pool.sol
  line: 84
  has: IERC20(_token).safeTransferFrom(msg.sender, address(this), _amount);
  says: liquidity providers deposit their own tokens
  for:
  - what
  - whose
- id: reset
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 64
  has: function resetSigners(address[] calldata _signers, uint256[] calldata _powers) external onlyOwner {
  says: the owner can replace the signer set
  for:
  - evidence-3
  - notes
- id: update
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  lines:
  - 50
  - 58
  has: _updateSigners(_newSigners, _newPowers);
  says: updateSigners installs a new signer set signed by the current one
  for:
  - evidence-3
  - notes
- id: owner
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: owner()(address)
  is: '0x1b9dfc56e38b0f92448659c114e2347bd803911c'
  says: the owner that can reset the signers
  for:
  - evidence-3
  - notes
- id: paused
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - notes
- id: lastwdlog
  logs: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  topic: '0x48a1ab26f3aa7b62bb6b6e8eed182f292b84eb7b006c0254386b268af20774be'
  from: 15066983
  to: 15066983
  count: 1
  says: that withdrawal is at block 15,066,983
  for:
  - notes
- id: delay
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: delayThresholds(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: USDT withdrawals are never delayed
  for:
  - notes
- id: cap
  call: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: epochVolumeCaps(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the USDT volume cap is the maximum value
  for:
  - notes
- id: no-proxy
  storage: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-3
  - justification
- id: no-exit
  source: '0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'
  file: contracts/Signers.sol
  line: 114
  has: 'revert("quorum not reached");'
  says: without two thirds of the signing power a payout request reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2745a-9d12-759f-8d6d-741ffcc26b7a, DeepSeek"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
  note: "Reported again as PQ-4 for #2607 at block 26,620,000 and removed as a duplicate in #2633; there the USDT, USDC and WETH delay thresholds read 0 and their epoch caps the maximum, so no cap bounds one payout."
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySigs needs two thirds of signer power plus one, one key today; relay and withdraw pay the signed receiver; no upgrade"
  claims: "48c219478601016b0e1e1ef13a56280685edff945cf7853a539cf7ac249ab5f0"
related: []
---

## What happens

This bridge holds liquidity providers' tokens and pays out only when signers with over two thirds of the power sign with ECDSA; today that is one key. A quantum attacker who derives it can take everything. Nobody can change the check, and providers can't withdraw without the same signature.

## Evidence

- [verifySigs](https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code) recovers each signature with ECDSA and needs two thirds of the stored signers' power plus one.
- [relay and withdraw](https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062#code) then pay the token and amount in the signed message to its receiver.
- The [bridge](https://etherscan.io/address/0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062) has no upgrade; the owner or the signers can only install other ECDSA signers.

## Reviewer notes

### Mechanism

relay (Bridge.sol 66-113) and withdraw (Pool.sol 88-111) call verifySigs (Signers.sol), which requires the given signer and power lists to hash to ssHash, recovers each signature with OpenZeppelin ECDSA (line 98) and requires two thirds of the total power plus one. ssHash at the block is that of one signer, 0xa58988e4, power 1e22. Both then pay the token and amount named in the signed message to its receiver. updateSigners (signed by the current set) and resetSigners (owner, after a notice of 0 seconds) install new ECDSA signers; neither changes the scheme. The bridge is not paused, and its last signed withdrawal is at block 15,066,983. Rated CRITICAL (exposure rubric, R1, the owner, 2026-12-25). Nobody can change the check: there is no upgrade, and its owner can only install other ECDSA signers. Providers get tokens back only through withdraw, which wants the same signature, or executeDelayedTransfer, which pays only what a signed payout queued. A payout those signers sign, even of the whole pool to a new contract, is an ordinary payout and not a fix.

### Checks

- eth_getCode at block 26,600,000: 18,968 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x1b9dfc56e38b0f92448659c114e2347bd803911c
- Sourcify/Blockscout for 0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 3 priced tokens = $102,111
- Guards read at block 26,600,000: delayPeriod() 0; delayThresholds() 0 and epochVolumeCaps() the maximum uint256 for WETH, USDC and USDT, so no delay and no volume cap applies.
- Project left empty: no check names the team.
- Run at block 26,700,000: every owner, governor and pauser function was called by its role and moved no token; a payout with no signature or one short of the quorum was refused. The owner, a key account, can install its own signer in two transactions, with no waiting time, and that signer can sign the pool out; run too.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1543 against verified source; tied the action to its checks.
- 2026-12-26: re-rated MEDIUM to CRITICAL for #5330 (R1, the owner, 2026-12-25; step 2: no fix can be counted on, and users can't leave without the forgeable keys).
