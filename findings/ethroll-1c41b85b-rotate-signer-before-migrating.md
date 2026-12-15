---
id: ethroll-1c41b85b-rotate-signer-before-migrating
format: 2
title: 'Dormant EthRoll dice game: rotate its bet signer before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the owner can set or replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  name: EthRoll
  code: verified
  code_url: https://etherscan.io/address/0x1c41b85ba14ef6455a1e2280ca07829d3e810234#code
  copies: 1
  upgradeable: 'no'
  admin: '0x701b5b2f6bc3f74eb15daebacfc65e6eadfbb0da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set or replace the bet signer with setSecretSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  file: EthRoll.sol
  line: 226
  has: require (secretSigner == ecrecover(signatureHash, 27, r, s), "ECDSA signature is not valid.");
  says: placeBet accepts a bet only if ecrecover returns the stored secretSigner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  file: EthRoll.sol
  lines:
  - 147
  - 149
  has: function setSecretSigner(address newSecretSigner) external onlyOwner {
  says: setSecretSigner replaces the signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  file: EthRoll.sol
  line: 120
  has: require (msg.sender == owner, "OnlyOwner methods called by non-owner.");
  says: onlyOwner admits only the stored owner
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  fn: owner()(address)
  is: '0x701b5b2f6bc3f74eb15daebacfc65e6eadfbb0da'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x701b5b2f6bc3f74eb15daebacfc65e6eadfbb0da'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x701b5b2f6bc3f74eb15daebacfc65e6eadfbb0da'
  is: 125
  says: the owner's account has sent 125 transactions, so its key is in use
  for:
  - action
- id: dummy
  source: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  file: EthRoll.sol
  line: 60
  has: address constant DUMMY_ADDRESS = 0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE;
  says: the placeholder address the code uses for an unset signer
  for:
  - evidence-3
  - what
- id: ctor-signer
  source: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  file: EthRoll.sol
  lines:
  - 114
  - 115
  has: secretSigner = DUMMY_ADDRESS;
  says: the constructor sets the signer and croupier to the placeholder
  for:
  - evidence-3
  - what
- id: signer
  call: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  fn: secretSigner()(address)
  is: '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: the signer is still the placeholder at the block
  for:
  - evidence-3
  - what
- id: croupier
  call: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  fn: croupier()(address)
  is: '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: the croupier is still the placeholder at the block
  for:
  - evidence-3
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: locked
  call: '0x1c41b85ba14ef6455a1e2280ca07829d3e810234'
  fn: lockedInBets()(uint128)
  is: 0
  says: no funds are locked in pending bets at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1c41b85b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthRoll, a dice game: placeBet takes a bet only with an ECDSA signature from the stored secretSigner,
    with no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL, dormant: the signer and croupier
    are still the deployment placeholder, the contract holds no ETH and no bet is pending, and the live owner can
    set a signer with setSecretSigner and reopen betting. The refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet requires ecrecover to equal secretSigner (EthRoll.sol:226), setSecretSigner is onlyOwner (147-149), and the node shows the placeholder signer, no ETH and a live owner."
  claims: "e8048384db8a65deb7925d383e6e72a7f37798f2a2c83e8e92069114a8c763e3"
related: []
---

## What happens

EthRoll takes a bet only with an ECDSA signature of its stored signer; if that account takes real code its signatures are refused, while an EIP-7702 delegation keeps working. It is dormant: its signer and croupier are the deployment placeholder and it holds no ETH. The owner can set a signer.

## Evidence

- [placeBet](https://etherscan.io/address/0x1c41b85ba14ef6455a1e2280ca07829d3e810234#code) recovers the signature with ECDSA and accepts only the stored signer; the code never asks that account.
- [setSecretSigner](https://etherscan.io/address/0x1c41b85ba14ef6455a1e2280ca07829d3e810234#code) replaces the signer; only the owner, an account without code, can call it.
- The [contract](https://etherscan.io/address/0x1c41b85ba14ef6455a1e2280ca07829d3e810234#readContract) still has the placeholder signer and croupier it was deployed with, and holds no ETH.

## Reviewer notes

### Mechanism

placeBet (EthRoll.sol, lines 212-272) hashes commitLastBlock and commit and requires on line 226 that ecrecover(hash, 27, r, s) equals secretSigner. Neither ERC-1271 selector is in the runtime code, so a signer with real code is never asked; under EIP-8151 its recovery returns nothing and every bet is refused. setSecretSigner (lines 147-149) is onlyOwner (line 120) and writes secretSigner. The constructor (line 114) writes the placeholder 0xEeee...EeE (line 60, commented as deliberately invalid) to secretSigner and croupier; both still hold it at the block, lockedInBets is 0 and the balance is 0. So no bet is pending and none can be settled by the placeholder croupier; the game is dormant. The owner 0x701b...b0da has no code and nonce 125, so it is presumed live and can set a signer and croupier and reopen betting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a closed path: the signer is the placeholder, but the owner (no code, nonce 125) can call setSecretSigner and setCroupier, so the game can be restarted.
- Ruled out: a fixed gas amount: line 226 calls ecrecover directly, forwarding all gas.
- Ruled out: pending bets or funds of players: lockedInBets is 0 and the ETH balance is 0 at the block; refundBet is open to anyone for expired bets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
