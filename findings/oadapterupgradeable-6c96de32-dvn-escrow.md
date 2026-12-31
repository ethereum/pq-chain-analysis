---
id: oadapterupgradeable-6c96de32-dvn-escrow
format: 2
title: 'USDT lockbox adapter releases its escrow on forgeable DVN signatures'
status: confirmed
severity: MEDIUM
justification: 'Forged DVN signatures release the escrowed tokens; the delegate can switch DVNs once post-quantum ones exist.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x6c96de32cea08842dcc4058c14d3aaad7fa41dee"
  name: "OAdapterUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6c96de32cea08842dcc4058c14d3aaad7fa41dee#code
  proxy_of: "0xcd979b10a55fcdac23ec785ce3066c6ef8a479a4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc"
value:
  usd: 3384292501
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
  call: '0x6c96de32cea08842dcc4058c14d3aaad7fa41dee'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x6c96de32cea08842dcc4058c14d3aaad7fa41dee'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the adapter's token is USDT
  for:
  - what
  - evidence-1
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x6c96de32cea08842dcc4058c14d3aaad7fa41dee']
  is: 3386344524612915
  says: the adapter holds 3,386,344,525 USDT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x6c96de32cea08842dcc4058c14d3aaad7fa41dee', 30110]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Arbitrum
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000006c96de32cea08842dcc4058c14d3aaad7fa41dee000000000000000000000000000000000000000000000000000000000000759e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000030000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for Arbitrum requires 3 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x6c96de32cea08842dcc4058c14d3aaad7fa41dee']
  is: '0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- {"id": "ecdsa-3b0531eb", "source": "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-3b0531eb", "source": "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-3b0531eb", "call": "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/MultiSig.sol", "line": 91, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-589dedbd", "source": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "file": "contracts/uln/dvn/DVN.sol", "line": 132, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-589dedbd", "call": "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "fn": "quorum()(uint64)", "is": 2, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "ecdsa-f9d2c091", "source": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "file": "contracts/uln/dvn/MultiSig.sol", "line": 104, "has": "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);", "says": "The configured DVN recovers its signer quorum with ECDSA.", "for": ["what", "justification", "notes"]}
- {"id": "admin-f9d2c091", "source": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "file": "contracts/uln/dvn/DVN.sol", "line": 137, "has": "function quorumChangeAdmin(ExecuteParam calldata _param) external {", "says": "The quorum can authorize an admin change without an existing admin caller.", "for": ["what", "notes"]}
- {"id": "quorum-f9d2c091", "call": "0xf9d2c0915cac4c75b7ae359089333c8ac258e12c", "fn": "quorum()(uint64)", "is": 1, "says": "The configured DVN has a positive signer quorum.", "for": ["what", "notes"]}
- {"id": "peer", "call": "0x6c96de32cea08842dcc4058c14d3aaad7fa41dee", "fn": "peers(uint32)(bytes32)", "args": [30110], "is": "0x00000000000000000000000014e4a1b13bf7f943c8ff7c51fb60fa964a298d92", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "Verification requires every required DVN and the configured optional threshold.", "for": ["what", "evidence-2", "notes"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "The OApp or its delegate can authorize configuration changes.", "for": ["action", "justification", "notes"]}
- id: second-need
  call: "0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe behind the second route needs 3 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc"
  fn: "owner()(address)"
  is: "0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8"
  says: "the adapter's proxy admin obeys the Safe"
  for: [evidence-3, notes]
- id: second-power
  call: "0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc"
  from: "0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8"
  data: "0x99a88ec40000000000000000000000006c96de32cea08842dcc4058c14d3aaad7fa41dee000000000000000000000000cd979b10a55fcdac23ec785ce3066c6ef8a479a4"
  is: "0x"
  says: "the Safe can replace the adapter's code at once"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x99a88ec40000000000000000000000006c96de32cea08842dcc4058c14d3aaad7fa41dee000000000000000000000000cd979b10a55fcdac23ec785ce3066c6ef8a479a4"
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
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #401 second-reading follow-ups (lockbox-token value, optional-DVN threshold, operator gate): every check re-read passes and each changed claim is backed."
  claims: "5a8f8d1d43a71cbbf3da3666ebe5ddceba57b5e342e62c910c9ed470f12b0cf4"
- who: "skylenet:T-01a25ad7-d6de-71bd-88f6-036867beba43, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks establish three required ECDSA DVNs; quorumChangeAdmin and execute permit forged approvals, and OFTAdapterUpgradeable._credit releases USDT to the packet recipient."
  claims: "5044d03e7b99153e99cb6d956d2785698687b3d08a3c10baa080fee4378067bd"
- who: "skylenet:T-01a2c9ed-fa75-704e-8596-e21d083c76b3, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the USDT escrow and ECDSA DVNs, and the 3-of-5 Safe owning the proxy admin that can replace the adapter's code and empty it in the fork run."
  claims: "b10a73c6632d1015c3aed495ff9c3d4ab17417bbf3b83ebe6490cd2f4ee4648b"
related:
- safe-4dff9b5b-admin-owner-keys
- dvn-3b0531eb-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-f9d2c091-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 3,386,344,525 USDT on Ethereum. Its Arbitrum pathway requires three ECDSA-based DVNs. A quantum attacker could forge the signer quorum of each required DVN to approve a packet releasing escrow to an attacker-chosen recipient.

## Evidence

- The [adapter](https://etherscan.io/address/0x6c96de32cea08842dcc4058c14d3aaad7fa41dee#readContract) is an OFT adapter for USDT and holds 3,386,344,525 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 3 DVNs for messages from Arbitrum.
- A second route: three forged owner keys of [the Safe](https://etherscan.io/address/0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8) that can replace the adapter's code take the USDT at once.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30110 (Arbitrum), the library 0xc02ab410 (default: false) requires 3 DVNs (0x3b0531eb, 0x589dedbd, 0xf9d2c091), 0 optional, 60 confirmations. All three verify ECDSA signer quorums; forging each required quorum permits quorumChangeAdmin and signed execution to verify an attacker-chosen packet. The endpoint delegate 0x4dff9b5b can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xcd979b10a55fcdac23ec785ce3066c6ef8a479a4
- EIP-1967 admin slot at block 26,588,000: 0x4de7096b2131e84fd6b2042ad8cd9b4e43f728fc
- Sourcify/Blockscout for 0x6c96de32cea08842dcc4058c14d3aaad7fa41dee: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xcd979b10a55fcdac23ec785ce3066c6ef8a479a4: verified, name OAdapterUpgradeable
- value at block 26,588,000: 0.00 ETH + 3 priced tokens = $3,384,292,502
- Config read for eid 30110 only; owner() is 0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8.
- value.usd counts only the lockbox token, USDT; the small SHIB and TUSD balances at the address are left out.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum, including 0xf9d2c091; other pathways are outside this claim.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x4dff9b5b reach the same money. Rating unchanged: the owners can swap their keys.
