---
id: stakedusdeoftadapter-211cc4dd-dvn-escrow
format: 2
title: 'sUSDe lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2"
  name: "StakedUSDeOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe8dc0fab349ea169283c48ccfd09d797e6db7c94"
value:
  usd: 141360172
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
  call: '0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2'
  fn: token()(address)
  is: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  says: the adapter's token is sUSDe
  for:
  - what
  - evidence-1
- id: held
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args: ['0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2']
  is: 112015537952789000000000000
  says: the adapter holds 112,015,538 sUSDe
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2', 30383]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30383
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000211cc4dd073734da055fbf44a2b4667d5e5fe5d200000000000000000000000000000000000000000000000000000000000076af'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008bd47cbd47980cc6f3f8451fa7586548014b10db0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000394fe81886baf6e2d5bee37ffa24b07133c320c6000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30383 needs 2 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2']
  is: '0xe8dc0fab349ea169283c48ccfd09d797e6db7c94'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-8bd47cbd", "source": "0x8bd47cbd47980cc6f3f8451fa7586548014b10db", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-8bd47cbd", "source": "0x8bd47cbd47980cc6f3f8451fa7586548014b10db", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-8bd47cbd", "call": "0x8bd47cbd47980cc6f3f8451fa7586548014b10db", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-394fe818", "source": "0x394fe81886baf6e2d5bee37ffa24b07133c320c6", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-394fe818", "source": "0x394fe81886baf6e2d5bee37ffa24b07133c320c6", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-394fe818", "call": "0x394fe81886baf6e2d5bee37ffa24b07133c320c6", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2", "fn": "peers(uint32)(bytes32)", "args": [30383], "is": "0x000000000000000000000000211cc4dd073734da055fbf44a2b4667d5e5fe5d2", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "Verification requires every required DVN and the configured optional threshold.", "for": ["what", "evidence-2", "notes"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "The OApp or its delegate can authorize configuration changes.", "for": ["action", "justification", "notes"]}
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #401 second-reading follow-ups (lockbox-token value, optional-DVN threshold, operator gate): every check re-read passes and each changed claim is backed."
  claims: "99ad0f9c1317d816c8774156f584c67502c678df69a4db0d157e487e7a843622"
- who: "skylenet:T-01a25ad7-d6de-71bd-88f6-036867beba43, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks and source establish ECDSA quorums for all configured DVNs, quorum-authorized admin changes, ULN packet verification, escrow transfers, and delegate-controlled configuration."
  claims: "be63c66beafc8e0b1ac76e90211726efc2da9db591bd0fb87cbbf42a2233ee82"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ULN for eid 30383 needs 2 required + 2-of-3 optional ECDSA DVNs with quorums 2,1 and 2,1,1; lowest set is 2+1+1+1=5 keys; adapter holds 112,015,538 sUSDe (read ok)."
  claims: "d6c7dafc26e86f998d8585685d38edc1b6897c37baa8b2b814d411fd3c7b81e1"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-38027580-dvn-ecdsa-signers
- dvn-394fe818-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-8bd47cbd-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 112,015,538 sUSDe and releases them on a verified cross-chain transfer. Its endpoint 30383 pathway needs 2 required DVNs plus 2 of 3 optional DVNs. All five check ECDSA signer keys, and five forged keys meet the lowest quorums that release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2#readContract) is an OFT adapter for sUSDe and holds 112,015,538 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 2 required DVNs plus 2 of 3 optional DVNs for messages from endpoint 30383.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30383 (endpoint 30383), the library 0xc02ab410 (default: false) requires 2 DVNs (0x589dedbd, 0x8bd47cbd) and 2 of 3 optional DVNs (0x38027580, 0x394fe818, 0xa59ba433), 5 confirmations. All five are LayerZero verifier contracts with ECDSA signers: quorum 2 at 0x589dedbd and 0x38027580, 1 at the other three; forging enough signer keys of every required DVN and of enough optional ones verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xe8dc0fab can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 12,865 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xe8dc0fab349ea169283c48ccfd09d797e6db7c94
- Sourcify/Blockscout for 0x211cc4dd073734da055fbf44a2b4667d5e5fe5d2: verified, name StakedUSDeOFTAdapter
- value at block 26,588,000: 0.00 ETH + 1 priced token = $141,360,172
- Config read for eid 30383 only; owner() is 0xe8dc0fab349ea169283c48ccfd09d797e6db7c94.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum, including 0x8bd47cbd; other pathways are outside this claim.
- 2026-12-26: all five verifiers named as ECDSA (quorums 2, 1, 2, 1, 1); a fork run with six test keys paid out the whole balance, and one verifier fewer was refused on the USDe adapter.
