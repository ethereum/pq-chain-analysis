---
id: lockreleasetokenpool-3f13de27-ccip-commit-signers
format: 2
title: CCIP ATH pool releases tokens on quantum-forgeable Ronin commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x3f13de27d0e0befa371752b9ce057eb0b35921fb"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3f13de27d0e0befa371752b9ce057eb0b35921fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf96442d928d484ee29b5374a3bf316b7ea060e21"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: bytecode
checks:
- id: release
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: TokenPool.sol
  line: 231
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: ronin
  call: '0x3f13de27d0e0befa371752b9ce057eb0b35921fb'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '6916147374840168594'
  is: true
  says: the pool accepts transfers from Ronin
  for:
  - what
  - evidence-1
- id: router
  call: '0x3f13de27d0e0befa371752b9ce057eb0b35921fb'
  fn: getRouter()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '6916147374840168594'
  - '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  is: true
  says: the router lists off-ramp 0x9a3ed700 for Ronin
  for:
  - what
  - evidence-1
- id: commit
  source: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  data: '0x06285c69'
  is: '0x000000000000000000000000e41677500b425999cb4133950ca3ab79ea7470a600000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000005ffb1764e399409200000000000000000000000002b60267bceeafdc45005e0fa0dd783efebc9f1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0xe4167750
  for:
  - what
  - evidence-1
- id: recover
  source: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x3f13de27d0e0befa371752b9ce057eb0b35921fb'
  fn: owner()(address)
  is: '0xf96442d928d484ee29b5374a3bf316b7ea060e21'
  says: the pool's owner, who can set its router, is 0xf96442d9
  for:
  - evidence-3
  - action
- id: held
  call: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  fn: balanceOf(address)(uint256)
  args: 
  - '0x3f13de27d0e0befa371752b9ce057eb0b35921fb'
  is: 35133400000000000000
  says: "the pool holds 35.13 ATH"
  for:
  - what
  - notes
- id: limit
  call: '0x3f13de27d0e0befa371752b9ce057eb0b35921fb'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000005ffb1764e3994092'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1aa46b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: "its inbound limit for that chain is off"
  for:
  - what
  - notes
- id: pays
  call: '0x3f13de27d0e0befa371752b9ce057eb0b35921fb'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000001e792e927bfb58000000000000000000000000000be0ed4138121ecfc5c0e56b40517da27e6c5226b0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000de2ecd92001c91de85be01b9a2e57a07a72f76a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  is: '0x000000000000000000000000000000000000000000000001e792e927bfb58000'
  says: "on the off-ramp's word the pool pays 35.13 ATH to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0x3f13de27d0e0befa371752b9ce057eb0b35921fb'
  fn: typeAndVersion()(string)
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for:
  - name
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000003f13de27d0e0befa371752b9ce057eb0b35921fb000000000000000000000000000000000000000000000000000000000000036300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019f70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000258300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002766000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000029e800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b570000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x72729391f4e225dc8d0eb51d810e5b610afe6517895bb948f3f0dc8ecd12974c"
  says: "this contract's code, its 8 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e48d935e6c9e735463cccf29a7f11e32bc09136e000000000000000000000000000000000000000000000000000000000000036300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019f70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000258300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002766000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000029e800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b570000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x72729391f4e225dc8d0eb51d810e5b610afe6517895bb948f3f0dc8ecd12974c"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [evidence-1, evidence-2, justification, what, whose]
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays any off-ramp the router lists (TokenPool.sol:231,605; LockReleaseTokenPool.sol:74); router lists Ronin off-ramp whose commit store uses ecrecover (OCR2Base.sol:256)"
  claims: "d5c5f23841704d6aa1722aa3f4cf3dba77b27fdcabedc095c758c83826c55dec"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lane limits match: one lane, limit off; holds 35.13 ATH; owner a plain account 0xf96442d9 (nonce 182); setRouter is owner-only (node); MEDIUM holds"
  claims: "55e0bf1f5fbcc152811883c822f2bc14f94691095c1e6113f2041dd250963c25"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "47eeb245a7f0148560d2bfd6c1f7aa04a481dfceb3d207072105d8eb12545546"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
---

## What happens

This pool holds the ATH that CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures, so a quantum attacker who derives enough signer keys invents them. One such message can take everything: its lane has no limit.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) pays only for an off-ramp the router lists, such as [Ronin's](https://etherscan.io/address/0x9a3ed7007809cfd666999e439076b4ce4120528d#code), whose [commit store](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0xf96442d928d484ee29b5374a3bf316b7ea060e21) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. The Ronin off-ramp 0x9a3ed700 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xe4167750 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- Etherscan shows source for 0x3f13de27d0e0befa371752b9ce057eb0b35921fb only as a Similar Match of 0xe48d935e6c9e735463cccf29a7f11e32bc09136e (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,600,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xf96442d928d484ee29b5374a3bf316b7ea060e21
- Sourcify/Blockscout for 0x3f13de27d0e0befa371752b9ce057eb0b35921fb: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found by listing the token admin registry's pools that support Ronin. Inbound limits by source chain (most at once, a day), read at the block on the 1 the router lists an off-ramp for: no limit. The pool holds 35.13 ATH; the release on the widest lane, 6916147374840168594, was simulated.
- Project left empty: the token team that owns the pool is not named by a check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
