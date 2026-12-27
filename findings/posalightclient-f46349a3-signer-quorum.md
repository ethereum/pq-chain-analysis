---
id: posalightclient-f46349a3-signer-quorum
format: 2
title: Darwinia's first light client takes roots on three forgeable signatures
status: confirmed
severity: LOW
justification: Both bridge contracts behind this client refuse its messages now; their admins could switch them back.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  name: POSALightClient
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Never point the two bridge contracts back to the endpoint this client serves, and keep new contracts off it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 464
  has: current = ECDSA.recover(dataHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
- id: zero
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 166
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a signature recovered as the zero address reverts
  for:
  - evidence-1
  - what
- id: signers
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 465
  has: require(current > last && relayers[current] != address(0) && current != SENTINEL, "!signer");
  says: each signer must be a listed relayer, in ascending order
  for:
  - evidence-1
  - what
  - justification
  - action
- id: count
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 459
  has: require(signatures.length >= requiredSignatures, "signatures");
  says: at least the threshold number of signatures is required
  for:
  - what
  - justification
  - action
- id: import-check
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 538
  has: _check_relayer_signatures(commitment_hash, signatures);
  says: the import checks the relayers' signatures
  for:
  - what
- id: import-fn
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 529
  has: function import_message_commitment(
  says: the import takes the commitment and its signatures as arguments
  for:
  - what
- id: upd-add
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 307
  has: _verify_relayer_signatures(ADD_RELAYER_SIG,
  says: add_relayer checks the current set's signatures first
  for:
  - what
- id: upd-remove
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 334
  has: _verify_relayer_signatures(REMOVE_RELAYER_SIG,
  says: remove_relayer checks the current set's signatures first
  for:
  - what
- id: upd-swap
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 363
  has: _verify_relayer_signatures(SWAP_RELAYER_SIG,
  says: swap_relayer checks the current set's signatures first
  for:
  - what
- id: upd-threshold
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 377
  has: _verify_relayer_signatures(CHANGE_THRESHOLD_SIG,
  says: change_threshold checks the current set's signatures first
  for:
  - what
- id: relayers
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: get_relayers()(address[])
  is:
  - '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  - '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  - '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  - '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  - '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  says: the relayer set is these five addresses
  for:
  - what
- id: threshold
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: get_threshold()(uint256)
  is: 3
  says: three signatures are required
  for:
  - what
- id: owner-reverts
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: owner()(address)
  reverts: 'true'
  says: 'owner() reverts: the contract has no owner function'
  for:
  - notes
- id: last
  tx: '0x4ff532fcc2057488d35de4e13733eefb570e9157e5cd825b8b26f498f9a8e146'
  ok: 'true'
  says: the last import this client accepted, in block 17,092,951
  for:
  - notes
- id: asked
  tx: '0xc04eaa91b52605267caa3d3a7951c281833c9e5987f5d95c8b517b6287745228'
  ok: 'true'
  says: a message delivery that read the root stored here, in block 17,092,978
  for:
  - notes
  - what
- id: no-proxy
  storage: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the implementation slot is empty: this code is not behind a proxy'
  for:
  - justification
  - notes
- id: no-upgrade
  selector: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: upgradeTo(address)
  absent: 'true'
  says: the code has no upgrade function, so the ECDSA check stays
  for:
  - justification
  - notes
- id: signer-1
  nonce: '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  is: 43
  says: relayer 0x953d65… has sent 43 transactions from its account
  for:
  - notes
- id: signer-2
  nonce: '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  is: 20
  says: relayer 0x7c9b3d… has sent 20 transactions from its account
  for:
  - notes
- id: signer-3
  nonce: '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  is: 69
  says: relayer 0x717c38… has sent 69 transactions from its account
  for:
  - notes
- id: signer-4
  nonce: '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  is: 123
  says: relayer 0x3e2524… has sent 123 transactions from its account
  for:
  - notes
- id: signer-5
  nonce: '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  is: 647
  says: relayer 0x2eabe5… has sent 647 transactions from its account
  for:
  - notes
- id: lane-verifier
  source: '0x169f28bfbffcddfdc772a94cf020bbb4cadc8e01'
  file: OutboundLane.sol
  line: 143
  has: IVerifier public immutable VERIFIER;
  says: Darwinia's message contract fixes its verifier at construction, so it cannot move to another client
  for:
  - justification
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  is: '0'
  says: the light client holds no ETH at the block
  for:
  - what
  - justification
  - notes
- id: import-writes
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  lines:
  - 540
  - 542
  has: latest_message_root = commitment.message_root;
  says: the relayer-signed import stores only the block number and the message root
  for:
  - what
  - justification
  - action
  - notes
- id: set-writes
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  lines:
  - 307
  - 310
  has: relayers[_relayer] = relayers[SENTINEL];
  says: the relayer-signed set change rewrites the relayer list and count only
  for:
  - justification
  - notes
- id: verifier
  call: '0x169f28bfbffcddfdc772a94cf020bbb4cadc8e01'
  fn: VERIFIER()(address)
  is: '0x1632822223f75599daed9045fead2e93c6b41cb7'
  says: the message lane fixes its verifier in code
  for:
  - justification
  - notes
- id: light-client
  call: '0x1632822223f75599daed9045fead2e93c6b41cb7'
  fn: LIGHT_CLIENT()(address)
  is: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  says: the verifier fixes this light client in code
  for:
  - justification
  - action
  - notes
- id: "old-lane"
  call: "0x4e210866d089856a8a0435965fefee19640487e5"
  fn: "VERIFIER()(address)"
  is: "0x1632822223f75599daed9045fead2e93c6b41cb7"
  says: "the lane that delivers messages trusts the verifier that reads this client"
  for: [what, notes]
- id: "old-endpoint"
  call: "0x9bc1c7567ddbcaf2212185b6665d755d842d01e4"
  fn: "inboundLane()(address)"
  is: "0x4e210866d089856a8a0435965fefee19640487e5"
  says: "this endpoint passes on the messages of that lane"
  for: [what, notes]
- id: "old-callees"
  call: "0x9bc1c7567ddbcaf2212185b6665d755d842d01e4"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x90753073214e51464983fa1109c0af25023e18af68c70d66fc572842c1a4c667"]
  is: 2
  says: "the endpoint can call two contracts"
  for: [what, justification, notes]
- id: "callee-1"
  call: "0x9bc1c7567ddbcaf2212185b6665d755d842d01e4"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x90753073214e51464983fa1109c0af25023e18af68c70d66fc572842c1a4c667", "0"]
  is: "0xfbad806bdf9cec2943be281fb355da05068de925"
  says: "the first is the token factory"
  for: [what, notes]
- id: "callee-2"
  call: "0x9bc1c7567ddbcaf2212185b6665d755d842d01e4"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x90753073214e51464983fa1109c0af25023e18af68c70d66fc572842c1a4c667", "1"]
  is: "0x5f8d4232367759bce5d9488d3ade77fcff6b9b6b"
  says: "the second is the liquidity bridge"
  for: [what, notes]
- id: "factory-moved"
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "messageEndpoint()(address)"
  is: "0xe420ae2e32bd218f240fd52176267e669c0622a4"
  says: "the token factory obeys a newer endpoint only"
  for: [what, evidence-2, justification, action, notes]
- id: "lp-moved"
  call: "0x5f8d4232367759bce5d9488d3ade77fcff6b9b6b"
  fn: "localEndpoint()(address)"
  is: "0xe420ae2e32bd218f240fd52176267e669c0622a4"
  says: "the liquidity bridge obeys the same newer endpoint only"
  for: [what, evidence-2, justification, action, notes]
- id: "lp-refuses"
  source: "0xd4d94a7ddf49be9917dd89ac136149d5dcb44717"
  file: "LpSub2EthBridge.sol"
  line: 1898
  has: "localEndpoint == msg.sender"
  says: "the liquidity bridge refuses a message from any other endpoint"
  for: [justification, notes]
- id: "factory-refuses"
  source: "0x1928c29b8ecd6c877a2e6bef01bd50c72e1be0cc"
  file: "Erc20Sub2EthMappingTokenFactory.sol"
  line: 2177
  has: "messageEndpoint == msg.sender"
  says: "the token factory refuses a message from any other endpoint"
  for: [justification, notes]
- id: "factory-setter"
  source: "0x1928c29b8ecd6c877a2e6bef01bd50c72e1be0cc"
  file: "Erc20Sub2EthMappingTokenFactory.sol"
  line: 2353
  has: "function setMessageEndpoint(address _messageEndpoint) external onlyAdmin"
  says: "the token factory admin can change its endpoint in one call"
  for: [evidence-3, justification, action, notes]
- id: "factory-admin"
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x9729b62c1a280a968a683045fd5bbd60b97be4a6b7b0a5b624c9bbc54d6f3b59", "0"]
  is: "0x4710573b853fdd3561cb4f60ec9394f0155d5105"
  says: "the token factory admin"
  for: [evidence-3, action, notes]
- id: "factory-admins"
  call: "0xfbad806bdf9cec2943be281fb355da05068de925"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x9729b62c1a280a968a683045fd5bbd60b97be4a6b7b0a5b624c9bbc54d6f3b59"]
  is: 1
  says: "it is the only admin"
  for: [evidence-3, notes]
- id: "multisig-two"
  call: "0x4710573b853fdd3561cb4f60ec9394f0155d5105"
  fn: "required()(uint256)"
  is: 2
  says: "that admin is a multisig that needs two confirmations"
  for: [evidence-3, notes]
- id: "multisig-owners"
  call: "0x4710573b853fdd3561cb4f60ec9394f0155d5105"
  fn: "getOwners()(address[])"
  is: ["0x00e3993566b34e5367d1c602439997bd08c11ff7", "0x52386be2397e8eac26298f733b390684203fb580", "0x570fca2c6f902949dbb90664be5680fec94a84f6"]
  says: "it has three owners"
  for: [evidence-3, notes]
- id: "lp-setter"
  source: "0xd4d94a7ddf49be9917dd89ac136149d5dcb44717"
  file: "LpSub2EthBridge.sol"
  line: 1922
  has: "function updateMessageEndpoint(address _localEndpoint, address _remoteEndpoint) external onlyDao"
  says: "the liquidity bridge admin can change its endpoint in one call"
  for: [evidence-3, justification, action, notes]
- id: "lp-admin"
  call: "0x5f8d4232367759bce5d9488d3ade77fcff6b9b6b"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x9729b62c1a280a968a683045fd5bbd60b97be4a6b7b0a5b624c9bbc54d6f3b59", "0"]
  is: "0x88a39b052d477cfde47600a7c9950a441ce61cb4"
  says: "the liquidity bridge admin"
  for: [evidence-3, action, notes]
- id: "lp-admins"
  call: "0x5f8d4232367759bce5d9488d3ade77fcff6b9b6b"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x9729b62c1a280a968a683045fd5bbd60b97be4a6b7b0a5b624c9bbc54d6f3b59"]
  is: 1
  says: "it is the only admin"
  for: [evidence-3, notes]
- id: "lp-admin-account"
  code: "0x88a39b052d477cfde47600a7c9950a441ce61cb4"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "that admin is one account, with an EIP-7702 delegation"
  for: [evidence-3, notes]
- id: "received"
  call: "0x4e210866d089856a8a0435965fefee19640487e5"
  fn: "inboundLaneNonce()(uint64,uint64)"
  is: [47, 48]
  says: "the last message the lane delivered is number 48"
  for: [notes]
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: three of five relayers sign roots and set changes only; the client holds no ETH or tokens and has no transfer function; the lane and verifier fix it in code; rated CRITICAL."
  claims: "c5a68f5c78a0147fae747da73021faf848952de24e9cbc01924b0bd6e9393ad0"
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: three of five relayers sign roots and set changes only; the client holds no ETH or tokens and has no transfer function; the lane and verifier fix it in code; rated CRITICAL."
  claims: "279d8d578f0fb8a13ebaf41be7d07f9f7224a09e03f83ec0500430cc0a9b4370"
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both consumers now point at endpoint 0xe420ae2e (light client 0x2802e5fa) and require that endpoint as sender, so nothing pays through this client unless an admin switches one back; LOW fits."
  claims: "d3e5928a693755af1fe4e7c6e635a140c4f4077780ad49d28e395d7209c623bc"
related:
- posalightclient-f46349a3-rotate-signer-before-migrating
---

## What happens

This light client stores a Darwinia message root when three of its five relayers sign it with ECDSA, and Darwinia's first message lane trusts that root. A quantum attacker who derives three relayer keys can fake a message. The two bridge contracts behind that lane moved to a newer one and refuse it.

## Evidence

- [Source](https://etherscan.io/address/0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19#code): a zero recovery reverts (line 166), and only listed relayers count (line 465).
- The [token factory](https://etherscan.io/address/0xfbad806bdf9cec2943be281fb355da05068de925#readProxyContract) and the [liquidity bridge](https://etherscan.io/address/0x5f8d4232367759bce5d9488d3ade77fcff6b9b6b#readProxyContract) obey a newer endpoint, not the one this client serves.
- One call can point each back: the factory by a [multisig](https://etherscan.io/address/0x4710573b853fdd3561cb4f60ec9394f0155d5105) with two of three owners, the liquidity bridge by [one account](https://etherscan.io/address/0x88a39b052d477cfde47600a7c9950a441ce61cb4).

## Reviewer notes

### Mechanism

import_message_commitment (529-544) checks the nonce and _check_relayer_signatures (459-465): threshold (3) signatures, each recovered with ECDSA, a listed relayer, rising order. add_relayer, remove_relayer, swap_relayer and change_threshold take the same signatures; nothing else writes the set. No owner, no proxy. The last root was imported in block 17,092,951; Darwinia's verifier 0x16328222 last read it in block 17,092,978. Inbound lane 0x4e210866 delivers its messages to endpoint 0x9bc1c756, which can call two contracts: token factory 0xfbad806b and liquidity bridge 0x5f8d4232. Both now take messages from endpoint 0xe420ae2e only, whose light client is 0x2802e5fa (its own card). Rated LOW (exposure rubric, step 3): the newer path exists and nothing can be taken through this one.

### Checks

- eth_getCode at block 26,700,000: 6,710 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19: verified, name POSALightClient
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Run on a fork at the block, with three test relayers written into each client: a forged withdrawal of a user's 100,025 locked RING is delivered through this client's lane and the liquidity bridge refuses it ("invalid endpoint"); the same message through the newer client pays the forger.
- Switching back, on the same fork: 0x88a39b05 calls updateMessageEndpoint on the liquidity bridge, and the forged withdrawal through this client then pays the 100,025 RING. Multisig 0x4710573b can switch the token factory with setMessageEndpoint. The old endpoint still lists both contracts. A stranger is refused on both.
- No message waits in the old lane: its sender on Darwinia (0xca3749c8, read at Darwinia block 14,398,723) has sent 48 and all 48 are confirmed; the last one delivered here is number 48. In the other direction 79 of 79 are confirmed.
- Ruled out: an owner that could replace the relayers: owner() doesn't answer.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: kept CRITICAL under the ruling on live signers (#5187): the code and check are fixed.
- 2026-12-26: re-rated CRITICAL to LOW (exposure rubric, step 3): the contracts behind this client were switched to a newer endpoint, and refused a forged message in a fork test.
