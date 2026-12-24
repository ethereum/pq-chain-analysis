---
id: polygondatacommittee-755e9a5b-signer-quorum
format: 2
title: "Pay-chain data committee accepts one of two members' ECDSA keys"
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
