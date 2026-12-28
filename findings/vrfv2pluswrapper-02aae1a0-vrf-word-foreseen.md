---
id: vrfv2pluswrapper-02aae1a0-vrf-word-foreseen
format: 2
title: Chainlink's VRF v2.5 wrapper relays words a quantum attacker can compute early
status: confirmed
severity: MEDIUM
justification: "A recovered oracle key learns every word early; the fix is a post-quantum relay that its consumers move to."
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0x02aae1a04f9828517b3007f83f6181900cad910c"
  name: "VRFV2PlusWrapper"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x02aae1a04f9828517b3007f83f6181900cad910c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d"
value:
  usd: 35775
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Disable the wrapper and move direct-payment users to a post-quantum relay when the key is no longer safe
evidence_level: source
checks:
- id: relay
  source: '0x02aae1a04f9828517b3007f83f6181900cad910c'
  file: VRFV2PlusWrapper.sol
  line: 629
  has: "bool success = _callWithExactGas(callback.callbackGasLimit, callbackAddress, resp);"
  says: the wrapper forwards the coordinator's word to the paying consumer's callback and nothing more
  for:
  - what
  - evidence-1
  - justification
- id: disable
  source: '0x02aae1a04f9828517b3007f83f6181900cad910c'
  file: VRFV2PlusWrapper.sol
  line: 611
  has: "function disable() external onlyOwner {"
  says: the owner can disable new requests; existing ones still fulfil
  for:
  - action
  - evidence-2
- id: team
  ref: "https://github.com/smartcontractkit/chainlink/blob/697e469e41e640c8c71214461426174340527b4b/contracts/src/v0.8/vrf/dev/VRFV2PlusWrapper.sol"
  says: the wrapper's own source in Chainlink's repository
  for:
  - project
- id: whose
  source: '0x02aae1a04f9828517b3007f83f6181900cad910c'
  file: VRFV2PlusWrapper.sol
  line: 575
  has: "function withdraw(address _recipient) external onlyOwner {"
  says: the LINK it holds is request revenue and float the owner sweeps out
  for:
  - whose
- id: coordinator
  call: "0x02aae1a04f9828517b3007f83f6181900cad910c"
  fn: "s_vrfCoordinator()(address)"
  is: "0xd7f86b4b8cae7d942340ff628f82735b7a20893a"
  says: "the wrapper takes its words from Chainlink's v2.5 coordinator 0xd7f86b4b"
  for: [what, notes]
- id: no-upgrade
  selector: "0x02aae1a04f9828517b3007f83f6181900cad910c"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the wrapper has no upgrade function"
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a27777-2771-7316-8485-a7b96d02c1e2"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: the wrapper forwards the coordinator's word to the paying consumer's callback and adds no check of its own, and the owner can disable new requests while fulfilled ones still land. The relay path is live and the owner is one known operator, so LOW fits the rubric. I corrected whose from users to operator before checking: the only outflows are the owner-only withdraw and withdrawNative sweeps and there is no refund path, so the held fees and float are the operator's, which is what the whose check's source line shows. Header facts re-read clean."
  claims: "ecfda442a22fc8eb547769d8a3be6c3aec48e710456748cb0a5c49be23d09ba9"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both fixes landed: History now rests on the design and fix, and the coordinator and no-upgrade claims have checks that re-ran ok. MEDIUM follows (immutable relay, consumers move)."
  claims: "4105255ce765ccc9fe8258910c6109821eb68f7f3115c7bea31517f715fde2a7"
related: [vrfcoordinatorv2-5-d7f86b4b-vrf-secp256k1]
---

## What happens

The wrapper lets consumers buy Chainlink VRF v2.5 randomness per request without a subscription: it takes the payment, requests from the coordinator, and forwards the word to the payer's callback. A quantum attacker with an oracle key learns each word before the wrapper relays it.

## Evidence

- fulfillRandomWords forwards the word to the consumer's rawFulfillRandomWords and stops there. [VRFV2PlusWrapper.sol](https://etherscan.io/address/0x02aae1a04f9828517b3007f83f6181900cad910c#code).
- The owner can disable new requests without touching fulfilled ones. [VRFV2PlusWrapper.sol](https://etherscan.io/address/0x02aae1a04f9828517b3007f83f6181900cad910c#code).

## Reviewer notes

### Mechanism

requestRandomWordsInNative (line 538) takes the payer's ETH, records the callback and requests from the coordinator; fulfillRandomWords (line 618) looks up the callback, deletes it and relays the word with exact gas (line 629), emitting WrapperFulfillmentFailed if the consumer reverts. The wrapper adds no check of its own on the word: what a foreseen word takes is decided by each consumer contract behind it. Its 35,775 USD at the block is request float and revenue the owner sweeps (withdraw, line 575; withdrawNative, line 589). Rated MEDIUM (exposure rubric, step 3): the wrapper can't change, so its consumers must move to a new relay. Disabling it only stops new requests (disable).

### Checks

- eth_getCode at block 26,630,000: 14,693 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,630,000: 0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d
- Sourcify/Blockscout/Routescan for 0x02aae1a04f9828517b3007f83f6181900cad910c: verified, name VRFV2PlusWrapper
- value at block 26,630,000: 24.79 ETH + 1 priced token = $35,775

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): the wrapper cannot change, so the fix is a new relay that its consumers move to.
