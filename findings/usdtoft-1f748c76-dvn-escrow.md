---
id: usdtoft-1f748c76-dvn-escrow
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
  address: "0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0"
  name: "UsdtOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18"
value:
  usd: 25740634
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
  call: '0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the adapter's token is USDT
  for:
  - what
  - evidence-1
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0']
  is: 25756241190279
  says: the adapter holds 25,756,241 USDT
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0', 30420]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from endpoint 30420
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa90000000000000000000000001f748c76de468e9d11bd340fa9d5cbadf315dfb000000000000000000000000000000000000000000000000000000000000076d4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000020000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: the ULN config for endpoint 30420 requires 2 DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0']
  is: '0xc8cb2dfb4e970e66cc1566703cdcd25a3e7cb9c0'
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
- {"id": "peer", "call": "0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0", "fn": "peers(uint32)(bytes32)", "args": [30420], "is": "0x0000000000000000000000003a08f76772e200653bb55c2a92998daca62e0e97", "says": "The sampled inbound pathway has a configured peer.", "for": ["what", "notes"]}
- {"id": "receive-source", "source": "0xc02ab410f0734efa3f14628780e6e695156024c2", "file": "contracts/uln/ReceiveUlnBase.sol", "line": 110, "has": "uint8 threshold = _config.optionalDVNThreshold;", "says": "Verification requires every required DVN and the configured optional threshold.", "for": ["what", "evidence-2", "notes"]}
- {"id": "delegate-source", "source": "0x1a44076050125825900e736c501f859c50fe728c", "file": "contracts/EndpointV2.sol", "line": 356, "has": "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();", "says": "The OApp or its delegate can authorize configuration changes.", "for": ["action", "justification", "notes"]}
- id: second-need
  call: "0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe behind the second route needs 3 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0"
  fn: "owner()(address)"
  is: "0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18"
  says: "the bridge obeys the Safe"
  for: [evidence-3, notes]
- id: second-power
  call: "0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0"
  from: "0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000a77ac"
  is: "0x"
  says: "the Safe can name another trusted sender at once"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/043d24eaa42e7413c58315dffa305cbf90235254/multisig-power/fork/no-wait.txt"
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
  note: "tools/verify_card.py, another model, from --prepare: Pinned reads identify both required ECDSA DVNs; quorumChangeAdmin and execute can authenticate forged packets that UsdtOFT._receiveOFT pays, and the delegate can replace the DVNs."
  claims: "6c6076b1b7e061f1378035546c62cbcf6f042b80b32055dc0844bac5b55e25d9"
- who: "skylenet:T-01a2c9ed-fa75-704e-8596-e21d083c76b3, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the USDT escrow, the two ECDSA DVNs for endpoint 30420, and the 3-of-5 owner Safe whose keys can set a peer and empty the adapter in the fork run."
  claims: "f8d7e48f34deb98661c602d17544ad64f519de3254c29b1b06e0caceb0465c2c"
related:
- safel2-a4e99d8d-admin-owner-keys
- dvn-3b0531eb-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero adapter holds 25,756,241 USDT on Ethereum and releases them when a transfer from another chain is verified. Its endpoint 30420 pathway requires 2 DVNs; 2 of them check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0#readContract) is an OFT adapter for USDT and holds 25,756,241 of it.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires 2 DVNs for messages from endpoint 30420.
- A second route: three forged owner keys of [the Safe](https://etherscan.io/address/0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18) that owns the bridge name a false sender, at once.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet. ReceiveUln302 commits a packet only when every required DVN has verified it (ReceiveUlnBase). For eid 30420 (endpoint 30420), the library 0xc02ab410 (default: false) requires 2 DVNs (0x3b0531eb, 0x589dedbd), 0 optional, 5 confirmations. 2 of them have cards showing ECDSA signer quorums; forging enough of each one's signer keys verifies a packet that transfers the escrow to the attacker. The endpoint delegate 0xc8cb2dfb can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 16,575 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18
- Sourcify/Blockscout for 0x1f748c76de468e9d11bd340fa9d5cbadf315dfb0: verified, name UsdtOFT
- value at block 26,588,000: 0.00 ETH + 3 priced tokens = $25,740,634
- Config read for eid 30420 only; owner() is 0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM.
- 2026-12-09: checked the named inbound pathway, its peer and every configured DVN's source and quorum; other pathways are outside this claim.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0xa4e99d8d reach the same money. Rating unchanged: the owners can swap their keys.
