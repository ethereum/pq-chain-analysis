---
id: eternalstorageproxy-0bbb04f1-validator-signatures
format: 2
title: Bridge AMB relays messages on one stored validator key the owner can replace
status: confirmed
severity: LOW
justification: A forged validator signature executes any relayed message; the owner re-keys by calls.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0bbb04f132ca55d11d9a6e24a79660d4efcd5cc3"
  name: "ForeignAMB"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bbb04f132ca55d11d9a6e24a79660d4efcd5cc3#code
  proxy_of: "0x7423c8479fe83043b07685977c8dd85632b50fc0"
  copies: 1
  family: "0x51edc61a5f8ef5bb975de20c8f48308c6a1b4522fd5cea58277d7f06da099b8b"
  upgradeable: "yes"
  admin: "0xb4265633387dae42a822c5daf2f90c8d799c9455"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the validator key to post-quantum signing, or repoint the bridge, before relaying value on it.
evidence_level: source
checks:
- id: impl
  call: "0x0bbb04f132ca55d11d9a6e24a79660d4efcd5cc3"
  fn: implementation()(address)
  is: "0x7423c8479fe83043b07685977c8dd85632b50fc0"
  says: the EternalStorageProxy serves the verified ForeignAMB implementation and can be re-pointed by its owner
  for: [proxy_of, name, upgradeable, what, action]
- id: threshold
  call: "0x0bbb04f132ca55d11d9a6e24a79660d4efcd5cc3"
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature relays a message
  for: [what, justification, evidence-2]
- id: validators
  call: "0xe497d517504caf9675a72cb5707e4d1c4bfeb1fd"
  fn: validatorList()(address[])
  is:
  - "0xc18516ce413cb899bc3f8bba4c204bf97be990e6"
  says: the bridge's validator set is one key
  for: [what, evidence-1, justification, evidence-2]
- id: recover
  source: "0x7423c8479fe83043b07685977c8dd85632b50fc0"
  file: contracts/libraries/Message.sol
  lines: [123, 128]
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: executeSignatures recovers each signature with ecrecover and requires the signer to be a stored validator
  for: [what, evidence-1, justification]
- id: dst
  call: "0x0bbb04f132ca55d11d9a6e24a79660d4efcd5cc3"
  fn: destinationChainId()(uint256)
  is: 696991
  says: the bridge's configured destination chain
  for: [notes]
- id: claim
  source: "0x7423c8479fe83043b07685977c8dd85632b50fc0"
  file: contracts/upgradeable_contracts/arbitrary_message/BasicAMB.sol
  line: 109
  has: "function claimTokens(address _token, address _to) external onlyIfUpgradeabilityOwner"
  says: the proxy owner can sweep any token or the native coin out of the bridge
  for: [notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-4
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: one stored validator with threshold one (validators, threshold) recovers by ecrecover (recover-src); the owner can repoint the bridge (impl)"
  claims: "cbb10dc2089de6e4dec73cd5664b8892df9abc0af533a75177ea7c97534f0351"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One stored validator at threshold 1 (validators, threshold) recovers by ecrecover (Message.sol:123-124); Hashi is off (BasicBridge.sol:29-30), no pause closes executeSignatures; no duplicate."
  claims: "cae42541b06bd4514733a0409a2f13a10782e73de9b413edaadfa6f55da22f56"
related: []
---

## What happens

This Omnibridge-style ForeignAMB instance executes a relayed cross-chain message when one signature recovers to its single stored validator. A forger of that key executes any message on the destination chain; the bridge owner can replace the validator by a call.

## Evidence

- [Message](https://etherscan.io/address/0x7423c8479fe83043b07685977c8dd85632b50fc0#code) recovers each signature with ecrecover and requires it to be in the validator contract's list.
- The bridge's [validator set](https://etherscan.io/address/0xe497d517504caf9675a72cb5707e4d1c4bfeb1fd#code) holds one validator with a threshold of one.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy (owned by 0xb4265633387dae42a822c5daf2f90c8d799c9455) serving ForeignAMB 0x7423c8479fe83043b07685977c8dd85632b50fc0, configured for destination chain 696991 (dst). executeSignatures (BasicForeignAMB.sol line 15) calls Message.parseAndCall with the signature blob; Message's validation loop (contracts/libraries/Message.sol lines 111-129) recovers requiredSignatures signatures with ecrecover and requires each to be in BridgeValidators 0xe497d517504caf9675a72cb5707e4d1c4bfeb1fd, whose list holds the single key 0xc18516ce413cb899bc3f8bba4c204bf97be990e6 at the threshold of 1. Same EternalStorageProxy design as the filed eternalstorageproxy-4aa42145 and 4c36d291 xDAI bridge cards (PQ-5 there, a 4-of-15 committee; here one key authorises every message, so PQ-4).

Exits: claimTokens(_token, _to) (BasicAMB.sol line 109) sends all of any ERC20 or the native coin to any address, callable only by the proxy owner (claim). It is the owner's sweep of whatever the contract holds. The fix for the signature itself is a validator-set change by the owner or a new deployment.

### Checks

- Header facts: this address alone, at block 26,590,000; its ETH balance read 0 at the block, tokens were not read.
- Rating: the owner can change the validator set by calls (LOW).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
