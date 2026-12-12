---
id: contract-062be4e7-hyperlane-multisig-ism-validators
format: 2
title: Hyperlane merkle-root ISM trusts 3-of-5 fixed ECDSA validators
status: confirmed
severity: MEDIUM
justification: Forging three fixed validator keys passes any message; the fix is a new ISM the consumer moves to.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x062be4e7780b83add1ec832610a16253e8472fc1"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code
  proxy_of: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  copies: 4
  family: "0x0f5c88c33b15ee8aef9b37d646a91f04db8abe6098f6e0df84fd468ad61a0cab"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the origin chain's validators to post-quantum keys, or repoint the route to a new ISM, before relaying.
evidence_level: source
checks:
- id: vt
  call: "0x062be4e7780b83add1ec832610a16253e8472fc1"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - "0x1c0b14cba165a6ee6fcdd7cc5eb77e7fd75b49a8"
    - "0x46a9781108593c95b289dc3e1cd4f13ac93c4089"
    - "0x5957a112fd0c75077a3028c6f8c97da4717dd756"
    - "0x8ccf761bfcfa583f7cee2ada990de3a953d1f37a"
    - "0xb9d04a459072170beb13e7b5fcbcfcd3c097bcda"
  - 3
  says: the clone's fixed set is 5 validators with a threshold of 3
  for: [what, evidence-2]
- id: module-type
  call: "0x062be4e7780b83add1ec832610a16253e8472fc1"
  fn: moduleType()(uint8)
  is: 4
  says: the clone reports the merkle-root multisig ISM type of its implementation
  for: [notes]
- id: clone
  bytecode: "0x062be4e7780b83add1ec832610a16253e8472fc1"
  has: "363d3d373d3d3d3d60368038038091363936013d73d4dacca08737d2a910b4ad401f805f83d0c170f35af43d3d93803e603457fd5bf3"
  says: the runtime is a Hyperlane meta-proxy delegating to the StaticMerkleRootMultisigIsm, its validator set fixed
    in the appended metadata
  for: [proxy_of, upgradeable, what, evidence-1, action]
- id: team
  ref: "https://github.com/hyperlane-xyz/hyperlane-monorepo/blob/d396e2c553e4bed623646abbf30b964e0a8e1609/solidity/contracts/isms/multisig/StaticMultisigIsm.sol"
  says: the ISM implementation and its factory are Hyperlane's, published in the hyperlane-monorepo at this commit
  for: [notes]
- id: recover
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: verify recovers threshold ECDSA signatures and matches them to validators in order
  for: [what, evidence-1, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-5
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the clone runs Hyperlane's StaticMerkleRootMultisigIsm with a fixed 3-of-5 set (validatorsAndThreshold ok at the block); verify recovers threshold ECDSA in validator order"
  claims: "8aad4d5b6fa6823eeaa36a64d6b62d528c511b8512a4086f1841629404b2c8a2"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the clone runs Hyperlane's StaticMerkleRootMultisigIsm with a fixed 3-of-5 set (validatorsAndThreshold ok at the block); verify recovers threshold ECDSA in validator order"
  claims: "d1a1f07d2aa8357f71a8492577701bb2a99903479472b1b5d3eb214823ceea22"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xd4dacca0, verified on Sourcify or Blockscout (#1114)"
  claims: "3f826547d94ebb23678218a5399f605d2a4f0d55d505f8b000eacb098783dc7c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card check that ran passes; contract.project is now empty with the reason in History, and only the source fetch for the clone could not run (Blockscout HTTP 500)."
  claims: "f043c6804cb574b9f6a85dd44b20baaab532628a2d548a4b5f1aba59396b5e1d"
related: []
---

## What happens

This Hyperlane ISM clone passes an interchain message when 3 of its 5 fixed validators sign the checkpoint digest with ECDSA. The set is appended to the clone's code and cannot change; forging three keys fakes verification for whatever app routes through this ISM.

## Evidence

- [verify](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) recovers threshold ECDSA signatures and matches them to the fixed validators in order.
- The clone's [validatorsAndThreshold](https://etherscan.io/address/0x062be4e7780b83add1ec832610a16253e8472fc1#code) reads its 3-of-5 set from its own code.

## Reviewer notes

### Mechanism

The runtime is a Hyperlane MetaProxy clone of StaticMerkleRootMultisigIsm 0xd4dacca08737d2a910b4ad401f805f83d0c170f3; its validator set and threshold (3-of-5) are appended metadata read by validatorsAndThreshold (contracts/isms/multisig/StaticMultisigIsm.sol, abi.decode of MetaProxy.metadata()). AbstractMerkleRootMultisigIsm.verify first checks the metadata's merkle proof of the message id, then AbstractMultisigIsm.verify (lines 71-96) recovers threshold signatures with ECDSA.recover in validator order. moduleType() is 4 (merkle-root multisig). No owner or setter exists; a reroute needs the consuming application or Mailbox owner to point elsewhere, and none was established at the block. Same design as the filed contract-572c5674, contract-5bdfda33, contract-5eb42b1b and contract-eb2a48dd clones (message-id variant).

### Checks

- Header facts: the family counts 4 addresses running this implementation at block 26,590,000; none holds value; this one is the first row in file order.
- Rating: the fix is a new ISM that the consumer moves to, nobody being established who can change this one (MEDIUM).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-12: team name emptied for #2024. The code and its factory are Hyperlane's, but this clone was made through the permissionless factory by account 0x659279bd, which no Hyperlane record names, and nothing shows which app routes through it.
