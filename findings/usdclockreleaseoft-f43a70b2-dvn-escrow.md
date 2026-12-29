---
id: usdclockreleaseoft-f43a70b2-dvn-escrow
format: 2
title: 'USDC lockbox trusts forgeable DVN signatures plus an operator attestation'
status: candidate
severity: MEDIUM
justification: 'Release needs forged DVN quorums and an exposed operator key; fixing both needs operator migration and new DVNs.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26737400
contract:
  address: "0xf43a70b250a86003a952af7a7986ccc243b89d81"
  name: "USDCLockReleaseOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf43a70b250a86003a952af7a7986ccc243b89d81#code
  proxy_of: "0x63f23f4bc69b9fd246131288752411671d44cc96"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa5b55bcbd44c4e67047cd4600865fb5d4cb110be"
value:
  usd: 6511825
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Migrate the operator to post-quantum authorization and replace the ECDSA DVNs with post-quantum verification.'
evidence_level: onchain
checks:
- {id: operator-1-code, code: '0xb702529db34497ae9ece51d8d271e35f4f2316f3', is: empty, says: 'Bridge operator 1 has no account code.', for: [what, justification, action, notes]}
- {id: operator-1-nonce, nonce: '0xb702529db34497ae9ece51d8d271e35f4f2316f3', is: 35, says: 'Bridge operator 1 has sent transactions, exposing its ECDSA public key.', for: [what, justification, action, notes]}
- {id: operator-1-role, call: '0x43c42e363a5fc9ba71c5633ee455f232c718f084', fn: 'hasRole(uint64,address)(bool,uint32)', args: [2, '0xb702529db34497ae9ece51d8d271e35f4f2316f3'], is: [true, 0], says: 'Bridge operator 1 holds the operator role without delay.', for: [what, justification, action, notes]}
- {id: operator-2-code, code: '0xc7073762a5a674e0299b0cc745c96d17f1030845', is: empty, says: 'Bridge operator 2 has no account code.', for: [what, justification, action, notes]}
- {id: operator-2-nonce, nonce: '0xc7073762a5a674e0299b0cc745c96d17f1030845', is: 27, says: 'Bridge operator 2 has sent transactions, exposing its ECDSA public key.', for: [what, justification, action, notes]}
- {id: operator-2-role, call: '0x43c42e363a5fc9ba71c5633ee455f232c718f084', fn: 'hasRole(uint64,address)(bool,uint32)', args: [2, '0xc7073762a5a674e0299b0cc745c96d17f1030845'], is: [true, 0], says: 'Bridge operator 2 holds the operator role without delay.', for: [what, justification, action, notes]}
- {id: operator-3-code, code: '0xca6b1db94d4b2f38ba0c113a47fc4578aec113ef', is: empty, says: 'Bridge operator 3 has no account code.', for: [what, justification, action, notes]}
- {id: operator-3-nonce, nonce: '0xca6b1db94d4b2f38ba0c113a47fc4578aec113ef', is: 19, says: 'Bridge operator 3 has sent transactions, exposing its ECDSA public key.', for: [what, justification, action, notes]}
- {id: operator-3-role, call: '0x43c42e363a5fc9ba71c5633ee455f232c718f084', fn: 'hasRole(uint64,address)(bool,uint32)', args: [2, '0xca6b1db94d4b2f38ba0c113a47fc4578aec113ef'], is: [true, 0], says: 'Bridge operator 3 holds the operator role without delay.', for: [what, justification, action, notes]}
- {id: operator-4-code, code: '0xe225b3f7f0a2647d2fb09f2b8a5215b5275d034d', is: empty, says: 'Bridge operator 4 has no account code.', for: [what, justification, action, notes]}
- {id: operator-4-nonce, nonce: '0xe225b3f7f0a2647d2fb09f2b8a5215b5275d034d', is: 19, says: 'Bridge operator 4 has sent transactions, exposing its ECDSA public key.', for: [what, justification, action, notes]}
- {id: operator-4-role, call: '0x43c42e363a5fc9ba71c5633ee455f232c718f084', fn: 'hasRole(uint64,address)(bool,uint32)', args: [2, '0xe225b3f7f0a2647d2fb09f2b8a5215b5275d034d'], is: [true, 0], says: 'Bridge operator 4 holds the operator role without delay.', for: [what, justification, action, notes]}
- {id: operator-5-code, code: '0xf035858dca22eb0ac11bb22a67513f24afa0a83d', is: empty, says: 'Bridge operator 5 has no account code.', for: [what, justification, action, notes]}
- {id: operator-5-nonce, nonce: '0xf035858dca22eb0ac11bb22a67513f24afa0a83d', is: 27, says: 'Bridge operator 5 has sent transactions, exposing its ECDSA public key.', for: [what, justification, action, notes]}
- {id: operator-5-role, call: '0x43c42e363a5fc9ba71c5633ee455f232c718f084', fn: 'hasRole(uint64,address)(bool,uint32)', args: [2, '0xf035858dca22eb0ac11bb22a67513f24afa0a83d'], is: [true, 0], says: 'Bridge operator 5 holds the operator role without delay.', for: [what, justification, action, notes]}
- {id: old-operator-role, call: '0x43c42e363a5fc9ba71c5633ee455f232c718f084', fn: 'hasRole(uint64,address)(bool,uint32)', args: [2, '0x478df177368314357951cff35059a5c4a2d5c62c'], is: [false, 0], says: 'The operator named at the earlier block no longer holds the role.', for: [notes]}
- {id: authority, call: '0x1e926b33ac4e64ec8e91730434d04336fa32d889', fn: 'authority()(address)', is: '0x43c42e363a5fc9ba71c5633ee455f232c718f084', says: 'The interceptor checks roles at this authority.', for: [what, notes]}
- {id: operator-auth, source: '0xbe8a5c08bb80d9b9ba7ac6000441bdb8043e3f40', file: src/interceptors/OperatorReceiveProofInterceptor.sol, lines: [125, 127], has: 'IAccessManager(authority()).hasRole(BRIDGE_OPERATOR_ROLE, operator)', says: 'Attestation authorization checks the caller against the bridge operator role.', for: [what, justification, action, notes]}
- {id: interceptor-implementation, storage: '0x1e926b33ac4e64ec8e91730434d04336fa32d889', slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc', is: '0x000000000000000000000000be8a5c08bb80d9b9ba7ac6000441bdb8043e3f40', says: 'The configured interceptor uses the checked implementation.', for: [what, notes]}
- {id: unpaused, call: '0xf43a70b250a86003a952af7a7986ccc243b89d81', fn: 'paused()(bool)', is: false, says: 'The receive path is not paused.', for: [what, notes]}
- {id: inbound-capacity, call: '0xf43a70b250a86003a952af7a7986ccc243b89d81', fn: 'getInboundRateLimitBucket(uint32)((uint128,uint128,uint128,uint64,bool))', args: [30401], is: [200000000000, 27777778, 62636448759, 26737400, true], says: 'The inbound bucket holds up to 200000 USDC, has 62636 USDC left at the block and refills 27.777778 a block.', for: [what, notes]}
- {id: factory, call: '0xf43a70b250a86003a952af7a7986ccc243b89d81', fn: 'getFactory()(address)', is: '0xe5e6268977575ccfcb50055c17a4563b8b0ce24e', says: 'This factory supplies the recipient blocklist.', for: [what, notes]}
- {id: recipient-allowed, call: '0xe5e6268977575ccfcb50055c17a4563b8b0ce24e', fn: 'isBlocked(address)(bool)', args: ['0xb702529db34497ae9ece51d8d271e35f4f2316f3'], is: false, says: 'An exposed operator address is not blocked as a payout recipient.', for: [what, notes]}
- {id: fork-guard, storage: '0xf43a70b250a86003a952af7a7986ccc243b89d81', slot: '0x45095f40857bc93ae7504e66127380808f93e617e0385a33779819b353fe5400', is: '0x0000000000000000000000000000000000000000000000000000000000000001', says: 'The stored deployment chain ID matches Ethereum mainnet.', for: [what, notes]}
- id: adapter
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the adapter's token is USDC
  for:
  - what
  - evidence-1
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81']
  is: 6513512525562
  says: the adapter holds 6,513,513 USDC
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81', 30401]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30401
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000f43a70b250a86003a952af7a7986ccc243b89d8100000000000000000000000000000000000000000000000000000000000076c1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for endpoint 30401 needs 1 required DVN plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xf43a70b250a86003a952af7a7986ccc243b89d81']
  is: '0x43c42e363a5fc9ba71c5633ee455f232c718f084'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- id: interceptor
  call: '0xf43a70b250a86003a952af7a7986ccc243b89d81'
  fn: getInterceptor()(address)
  is: '0x1e926b33ac4e64ec8e91730434d04336fa32d889'
  says: a receive interceptor is configured
  for:
  - notes
- id: consume
  source: '0x63f23f4bc69b9fd246131288752411671d44cc96'
  file: src/ofts/LockReleaseOFT.sol
  line: 150
  has: '_consumeReceiveProof('
  says: lzReceive asks the interceptor before crediting the transfer
  for:
  - notes
- id: attest
  source: '0xbe8a5c08bb80d9b9ba7ac6000441bdb8043e3f40'
  file: src/interceptors/OperatorReceiveProofInterceptor.sol
  line: 48
  has: 'function attestReceiveProof(bytes32 proofId) external onlyBridgeOperator {'
  says: a bridge operator attests each message's receive proof
  for:
  - evidence-3
  - notes
- id: proof-required
  source: '0xbe8a5c08bb80d9b9ba7ac6000441bdb8043e3f40'
  file: src/interceptors/OperatorReceiveProofInterceptor.sol
  line: 63
  has: 'require(s_attestedProofs.get(uint256(proofId)), MissingReceiveProof(proofId));'
  says: a transfer without an attested proof reverts
  for:
  - notes
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0xf43a70b250a86003a952af7a7986ccc243b89d81", "fn": "peers(uint32)(bytes32)", "args": [30401], "is": "0x000000000000000000000000a6ffe66379c34b85cd2ff4b3c8a73d3de7aba043", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  claims: "715493fd3e510ce0431fb1955b651b297d65b0a3cea3bcfdf95d1a7e478c4ed7"
- who: "skylenet:T-01a25ad7-d6de-71bd-88f6-036867beba43, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks and receive-path source establish ECDSA DVN quorums plus an exposed active operator key can satisfy both release gates, within the inbound limit; no duplicate is listed."
  claims: "b2ca6f6a260900258d756953c0f23efe8c2e85f46ef944568548c8bd4948577e"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bucket capacity 400,000 USDC, refillPerBlock 55.555555 (LibRateLimiter.sol) = 400k/day; ULN needs 1 required + 1-of-2 ECDSA DVNs plus operator EOA attestation; 7.14M USDC held."
  claims: "1d6207f95973f768490b021f7bc88e3dc7c0ba17962c9a24deab7a17530272a9"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card reads the new implementation 0x63f23f4b, interceptor 0xbe8a5c08 (slot read) and five operators at role 2. DVN ECDSA quorums plus an operator attestation still gate release; MEDIUM holds."
  claims: "1e1a08bf74d309fb7e1b84626ac85c880dbf3c431a6c039aea07debdf55d0cb2"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-38027580-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This lockbox holds 6.5 million USDC and pays on a LayerZero message that an operator also attested. A quantum attacker who forges two verifiers' ECDSA signatures and one operator's key takes up to 200,000 USDC at once and about 200,000 more a day through this route, up to its rate limit.

## Evidence

- The [adapter](https://etherscan.io/address/0xf43a70b250a86003a952af7a7986ccc243b89d81#readContract) is an OFT adapter for USDC and holds 6,513,513 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 1 required DVN plus 1 of 2 optional DVNs for messages from endpoint 30401.
- The [interceptor](https://etherscan.io/address/0xbe8a5c08bb80d9b9ba7ac6000441bdb8043e3f40#code) requires an operator to attest the exact transfer before release.

## Reviewer notes

### Mechanism

For eid 30401, ReceiveUlnBase requires DVN 0x589dedbd and one of 0x38027580 or 0xa59ba433, with 20 confirmations. All three verify ECDSA quorums; quorumChangeAdmin and execute permit forged quorums to approve a packet. DVNs alone cannot release funds: LockReleaseOFT._lzReceive calls the configured interceptor before _credit. The interceptor requires an operator-attested hash binding the OFT, token, origin, nonce, guid, recipient, amount and message, then clears it.

Five operators hold role 2 at the interceptor's authority (operator-1 to operator-5), each with empty code and 19 to 35 transactions sent; the earlier operator 0x478df177 lost the role. A quantum attacker can recover one exposed key and attest the forged packet's exact context. The adapter is unpaused, its chain guard is 1, that recipient is not blocked, and its inbound bucket holds up to 200,000 USDC (62,636 left at the block) and refills 27.777778 a block, about 200,000 a day, so the whole balance takes about 33 days on this route. Both gates must be satisfied. The operators can migrate their authorization; replacing DVNs needs their operators to ship post-quantum verification. The several-party fix is MEDIUM.

### Checks

- eth_getCode at block 26,737,400: 752 bytes
- EIP-1967 implementation slot at block 26,737,400: 0x63f23f4bc69b9fd246131288752411671d44cc96
- EIP-1967 admin slot at block 26,737,400: 0xa5b55bcbd44c4e67047cd4600865fb5d4cb110be
- Sourcify for 0xf43a70b250a86003a952af7a7986ccc243b89d81: verified, name TransparentUpgradeableProxy
- Sourcify for 0x63f23f4bc69b9fd246131288752411671d44cc96: verified, name USDCLockReleaseOFT
- value at block 26,737,400: 0.00 ETH + 1 priced token = $6,511,825
- Config read for eid 30401 only; owner() is 0x43c42e363a5fc9ba71c5633ee455f232c718f084.
- Interceptor: getInterceptor() is 0x1e926b33, whose implementation slot holds 0xbe8a5c08 (OperatorReceiveProofInterceptor). The new code adds an owner-proposed Circle migration that burns the locked USDC, paying no one.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: rating withdrawn pending the operator gate, after a second reading on #401.
- 2026-12-09: resolved the operator gate from its role, account code and transaction count; MEDIUM under the several-party fix rule. The claim covers eid 30401 only.
- 2026-12-26: the amount the route pays at once and per day stated; a fork run with four test signer keys and the operator paid 400,000 USDC, 400,001 were refused, and so was the message without the operator.
- 2026-12-29: #6492: the adapter was upgraded at block 26,628,231 to 0x63f23f4b and the interceptor to 0xbe8a5c08; the operator set was replaced at blocks 26,717,850 and 26,720,822. Re-read at block 26,737,400: five operator keys, a 200,000 USDC bucket; rating MEDIUM kept; the claims changed, so it needs a new check.
