---
id: polygondatacommittee-755e9a5b-signer-quorum
format: 2
title: "Pay-chain data committee accepts one of two members' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "A forged attestation plus the sequencer's key could hide state data; the owner can upgrade the committee."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5"
  name: "PolygonDataCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5#code
  proxy_of: "0xace9269eac3419937093154dea0ad44c36df6963"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2b966b9824c11f274aa39f2f72cf25c4b47c3a78"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Upgrade the committee so that it checks post-quantum member signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xace9269eac3419937093154dea0ad44c36df6963"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  line: 153
  has: "address currentSigner = ECDSA.recover("
  says: "each signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "member"
  source: "0xace9269eac3419937093154dea0ad44c36df6963"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  lines: [169, 179]
  has: "revert CommitteeAddressDoesNotExist();"
  says: "a recovered address not on the committee list reverts"
  for:
  - evidence-1
- id: "setup"
  source: "0xace9269eac3419937093154dea0ad44c36df6963"
  file: "contracts/v2/consensus/validium/PolygonDataCommittee.sol"
  lines: [73, 77]
  has: ") external onlyOwner {"
  says: "setupCommittee, owner only, installs a new member list"
  for:
  - evidence-2
- id: "owner"
  call: "0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5"
  fn: "owner()(address)"
  is: "0xe218f50aa347687e449b8fccac81b6fbe27c7add"
  says: "the owner that can call setupCommittee"
  for:
  - evidence-2
  - justification
  - action
- id: "req"
  call: "0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5"
  fn: "requiredAmountOfSignatures()(uint256)"
  is: 1
  says: "one signature is required"
  for:
  - what
  - justification
  - action
- id: "amt"
  call: "0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5"
  fn: "getAmountOfMembers()(uint256)"
  is: 2
  says: "the committee has two members"
  for:
  - what
- id: "dap"
  call: "0x78253e2e6120164bd826668a4c96db20f78a94c9"
  fn: "dataAvailabilityProtocol()(address)"
  is: "0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5"
  says: "the validium uses this committee as its data availability protocol"
  for:
  - what
- id: "net"
  call: "0x78253e2e6120164bd826668a4c96db20f78a94c9"
  fn: "networkName()(string)"
  is: "pay-chain"
  says: "the validium's network name"
  for:
  - what
- id: "member-1"
  nonce: "0x57d836bd4834bc2db8c3f9eb769cebc0d93e6986"
  is: 0
  says: "the first committee member is an account that has sent no transaction"
  for:
  - notes
- id: "member-2"
  nonce: "0xee754f8da8e2d8f0f97f6ebe1554390c0266d4d0"
  is: 0
  says: "the second committee member is an account that has sent no transaction"
  for:
  - notes
- id: "owner-nonce"
  nonce: "0xe218f50aa347687e449b8fccac81b6fbe27c7add"
  is: 9
  says: "the committee owner has sent 9 transactions"
  for:
  - notes
  - justification
- id: "proxy-admin-owner"
  call: "0x2b966b9824c11f274aa39f2f72cf25c4b47c3a78"
  fn: "owner()(address)"
  is: "0xb8605297399baeb6628c9e8f5d3e52a056492cfe"
  says: "the proxy admin that can upgrade the committee is owned by this account"
  for:
  - justification
  - action
  - upgradeable
- id: "proxy-admin-owner-live"
  nonce: "0xb8605297399baeb6628c9e8f5d3e52a056492cfe"
  min: 165
  says: "the proxy admin's owner is a key with 165 transactions, so the upgrade path is live"
  for:
  - justification
  - action
- id: "da-required"
  call: "0x78253e2e6120164bd826668a4c96db20f78a94c9"
  fn: "isSequenceWithDataAvailabilityAllowed()(bool)"
  is: false
  says: "the validium does not let the sequencer skip the committee"
  for:
  - what
- id: "batches"
  logs: "0x78253e2e6120164bd826668a4c96db20f78a94c9"
  topic: "0x3e54d0825ed78523037d00a81759237eb436ce774bd546993ee67a1b67b6e766"
  from: 26000000
  to: 26700000
  count: 8
  says: "the validium sequenced batches 8 times in the 700,000 blocks to the block, so the committee is in use"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMessage recovers 1 of 2 member keys with ECDSA; the validium requires the committee and is in use; the proxy admin's owner is live, so MEDIUM (a contract upgrade) fits."
  claims: "8776427de024b0caa86e9c3c8454f526b55635cfeebbc325865a82908fdaaecb"
related:
- polygondatacommittee-755e9a5b-rotate-signer-before-migrating
---

## What happens

The pay-chain network keeps its transaction data off Ethereum. This committee confirms that the data is available when one of its two members signs with ECDSA. A quantum attacker with that key and the sequencer's could publish a state whose data nobody has.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xace9269eac3419937093154dea0ad44c36df6963#code) recovers each signer with ECDSA.recover and checks it against the committee list.
- [setupCommittee](https://etherscan.io/address/0xace9269eac3419937093154dea0ad44c36df6963#code), owner only, installs a new member list and hash.

## Reviewer notes

### Mechanism

verifyMessage (committee lines 125-182) checks that the address list matches committeeHash, recovers requiredAmountOfSignatures signatures with ECDSA.recover (line 153) and reverts when a recovered address is not in the list (lines 169-179). At the block 1 of 2 members must sign; both members are accounts without code that have sent no transaction. setupCommittee (lines 73-116, onlyOwner) replaces the whole list. The owner is an account without code that has sent 9 transactions; it is also the validium's admin. The path is live. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xace9269eac3419937093154dea0ad44c36df6963
- EIP-1967 admin slot at block 26,700,000: 0x2b966b9824c11f274aa39f2f72cf25c4b47c3a78
- Sourcify for 0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5: verified, name TransparentUpgradeableProxy
- Sourcify for 0xace9269eac3419937093154dea0ad44c36df6963: verified, name PolygonDataCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: members(0) and members(1) are the two zero-nonce keys; the committee proxy's admin is owned by a live key; the validium requires the committee (isSequenceWithDataAvailabilityAllowed false) and sequenced batches 8 times from block 26,000,000, the last at 26,204,011.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the member, owner, upgrade and use checks.
