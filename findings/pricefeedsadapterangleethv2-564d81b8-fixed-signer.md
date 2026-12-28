---
id: pricefeedsadapterangleethv2-564d81b8-fixed-signer
format: 2
title: Dormant RedStone C3M adapter stops once three signer keys take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  name: PriceFeedsAdapterAngleEthV2
  project: redstone
  code: verified
  code_url: https://etherscan.io/address/0x564d81b839573761b38ceeb4c0142d1222c588b5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before a third signer account moves to real code, move any protocol still reading this adapter to one that
  accepts the signers' new keys.
evidence_level: source
checks:
- id: ecdsa
  source: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: each data package's signer comes from ecrecover
  for:
  - evidence-1
  - what
- id: index
  source: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  line: 212
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered signer must be an authorised node
  for:
  - evidence-1
  - what
- id: nodes
  source: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  file: contracts/angleEth/PriceFeedsAdapterAngleEth.sol
  lines:
  - 37
  - 43
  has: revert SignerNotAuthorised(signerAddress);
  says: the five signer addresses are constants in the code; any other signer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrsrc
  source: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  file: contracts/angleEth/PriceFeedsAdapterAngleEth.sol
  lines:
  - 18
  - 20
  has: return 3;
  says: three distinct signers are needed
  for:
  - justification
  - what
- id: thr
  call: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  fn: getUniqueSignersThreshold()(uint8)
  is: 3
  says: the threshold at the block is 3
  for:
  - what
- id: bytes
  bytecode: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  has: 8bb8f32df04c8b654987daaed53d6b6091e3b774
  says: signer 0's address is compiled into the runtime code
  for:
  - what
- id: impl
  storage: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no EIP-1967 implementation: the address runs its own code'
  for:
  - action
  - justification
- id: noup1
  selector: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - action
  - justification
- id: noup2
  selector: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgrade-and-call function
  for:
  - action
  - justification
