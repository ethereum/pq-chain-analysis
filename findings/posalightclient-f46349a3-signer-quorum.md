---
id: posalightclient-f46349a3-signer-quorum
format: 2
title: Darwinia light client takes roots on three forgeable relayer signatures
status: confirmed
severity: CRITICAL
justification: Three forged keys fake any message; relayers can only swap keys, and sign no payout that moves funds.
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
impact: funds-loss
action: Move the contracts that read this client to one that checks post-quantum signatures.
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
  - evidence-2
  - justification
  - action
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
  - evidence-3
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
  - evidence-3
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
  - evidence-3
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
- id: no-transfer
  selector: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: transfer(address,uint256)
  absent: true
  says: the code has no token transfer function
  for:
  - evidence-3
  - what
  - justification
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
related:
- posalightclient-f46349a3-rotate-signer-before-migrating
---

## What happens

This light client stores a Darwinia message root when three of its five relayers sign it with ECDSA, and Darwinia's message contract trusts that root. A quantum attacker who derives three relayer keys can store a false root. The relayers sign no payout; the client holds no ETH or tokens.

## Evidence

- [Source](https://etherscan.io/address/0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19#code): a zero recovery reverts (line 166), and only listed relayers count (line 465).
- The [last root](https://etherscan.io/tx/0x4ff532fcc2057488d35de4e13733eefb570e9157e5cd825b8b26f498f9a8e146) was imported in April 2023.
- The [client](https://etherscan.io/address/0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19) holds no ETH, and its signed calls only store roots or change the set.

## Reviewer notes

### Mechanism

import_message_commitment (529-544) checks the nonce and _check_relayer_signatures (459-465): threshold (3) signatures, each recovered with ECDSA, a listed relayer, rising order. add_relayer, remove_relayer, swap_relayer and change_threshold take the same signatures; nothing else writes the set. No owner, no proxy. The last root was imported in block 17,092,951. Darwinia's message verifier 0x1632822223f75599daed9045fead2e93c6b41cb7 reads this client's root to prove the messages it delivers; it last did so in block 17,092,978. The relayers can replace each other; no function changes the ECDSA check, and the message lane 0x169f28bf fixes its verifier at construction. Under the 00:04 ruling it stays CRITICAL: the code, the check and the lane's verifier are fixed, and the relayers sign message roots and set changes only, no payout; the client holds no ETH or tokens.

### Checks

- eth_getCode at block 26,700,000: 6,710 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19: verified, name POSALightClient
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- eth-bal: the client holds 0 ETH at block 26,700,000; its code has no transfer(address,uint256) selector
- import_message_commitment writes only the block number and the message root (lines 540-542); add_relayer rewrites the relayer list and count only (lines 307-310)
- VERIFIER() on 0x169f28bf is 0x1632822223f75599daed9045fead2e93c6b41cb7; LIGHT_CLIENT() on the verifier is this client; both fixed in code
- Ruled out: an owner that could replace the relayers: owner() doesn't answer.
- Ruled out: a payout by the relayers: their signed calls move no funds, and the client holds no ETH or tokens.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: kept CRITICAL under the lead's ruling on live signers on #5187: the code and check are fixed, and the relayers sign no payouts.
- 2026-12-25: confirmed at CRITICAL under the 00:04 ruling: the relayers sign message roots and set changes only, and the client holds no ETH or tokens; no payout path.
