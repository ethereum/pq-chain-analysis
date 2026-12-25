---
id: contract-3ba17675-signer-quorum
format: 2
title: "Token route accepts messages on four of six ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Four forged validator keys fake a message that releases tokens; the owner can replace the validators."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3ba17675f0d319c89d70722f6eb07790df0b254b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3ba17675f0d319c89d70722f6eb07790df0b254b#code
  proxy_of: "0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4d78a2182a7cd3a370d73e6651ef4b32c2dd8bdb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the token route to a check of post-quantum validator signatures."
evidence_level: executed
checks:
- id: "setter-sel"
  selector: "0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a"
  fn: "setValidatorsAndThreshold(address[],uint8)"
  says: "the code has the function that replaces the validator set"
  for:
  - evidence-1
- id: "not-owner"
  call: "0x3ba17675f0d319c89d70722f6eb07790df0b254b"
  data: "0xd1b7d63e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Ownable: caller is not the owner"
  says: "anyone else is refused"
  for:
  - evidence-1
- id: "recover"
  bytecode: "0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a"
  has: "4051602081039080840390855afa15801561"
  says: "the code calls the ecrecover precompile with all remaining gas"
  for:
  - what
- id: "threshold"
  call: "0x3ba17675f0d319c89d70722f6eb07790df0b254b"
  fn: "threshold()(uint8)"
  is: "4"
  says: "four validator signatures are needed at the block"
  for:
  - what
- id: "recipient-ism"
  call: "0x950f1880d15724349c6d783e7bcdbf6164840558"
  fn: "interchainSecurityModule()(address)"
  is: "0x3ba17675f0D319C89D70722f6eb07790DF0B254B"
  says: "the token route that receives these messages names this address as its verifier"
  for:
  - what
- id: "owner"
  call: "0x3ba17675f0d319c89d70722f6eb07790df0b254b"
  fn: "owner()(address)"
  is: "0x4d78a2182a7cd3a370d73e6651ef4b32c2dd8bdb"
  says: "the owner at the block, a contract"
  for:
  - justification
  - action
- id: "owner-pass"
  call: "0x3ba17675f0d319c89d70722f6eb07790df0b254b"
  data: "0xd1b7d63e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4d78a2182a7cd3a370d73e6651ef4b32c2dd8bdb"
  is: "0x"
  says: "the owner can install a new validator set at the block"
  for:
  - justification
  - action
- id: "no-pending"
  call: "0x3ba17675f0d319c89d70722f6eb07790df0b254b"
  fn: "pendingOwner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no ownership transfer is pending"
  for:
  - notes
- id: "owner-safe"
  call: "0x4d78a2182a7cd3a370d73e6651ef4b32c2dd8bdb"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the owner Safe needs 4 confirmations"
  for:
  - justification
  - action
  - notes
- id: "route-weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x950f1880d15724349c6d783e7bcdbf6164840558"]
  is: 0
  says: "the token route holds no WETH at the block"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify accepts 4 of 6 validator ECDSA signatures for the WETH route; the owner Safe can replace validators and the route can switch modules, so MEDIUM fits; the route holds nothing at the block."
  claims: "119ab8bca5c823813ef570717d702bf2bf0e21e6381a4b5df5f446e4d5c72dc8"
related:
- contract-3ba17675-rotate-signer-before-migrating
---

## What happens

A cross-chain token route asks this contract whether a message is genuine. It says yes when four of its six validators have signed with ECDSA. A quantum attacker who derives four keys can fake a transfer and have the route pay out.

## Evidence

- [The code](https://etherscan.io/address/0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a#code) has an owner-only setValidatorsAndThreshold.

## Reviewer notes

### Mechanism

verify recovers each signature with one STATICCALL to the precompile that forwards all gas, and reverts with '!threshold' unless the recovered addresses match the stored validators in order. At the block it stores 6 validators and a threshold of 4. The recipient 0x950f1880… names this address as its security module, so the Mailbox 0xc005dc82… calls verify on every process() for that recipient (its last WETH transfer was at block 26,691,741). The owner is 0x4d78a218…, a Safe needing 4 of its 6 owners; no transfer of ownership is pending. With 6 validators and a threshold of 4, one validator migrating leaves the set able to sign; three would stop deliveries until the owner replaces them. Rated MEDIUM (exposure rubric, step 3): the route can be pointed to a new verifier.

### Checks

- eth_getCode at block 26,700,000: 45 bytes
- EIP-1167 clone of 0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x4d78a2182a7cd3a370d73e6651ef4b32c2dd8bdb
- Sourcify and Etherscan for 0x3ba17675f0d319c89d70722f6eb07790df0b254b: not verified
- Sourcify and Etherscan for 0xf1ad3c0e65ac66ac2a73db35b4f9e8e99df6e46a: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass without the keys: four listed validators' signatures are required.
- Re-checked at block 26,700,000: pendingOwner is zero and the owner Safe has threshold 4 of 6 owners; the route 0x950f...0558 (wrappedToken WETH) holds no WETH and no ETH, and its WETH moved 10 times up to block 26,691,741.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; corrected the owner (accepted, not pending) and added the route holding check.