- id: open
  source: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  file: contracts/__C0/redstone-oracles-monorepo/packages/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol
  line: 66
  has: function updateDataFeedsValues(uint256 dataPackagesTimestamp) public {
  says: the update function is public and takes signed packages from calldata
  for:
  - what
- id: wait
  source: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  file: contracts/angleEth/PriceFeedsAdapterAngleEthV2.sol
  lines:
  - 20
  - 24
  has: if (getBlockTimestamp() - lastUpdateBlockTimestamp < 40 seconds) {
  says: a caller outside the updater list only waits 40 seconds after the last update
  for:
  - what
- id: last
  storage: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  slot: '0x3d01e4d77237ea0f771f1786da4d4ff757fcba6a92933aa53b1dcef2d6bd6fe2'
  is: '0x00000000000000000000018e383a521000000000000000000000000065f1b903'
  says: the last update was at block timestamp 0x65f1b903 = 1710340355 (2024-03-13), in this address's own storage
  for:
  - what
- id: c3m
  call: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  fn: getValueForDataFeedUnsafe(bytes32)(uint256)
  args:
  - '0x43334d0000000000000000000000000000000000000000000000000000000000'
  is: '11949000000'
  says: the adapter holds a C3M value written by a direct update
  for:
  - what
- id: n0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code
  for:
  - what
- id: n1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: n2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: n3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: n4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code
  for:
  - what
- id: team
  source: '0x564d81b839573761b38ceeb4c0142d1222c588b5'
  file: contracts/angleEth/PriceFeedsAdapterAngleEth.sol
  line: 37
  has: '0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774'
  says: the first fixed signer is RedStone's first production signer
  for:
  - notes
- id: team-line
  source: "0x564d81b839573761b38ceeb4c0142d1222c588b5"
  file: contracts/core/RedstoneConstants.sol
  line: 7
  has: "* @author The Redstone Oracles team"
  says: the verified source carries the Redstone Oracles team as its author
  for: [project]
- id: "who-sends"
  source: "0x564d81b839573761b38ceeb4c0142d1222c588b5"
  file: "contracts/__C0/redstone-oracles-monorepo/packages/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol"
  line: 66
  has: "function updateDataFeedsValues(uint256 dataPackagesTimestamp) public {"
  says: "updateDataFeedsValues takes any sender once 40 seconds have passed since the last update"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-564d81b8, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RedStone price adapter for Angle''s ETH feed (PriceFeedsAdapterAngleEthV2), running its own code:
    it stores a price only when 3 of 5 signer keys fixed in its code sign it; no proxy slot, no upgrade function,
    no owner. Moved from signer-upgrade-only to fixed-signer, INFORMATIONAL, PQ-17: no upgrade can replace the signers,
    and it breaks only if they move their accounts to real code (a migration notice). Dormant: last updated on 2024-03-13,
    but anyone can post a new signed price after 40 seconds and the five signers have no code, so it can restart.
    whose left empty (its readers need its callers). The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks in brief.md read ok at block 26438999 (threshold 3, five signer constants no-code, no proxy/upgrade); PQ-17/migration-notice fits the constant-signer path"
  claims: "e9a1ebec59fcd087cfcd711892f3cbec18c7f1d29e617517825fa34387718108"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: the five signers fixed in PriceFeedsAdapterAngleEth.sol (lines 37-41) are the production signers in RedStone's"
  claims: "286698e25421a3311ebc0bb2fd08decb17613130db1efdeed5c93451fe7c9100"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a price needs three of five constant signers and SignatureLib recovers with all gas; the verified source names the Redstone Oracles team, which now backs the project"
  claims: "c1756aeb43507f9aff50b76ab1a039fc8109c7ceb34172fc6c10b046abb46f41"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "34fdc7e02f650f401b1be6c641e6d5095f16b4dd46d78e0ef47d90bcfa28a979"
related: []
---

## What happens

Stores the C3M price only from packages that three of five signer keys, fixed in its code, sign with ECDSA. A signer with real code stops counting (an EIP-7702 delegation still does); at three, the price stops updating. Readers of the feed cannot make it vouch; a 7702 delegation still works.

## Evidence

- [The adapter's code](https://etherscan.io/address/0x564d81b839573761b38ceeb4c0142d1222c588b5#code) recovers each package signer with ecrecover and accepts only five constant addresses.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase.sol line 66) is public and reads RedStone data packages from calldata. SignatureLib.recoverSignerAddress (line 25) recovers each package signer with ecrecover, forwarding all gas, and RedstoneConsumerBase (line 212) maps it through getAuthorisedSignerIndex (PriceFeedsAdapterAngleEth.sol lines 34-45) to one of five constant addresses, reverting otherwise. The C3M value needs three distinct signers (getUniqueSignersThreshold returns 3, lines 18-20). The address is not a proxy (EIP-1967 slot empty, no upgradeTo selectors), so the signer list cannot change here; only a new deployment can accept other keys. Its own storage holds the last update (block timestamp 1710340355, 2024-03-13) and a C3M value, so it was used directly, not only as an implementation behind a proxy. A caller outside the updater list waits only 40 seconds after the last update (PriceFeedsAdapterAngleEthV2.sol lines 20-24), and the five signers have no code at the block, so the path can reopen. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself (gas): ecrecover is the Solidity builtin, which forwards all gas (SignatureLib line 25).
- Ruled out: an ERC-1271 or second path for signers with code: getAuthorisedSignerIndex reverts for any address but the five constants (lines 37-43), and no other function writes prices.
- Ruled out: an implementation never used alone: its own storage holds an update timestamp and a C3M value, which a delegate-call from a proxy would not write here.
- Ruled out: the updater list: it compares msg.sender for timing only, so an updater with real code still sends.
- Ruled out: closed for good: the five signer accounts have no code and the update function is public, so the path can reopen.
- Team: the five signers fixed in PriceFeedsAdapterAngleEth.sol (lines 37-41) are the production signers in RedStone's own repository (redstone-finance/redstone-oracles-monorepo, packages/stellar-connector/stellar/contracts/redstone-adapter/src/config/config_prod.rs lines 12-16 at 6109c58b).
- Readers: searched, none found. The only internal callers since block 19,400,000 are the relayer 0x5bee…88f1, which posts prices and last called at block 21,443,598, and one deployment call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
