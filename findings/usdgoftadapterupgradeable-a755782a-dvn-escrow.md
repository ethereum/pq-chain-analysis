---
id: usdgoftadapterupgradeable-a755782a-dvn-escrow
format: 2
title: 'USDG lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa755782a71bb7ae05ce9b74646ddb52206b96a65"
  name: "USDGOFTAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa755782a71bb7ae05ce9b74646ddb52206b96a65#code
  proxy_of: "0x9522133c663ba8c2a8a7b4f63dd2ac8dccce1505"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa65ac80044720bc551901ffb74fd49dce29c9448"
value:
  usd: 949567
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.'
evidence_level: onchain
checks:
- id: adapter
  call: '0xa755782a71bb7ae05ce9b74646ddb52206b96a65'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xa755782a71bb7ae05ce9b74646ddb52206b96a65'
  fn: token()(address)
  is: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  says: the adapter's token is USDG
  for:
  - what
  - evidence-1
- id: held
  call: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  fn: balanceOf(address)(uint256)
  args: ['0xa755782a71bb7ae05ce9b74646ddb52206b96a65']
  is: 949423097872
  says: the adapter holds 949,423 USDG
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xa755782a71bb7ae05ce9b74646ddb52206b96a65', 30367]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30367
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000a755782a71bb7ae05ce9b74646ddb52206b96a65000000000000000000000000000000000000000000000000000000000000769f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30367 needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xa755782a71bb7ae05ce9b74646ddb52206b96a65']
  is: '0xd3f64a0018f3eec5cff4d2e7e0bd1626baeb697d'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-373a6e5c", "source": "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-373a6e5c", "source": "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-373a6e5c", "call": "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0xa755782a71bb7ae05ce9b74646ddb52206b96a65", "fn": "peers(uint32)(bytes32)", "args": [30367], "is": "0x000000000000000000000000a755782a71bb7ae05ce9b74646ddb52206b96a65", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "Verification requires every required DVN and the configured optional threshold.", "for": ["what", "evidence-2", "notes"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "The OApp or its delegate can authorize configuration changes.", "for": ["action", "justification", "notes"]}
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: adapter holds 949,423 USDG; eid 30367 needs 3 required DVNs, 0 optional, each an ECDSA MultiSig DVN; no other card."
  claims: "b93a73a9c2f693b527d879ab68c65d02acb7be9ef81d1523e440678a776283b5"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: USDG adapter holds 949,423.10 USDG; endpoint 30367 path needs 3 required ECDSA multisig DVNs; delegate can setConfig (EndpointV2.sol:356); $949,567 recomputed at block 26588000 (USDG feed ~1.00015)."
  claims: "d9ee796559be3867cf2efe174179487aaffeef423e37a6af4a91e33e856f8a02"
related:
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 949,423 USDG on Ethereum and releases them when a transfer from another chain is verified. Its endpoint 30367 pathway needs 3 required DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xa755782a71bb7ae05ce9b74646ddb52206b96a65#readContract) is an OFT adapter for USDG and holds 949,423 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs for messages from endpoint 30367.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it and no optional DVNs are set (ReceiveUlnBase, lines 90-123). For eid 30367 (endpoint 30367), the adapter's busiest source over the 90 days to the block, the library 0xc02ab410 (default: false) requires 3 DVNs (0x373a6e5c, 0x589dedbd, 0xa59ba433), 1 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xd3f64a00 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,304 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x9522133c663ba8c2a8a7b4f63dd2ac8dccce1505
- EIP-1967 admin slot at block 26,588,000: 0xa65ac80044720bc551901ffb74fd49dce29c9448
- Sourcify/Blockscout for 0xa755782a71bb7ae05ce9b74646ddb52206b96a65: verified, name OptimizedTransparentUpgradeableProxy
- Sourcify/Blockscout for 0x9522133c663ba8c2a8a7b4f63dd2ac8dccce1505: verified, name USDGOFTAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 1 priced token (USDG) = $949,567
- Found from XATU traces: the endpoint called lzReceive on it, and it called USDG.transfer in 237 transactions, blocks 25,940,000 to 26,588,000.
- Config read for eid 30367 only; owner() is 0xd3f64a0018f3eec5cff4d2e7e0bd1626baeb697d.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum; other pathways are outside this claim.
- 2026-12-26: value recounted with the prices of #5500.
