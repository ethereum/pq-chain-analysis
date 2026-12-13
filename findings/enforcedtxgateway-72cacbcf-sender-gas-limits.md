---
id: enforcedtxgateway-72cacbcf-sender-gas-limits
format: 2
title: Relayed enforced transactions run short of gas at today's limits under EIP-8151
status: candidate
severity: LOW
justification: A real signed call reverts under EIP-8151 at its sender's gas limit; the contract fixes no gas amount
  itself.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d'
  name: EnforcedTxGateway
  code: verified
  code_url: https://etherscan.io/address/0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc#code
  proxy_of: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  copies: 2
  family: 04746f8261b89cc86d6b0286ccc4a0d8
  upgradeable: 'yes'
  admin: '0xeb803eb3f501998126bf37bb823646ed3d59d072'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Re-estimate the gas limit of signed sendTransaction calls under EIP-8151 instead of reusing today's estimate.
evidence_level: executed
checks:
- id: recover
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 149
  has: address _signer = ECDSAUpgradeable.recover(_hash, _signature);
  says: the signed sendTransaction recovers the signer of the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 152
  has: require(_signer == _sender, "Incorrect signature");
  says: the recovered address must equal the sender named in the call
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, which forwards all remaining gas, so no gas amount is fixed
    in the code
  for:
  - action
  - justification
- id: paused
  call: '0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused at the block
  for:
  - what
- id: tx
  tx: '0xe9d86769b60746ec9b5ad0079d57365330ef6fdf797d65bcd27519229ed3544e'
  to: '0x72cacbcfde2d1e19122f8a36a4d6676cd39d7a5d'
  ok: true
  says: the relayed signed sendTransaction to this address succeeded on chain
  for:
  - evidence-2
  - what
- id: today
  replay: '0xe9d86769b60746ec9b5ad0079d57365330ef6fdf797d65bcd27519229ed3544e'
  run: today
  ok: true
  says: the fork engine reproduces the transaction's success under today's rules
  for:
  - evidence-2
  - what
- id: e8151
  replay: '0xe9d86769b60746ec9b5ad0079d57365330ef6fdf797d65bcd27519229ed3544e'
  run: eip8151
  ok: false
  says: under EIP-8151, with the sender's gas limit unchanged, the transaction reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deleg
  code: '0xca266224613396a0e8d4c2497dbc4f33dd6cdeff'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72cacbcf, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Scroll''s EnforcedTxGateway (proxy, upgradeable by its admin) queues an L2 transaction whose sender
    signs it with ECDSA; a real relayed sendTransaction succeeds today and reverts under EIP-8151 at its sender''s
    gas limit. The recovery is Solidity''s ecrecover, which forwards all gas, so no amount is fixed in code: PQ-18,
    LOW, kept; the sender raises its gas limit, and the unsigned sendTransaction stays open. Refuter agreed. Open
    question kept: no eip8151_more_gas replay, so that a higher limit suffices is inferred.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim rests on a passing check: ECDSA recovery equal to the sender, the replay failing under EIP-8151 at the sender's limit, ecrecover forwarding all gas. LOW for a sender's gas limit."
  claims: "59769cdd1b1e446b2e0e5e8646abb59d8530644c14c4d8eff7151b0d9e809e75"
related: []
---

## What happens

The gateway, not paused, queues a layer-2 transaction for a sender who signs it with ECDSA; the recovered address must equal the named sender. A real relayed call passes today but reverts under EIP-8151 at its sender's gas limit, though the signer's EIP-7702 delegation still recovers.

## Evidence

- [sendTransaction](https://etherscan.io/address/0x7e87c75bbe7991bbcebd2c7a56f4cfc923bddbcc#code) recovers the signer with ECDSA and requires it to equal the named sender.
- [This relayed transaction](https://etherscan.io/tx/0xe9d86769b60746ec9b5ad0079d57365330ef6fdf797d65bcd27519229ed3544e) succeeds today and reverts when replayed under EIP-8151 with the same gas limit.

## Reviewer notes

### Mechanism

The proxy delegates to EnforcedTxGateway. The signed sendTransaction (lines 127-155) hashes the EIP-712 struct, recovers the signer with ECDSAUpgradeable.recover (line 149), whose ecrecover call (ECDSAUpgradeable.sol line 139) is Solidity's builtin and forwards all remaining gas, and requires the signer to equal _sender (line 152) before charging the fee and appending the transaction to the message queue. Transaction 0xe9d8...544e (block 26,395,140) was sent by 0x39b6...8e2f with gas limit 147,663 for signer 0xca26...deff, which holds an EIP-7702 delegation; it used 140,256 gas. Replayed under EIP-8151 it reverts after 145,902 gas, as it does in the delegated-signer run; the run with the signer given real code reverts at 54,868 gas, far earlier, so the EIP-8151 revert is not the signature being refused but gas running short at the sender's limit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity's ecrecover, which forwards all gas (ECDSAUpgradeable.sol line 139), and the scanner found no constant gas for it.
- Ruled out: the delegated signer being refused under EIP-8151: the signer-code run reverts at 54,868 gas, while the EIP-8151 run reaches 145,902, near the 147,663 limit.
- Ruled out: the gateway being paused: paused() is false at the block.
- Ruled out: a signer whose account takes real code loses the signed path (the replay with signer code reverts); the unsigned sendTransaction (lines 100-115) remains for a direct call. That is a separate migration notice, not folded into this card.

### Questions

- The dossier has no eip8151_more_gas replay of 0xe9d86769b60746ec9b5ad0079d57365330ef6fdf797d65bcd27519229ed3544e: does it succeed under EIP-8151 with 300,000 more gas, and how much more gas does it use than today's 140,256? Until then, that a higher limit fixes it rests on ecrecover forwarding all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
