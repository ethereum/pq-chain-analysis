---
id: enforcedtxgateway-72cacbcf-signed-shortcut-lost
format: 2
title: Scroll gateway drops signed L2 requests of accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: The signature is lost only once a user's account takes real code; the user can still call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d'
  name: EnforcedTxGateway
  label: 'Scroll: L1 Enforced Tx Gateway Proxy'
  code: verified
  code_url: https://etherscan.io/address/0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc#code
  proxy_of: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  copies: 2
  family: 04746f8261b89cc86d6b0286ccc4a0d8
  upgradeable: 'yes'
  admin: '0xeb803eb3f501998126bf37bb823646ed3d59d072'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell users to send enforced transactions by a direct call, not a signature, once their accounts take real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 149
  has: address _signer = ECDSAUpgradeable.recover(_hash, _signature);
  says: the signed sendTransaction recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 152
  has: require(_signer == _sender, "Incorrect signature");
  says: the recovered signer must be the sender named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: append
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 201
  has: appendEnforcedTransaction(_sender, _target, _value, _gasLimit, _data)
  says: the gateway queues an L2 transaction from the user named as sender
  for:
  - what
  - whose
- id: direct
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: src/L1/gateways/EnforcedTxGateway.sol
  lines:
  - 100
  - 114
  has: _sendTransaction(sender, _target, _value, _gasLimit, _data, msg.sender);
  says: a direct sendTransaction queues the same kind of transaction for the caller without a signature
  for:
  - action
  - justification
  - what
- id: alias
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: src/L1/gateways/EnforcedTxGateway.sol
  lines:
  - 106
  - 112
  has: if (sender != tx.origin) {
  says: a direct caller that is not the transaction's origin gets an aliased L2 sender
  for:
  - action
- id: paused
  call: '0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d'
  is: 0
  says: the gateway holds no ETH; what is at stake is users' own L2 transactions
  for:
  - whose
- id: tx-relayed
  tx: '0xe9d86769b60746ec9b5ad0079d57365330ef6fdf797d65bcd27519229ed3544e'
  to: '0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d'
  ok: true
  says: a signed sendTransaction for another account succeeded through this address
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72cacbcfs, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: the card''s own evidence transaction reverts when replayed under EIP-8151 with
    nobody migrating (145,902 gas of 147,663); a breaking-at-activation finding (likely PQ-18, relayer''s gas limit,
    LOW) is missing and needs an eip8151_more_gas replay; justification: ''Works until a user''s account takes real
    code'' is false for the relayed transaction it cites; the card should say relayed calls sent with today''s tight
    gas limits fail at activation until relayers raise them (the card was edited after this answer)'
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Scroll EnforcedTxGateway proxy: the signed sendTransaction accepts only an ECDSA signature recovering
    the named sender, no ERC-1271 path; the user can call the gateway directly, and it is not paused. A migration
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed. The refuter objected that
    the cited relayed transaction already fails under EIP-8151 at its tight gas limit, so ''works until'' was false
    for it. That issue is carded separately (enforcedtxgateway-72cacbcf-sender-gas-limits, LOW, filed in batch 1);
    I reworded the justification to speak only of the lost signature and named that card under ruled out.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a2a217bc2453b362a19dfe8ab6f17592eedb6ca79ca7b625f05c5e3547c845c3"
related: []
---

## What happens

Scroll's gateway queues an L2 transaction for a user, sent by a relayer with the user's ECDSA signature or by the user directly. Once a user's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. It is not paused.

## Evidence

- The signed [sendTransaction](https://etherscan.io/address/0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d#code) recovers the signer with ECDSA and requires it to be the named sender.
- A relayer used the signed path for another account in [this transaction](https://etherscan.io/tx/0xe9d86769b60746ec9b5ad0079d57365330ef6fdf797d65bcd27519229ed3544e).

## Reviewer notes

### Mechanism

The proxy runs EnforcedTxGateway. The signed sendTransaction (lines 127-155) builds an EIP-712 hash of sender, target, value, gas limit, data, the sender's nonce and a deadline, recovers it with OpenZeppelin ECDSA (line 149) and requires the result to equal _sender (line 152), then calls _sendTransaction, which charges the queue fee and appends an enforced transaction from _sender to L1MessageQueueV2 (line 201). There is no ERC-1271 branch. The direct sendTransaction (lines 100-115) takes no signature: the caller is the L2 sender, unaliased when it is tx.origin and aliased otherwise (lines 106-112). So an account with real code loses the signed, relayed form; it keeps the direct form, with its own address as L2 sender only when it originates the transaction itself. The owner can pause both forms (setPause, line 163); paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for senders with code: the signed sendTransaction has none (lines 148-152).
- Ruled out: a closed path: paused() is false at block 26,438,999 and the signed path was used in the 90 days before it (tx 0xe9d8…544e).
- Ruled out: funds held here: the proxy holds 0 ETH at the block; fees are forwarded to the fee vault and the rest refunded in the same call (lines 193-210).
- Ruled out: a failure with nobody migrating: the study's replay of tx 0xe9d8…544e reverts under EIP-8151 alone while its signer keeps a 7702 delegation, using 145,902 of its 147,663 gas limit; this looks like a sender-gas-limit issue, a separate rated issue for the reader to link, not part of this notice.
- Ruled out: Tight sender gas limits under EIP-8151 (the cited relayed transaction reverts at its limit) are a separate issue, carded as enforcedtxgateway-72cacbcf-sender-gas-limits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
