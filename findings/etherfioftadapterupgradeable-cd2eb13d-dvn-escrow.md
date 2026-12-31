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
- id: second-other-cancel
  call: "0x9f26d4c958fd811a1f59b01b86be7dffc9d20761"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0x055a8b2b65d0ab4e0c17a0168d032464b7e97bdf"]
  is: true
  says: "one other account may cancel an order"
  for: [notes]
- id: second-other-need
  call: "0x055a8b2b65d0ab4e0c17a0168d032464b7e97bdf"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it is a Safe that needs four signatures"
  for: [notes]
- id: second-other-owners
  call: "0x055a8b2b65d0ab4e0c17a0168d032464b7e97bdf"
  fn: "getOwners()(address[])"
  is: ["0xd31801147f32a908e036db05845288c42eba7b16", "0xba1a5e7f38c9550e930dd383c16c88c8fd4a6f8c", "0xa195d4a57c4802651f67fb56349e10a7addadd82", "0xf5c923735dbd50c73c81e93763b140f366436056", "0x58fd66349bd894c7c39351db563d06e379c416a3", "0x0d27c09c8f1f0cf36b0bd7e69fba67d58944f1fa"]
  says: "its six owners"
  for: [notes]
- id: third-threshold
  call: "0x2aca71020de61bb532008049e1bd41e451ae8adc"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four of its owners run a transaction"
  for: [evidence-3, notes]
- id: third-owners
  call: "0x2aca71020de61bb532008049e1bd41e451ae8adc"
  fn: "getOwners()(address[])"
  is: ["0xde3bf1fa3b3829342bc4356592bb7cf3baad8264", "0xe63794cf405678382764a4dec1e56c43b45605c9", "0x566e58ac0f2c4bcaf6de63760c56cc3f825c48f5", "0x84997ff27ef5d5e0a40a52aa06ddb7fcb35266ff", "0x5dfb8bc4830ccf60d469d546aec36531c97b96b5", "0xfa238cb37e58556b23ea45643ffe4da382162a53", "0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42"]
  says: "its seven owners"
  for: [evidence-3, notes]
- id: third-owner-1
  code: "0xde3bf1fa3b3829342bc4356592bb7cf3baad8264"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: third-owner-2
  code: "0xe63794cf405678382764a4dec1e56c43b45605c9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: third-owner-3
  code: "0x566e58ac0f2c4bcaf6de63760c56cc3f825c48f5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: third-owner-4
  code: "0x84997ff27ef5d5e0a40a52aa06ddb7fcb35266ff"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: third-owner-5
  code: "0x5dfb8bc4830ccf60d469d546aec36531c97b96b5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: third-owner-6
  code: "0xfa238cb37e58556b23ea45643ffe4da382162a53"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: third-owner-7
  code: "0x5c8c76f2e990f194462dc5f8a8c76ba16966ed42"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [evidence-3, notes]
- id: third-wait
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "an order waits two days in the timelock"
  for: [evidence-3, notes]
- id: third-may-order
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x2aca71020de61bb532008049e1bd41e451ae8adc"]
  is: true
  says: "this Safe may order changes in the timelock"
  for: [evidence-3, notes]
- id: third-may-run
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x2aca71020de61bb532008049e1bd41e451ae8adc"]
  is: true
  says: "and run them after the wait"
  for: [evidence-3, notes]
- id: third-owner-of
  call: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  fn: "owner()(address)"
  is: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  says: "the adapter obeys the timelock"
  for: [evidence-3, notes]
- id: third-new-peer
  call: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  is: "0x"
  says: "the timelock can make an account of its choice the sender the adapter trusts on Arbitrum"
  for: [evidence-3, notes]
- id: third-new-limit
  call: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  data: "0xf51b1aca00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000759e00000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"
  from: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  is: "0x"
  says: "and set the limit on what one chain may release"
  for: [evidence-3, notes]
- id: third-new-peer-stranger
  call: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [evidence-3, notes]
- id: third-other-cancel
  call: "0xcd425f44758a08baab3c4908f3e3de5776e45d7a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0x055a8b2b65d0ab4e0c17a0168d032464b7e97bdf"]
  is: true
  says: "one other Safe may cancel an order"
  for: [evidence-3, notes]
- id: third-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19d7c33accbcffcc59466a41075c7b57840e59b4/multisig-power/fork/etherfi-owner.txt"
  says: "the run on a fork: four keys, two days, and one message releases everything; three keys are refused"
  for: [evidence-3, notes]
- id: third-no-peer
  call: "0xcd2eb13d6831d4602d80e5db9230a57596cdca63"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "today the adapter trusts no sender on Arbitrum (LayerZero number 30110)"
  for: [notes]
- id: second-own-cancel
  call: "0x9f26d4c958fd811a1f59b01b86be7dffc9d20761"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0xcdd57d11476c22d265722f68390b036f3da48c21"]
  is: true
  says: "the Safe whose keys are forged may cancel too"
  for: [notes]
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
- who: "skylenet:T-01a2caaa-7b99-7105-8783-3714cd41a767, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: Optimism's receive library needs four ECDSA DVNs, the adapter holds 226,073 weETH and is unpaused, and the 4-of-7 Safe's two-day timelock can set peer and lift the limit."
  claims: "769711d11849b9a43d58b26a63c7c70133aa8f4caf13a2bc22ef206769c3ed8f"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two new checks pass: peers(30110) is zero, so 'trusts none on Arbitrum' holds (setPeer eid 0x759e = 30110); the 2-day timelock's canceller role is held by 0xcdd57d11. MEDIUM stands."
  claims: "f81387991aac0eef6b3e0c497089d1934f9c192e58e9a6ed0bb9f7f278452eb3"
related:
- gnosissafe-2aca7102-admin-owner-keys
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
- Shorter: four forged keys of [the owners' Safe](https://etherscan.io/address/0x2aca71020de61bb532008049e1bd41e451ae8adc) name a trusted sender and lift the limit after two days. Six of [another](https://etherscan.io/address/0xcdd57d11476c22d265722f68390b036f3da48c21) replace the code after ten.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30111 (Optimism), the library 0xc02ab410 (default: false) requires 4 DVNs (0x06559ee3, 0x38027580, 0x589dedbd, 0xa59ba433), 0 optional, 45 confirmations. 4 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xcd425f44 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

The shortest route: the 4-of-7 Safe 0x2aca7102 orders the two-day timelock that owns the adapter. It names a sender of its own on Arbitrum, where the adapter trusts none today, and lifts the inbound limit. One message of that sender then takes all the weETH. The Safe 0x055a8b2b can cancel.

The second route replaces the adapter's code, so the inbound rate limit in that code doesn't hold against it. Two Safes can cancel during the ten days: 0xcdd57d11, whose keys are the forged ones, and the 4-of-6 Safe 0x055a8b2b.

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
- 2026-12-31: the rate limit said to cover only the first route, and who can cancel the second; a shorter route added, four keys and two days (#209).
- 2026-12-31: the chain of the shorter route named; who may cancel checked (#6815)
