---
id: gensyntokenoftadapter-9aa9aa05-dvn-escrow
format: 2
title: 'thUSD lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9aa9aa0530a6af70ee7bc47cf1240100f514b065"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9aa9aa0530a6af70ee7bc47cf1240100f514b065#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2bb4b7e6e83fa6b77d0143dad631843cb73dca02"
value:
  usd: 0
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
  call: '0x9aa9aa0530a6af70ee7bc47cf1240100f514b065'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x9aa9aa0530a6af70ee7bc47cf1240100f514b065'
  fn: token()(address)
  is: '0xa3fe5c7596024e6811e14f029937d5bd8ae485b3'
  says: the adapter's token is thUSD
  for:
  - what
  - evidence-1
- id: held
  call: '0xa3fe5c7596024e6811e14f029937d5bd8ae485b3'
  fn: balanceOf(address)(uint256)
  args: ['0x9aa9aa0530a6af70ee7bc47cf1240100f514b065']
  is: 50044513771604
  says: the adapter holds 50,044,514 thUSD
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x9aa9aa0530a6af70ee7bc47cf1240100f514b065', 30110]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Arbitrum
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000009aa9aa0530a6af70ee7bc47cf1240100f514b065000000000000000000000000000000000000000000000000000000000000759e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for Arbitrum needs 3 required DVNs plus 1 of 2 optional DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x9aa9aa0530a6af70ee7bc47cf1240100f514b065']
  is: '0x94877640dd9e6f1e3cb56bf7b5665b7152601295'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-373a6e5c", "source": "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-373a6e5c", "source": "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-373a6e5c", "call": "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-38027580", "source": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-38027580", "call": "0x380275805876ff19055ea900cdb2b46a94ecf20d", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a4fe5a5b", "source": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a4fe5a5b", "call": "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-06559ee3", "source": "0x06559ee34d85a88317bf0bfe307444116c631b67", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-06559ee3", "call": "0x06559ee34d85a88317bf0bfe307444116c631b67", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-a59ba433", "source": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-a59ba433", "call": "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x9aa9aa0530a6af70ee7bc47cf1240100f514b065", "fn": "peers(uint32)(bytes32)", "args": [30110], "is": "0x0000000000000000000000009aa9aa0530a6af70ee7bc47cf1240100f514b065", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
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
  claims: "0ceda3b895aa5bfb4d54aa281076217e43db6b85e0da7a5d225ecb6b70fb5542"
- who: "skylenet:T-01a25ad7-d6de-71bd-88f6-036867beba43, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned reads and verified source establish ECDSA DVN quorums, the 3-required-plus-1-optional receive gate, escrow transfers, and delegate-controlled configuration."
  claims: "5ac09c054e50f256a0aad52167aa6b4948b56aa3965b1f7494d5ff0e13d2dbb5"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds, the name and code facts included: the code is a Similar Match on Etherscan, so code: bytecode is right."
  claims: "e885d2a9cebcf4c94f4951d53ab7d15c69e0f0d482e288886e21f1864a6d5a20"
related:
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 50,044,514 thUSD and releases them on a verified cross-chain transfer. Its Arbitrum pathway needs 3 required DVNs plus 1 of 2 optional DVNs; 3 of the required ones check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x9aa9aa0530a6af70ee7bc47cf1240100f514b065#readContract) is an OFT adapter for thUSD and holds 50,044,514 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 3 required DVNs plus 1 of 2 optional DVNs for messages from Arbitrum.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN and the optional threshold have verified it (ReceiveUlnBase, lines 90-123). For eid 30110 (Arbitrum), the library 0xc02ab410 (default: false) requires 3 DVNs (0x373a6e5c, 0x38027580, 0xa4fe5a5b) and 1 of 2 optional DVNs (0x06559ee3, 0xa59ba433), 20 confirmations. 3 of them have cards showing ECDSA signer quorums; forging enough signer keys of every required DVN and of enough optional ones verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0x94877640 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 11,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x2bb4b7e6e83fa6b77d0143dad631843cb73dca02
- Etherscan shows source for 0x9aa9aa0530a6af70ee7bc47cf1240100f514b065 only as a Similar Match of 0xe7b74ff92b650f383a7d2ce1e22db110efe1e50f (GensynTokenOFTAdapter), so this address has no verified source of its own.
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Config read for eid 30110 only; owner() is 0x2bb4b7e6e83fa6b77d0143dad631843cb73dca02.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum; other pathways are outside this claim.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
