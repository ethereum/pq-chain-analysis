---
id: etherfioftadapterupgradeable-cd2eb13d-dvn-escrow
format: 2
title: 'weETH lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  name: "EtherfiOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcd2eb13d6831d4602d80e5db9230a57596cdca63#code
  proxy_of: "0xa82cc578927058af14fd84d96a817dc85ac4f946"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa9e9bbf04f95688d7fd82036f83544630e463cac"
value:
  usd: 359697700
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- {id: unpaused, call: '0xcd2eb13d6831d4602d80e5db9230a57596cdca63', fn: 'paused()(bool)', is: false, says: 'The receive path is not paused.', for: [what, notes]}
- {id: inbound-capacity, call: '0xcd2eb13d6831d4602d80e5db9230a57596cdca63', fn: 'getAmountCanBeReceived(uint32)(uint256,uint256)', args: [30111], is: [0, 3000000000000000000000], says: 'The current inbound capacity is 3000 weETH, less than the whole balance.', for: [what, notes]}
- id: adapter
  call: '0xcd2eb13d6831d4602d80e5db9230a57596cdca63'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xcd2eb13d6831d4602d80e5db9230a57596cdca63'
  fn: token()(address)
  is: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  says: the adapter's token is weETH
  for:
  - what
  - evidence-1
- id: held
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args: ['0xcd2eb13d6831d4602d80e5db9230a57596cdca63']
  is: 226072584602648896598517
  says: the adapter holds 226,073 weETH
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xcd2eb13d6831d4602d80e5db9230a57596cdca63', 30111]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Optimism
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000cd2eb13d6831d4602d80e5db9230a57596cdca63000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002d00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Optimism requires 4 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xcd2eb13d6831d4602d80e5db9230a57596cdca63']
  is: '0xcd425f44758a08baab3c4908f3e3de5776e45d7a'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-06559ee3", "call": "0x06559ee34d85a88317bf0bfe307444116c631b67", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0xcd2eb13d6831d4602d80e5db9230a57596cdca63", "fn": "peers(uint32)(bytes32)", "args": [30111], "is": "0x0000000000000000000000005a7facb970d094b6c7ff1df0ea68d99e6e73cbff", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "Verification requires every required DVN and the configured optional threshold.", "for": ["what", "evidence-2", "notes"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "The OApp or its delegate can authorize configuration changes.", "for": ["action", "justification", "notes"]}
- id: second-need
  call: "0xcdd57d11476c22d265722f68390b036f3da48c21"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "the Safe behind the second route needs 6 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0xa9e9bbf04f95688d7fd82036f83544630e463cac"
  fn: "owner()(address)"
  is: "0x9f26d4c958fd811a1f59b01b86be7dffc9d20761"
  says: "the adapter's proxy admin obeys the timelock"
  for: [evidence-3, notes]
- id: second-2
  call: "0x9f26d4c958fd811a1f59b01b86be7dffc9d20761"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xcdd57d11476c22d265722f68390b036f3da48c21"]
  is: true
  says: "the Safe orders what the timelock does"
  for: [evidence-3, notes]
- id: second-3
  call: "0x9f26d4c958fd811a1f59b01b86be7dffc9d20761"
  fn: "getMinDelay()(uint256)"
  is: 864000
  says: "an order waits ten days, in seconds"
  for: [evidence-3, notes]
- id: second-power
  call: "0xa9e9bbf04f95688d7fd82036f83544630e463cac"
  from: "0x9f26d4c958fd811a1f59b01b86be7dffc9d20761"
  data: "0x9623609d000000000000000000000000cd2eb13d6831d4602d80e5db9230a57596cdca63000000000000000000000000a82cc578927058af14fd84d96a817dc85ac4f94600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the timelock can replace the adapter's code"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0xa9e9bbf04f95688d7fd82036f83544630e463cac"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x9623609d000000000000000000000000cd2eb13d6831d4602d80e5db9230a57596cdca63000000000000000000000000a82cc578927058af14fd84d96a817dc85ac4f94600000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c1c6fc3e2a84e3f6c6b468de15ce3e75d989bd1e/multisig-power/fork/ten-largest.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-d6de-71bd-88f6-036867beba43, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks and source establish four ECDSA DVN quorums, quorum-authorized admin access, packet verification and rate-limited weETH release; the delegate can change DVNs."
  claims: "8e9d6a073848a6735c6ef10e7a5c426ccd472246c58f6e7fbb1168863dad6285"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds. Only the new line, second-* checks, related and History changed vs main; 6-of-10 Safe proposes via the 10-day timelock that owns the proxy admin; second-power ok, stranger refused."
  claims: "62784b76efeffc5091b79d358f35337a01be9cd59e072a54ca8362104584b648"
related:
- gnosissafe-cdd57d11-admin-owner-keys
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 226,073 weETH. Its Optimism pathway requires four ECDSA-based DVNs. A quantum attacker could forge their quorums to release tokens to an attacker-chosen recipient, subject to the inbound rate limit. The adapter is not paused.

## Evidence

- The [adapter](https://etherscan.io/address/0xcd2eb13d6831d4602d80e5db9230a57596cdca63#readContract) is an OFT adapter for weETH and holds 226,073 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 4 DVNs for messages from Optimism.
- A second route: six forged owner keys of [the Safe](https://etherscan.io/address/0xcdd57d11476c22d265722f68390b036f3da48c21) that orders upgrades replace the adapter's code after ten days.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30111 (Optimism), the library 0xc02ab410 (default: false) requires 4 DVNs (0x06559ee3, 0x38027580, 0x589dedbd, 0xa59ba433), 0 optional, 45 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xcd425f44 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,129 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xa82cc578927058af14fd84d96a817dc85ac4f946
- EIP-1967 admin slot at block 26,588,000: 0xa9e9bbf04f95688d7fd82036f83544630e463cac
- Sourcify/Blockscout for 0xcd2eb13d6831d4602d80e5db9230a57596cdca63: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xa82cc578927058af14fd84d96a817dc85ac4f946: verified, name EtherfiOFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 2 priced tokens = $359,697,700
- Config read for eid 30111 only; owner() is 0xcd425f44758a08baab3c4908f3e3de5776e45d7a.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named pathway, DVNs, peer, pause and inbound capacity; other pathways are outside this claim.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0xcdd57d11 reach the same money. Rating unchanged: the owners can swap their keys.
