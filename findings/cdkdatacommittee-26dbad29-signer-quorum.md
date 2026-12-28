---
id: cdkdatacommittee-26dbad29-signer-quorum
format: 2
title: "Data committee contract with no members set yet"
status: confirmed
severity: LOW
justification: "No member is set and no signature is needed; only the owner can set members. No user waits on a signature here."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  name: "CDKDataCommittee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26dbad29188d5127f31f5a313b00f8faec1dcc30#code
  proxy_of: "0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2101245fde1760ebaaa27d2b4e918fc081bc1b01"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move both ownerships of the key 0x9fe54e0b, committee and proxy admin, to a post-quantum account; set no members before an upgrade."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d"
  file: "CDKDataCommittee.sol"
  line: 1333
  has: "address currentSigner = ECDSA.recover("
  says: "each committee signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d"
  file: "CDKDataCommittee.sol"
  lines: [1344, 1351]
  has: "if (committeeAddr == currentSigner) {"
  says: "the recovered address must be one of the committee addresses, else it reverts"
  for:
  - evidence-1
  - what
- id: "setup"
  source: "0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d"
  file: "CDKDataCommittee.sol"
  lines: [1259, 1263]
  has: ") external onlyOwner {"
  says: "setupCommittee, callable by the owner, replaces the committee"
  for:
  - evidence-2
- id: "owner"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  fn: "owner()(address)"
  is: "0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700"
  says: "the owner that can set the committee"
  for:
  - evidence-2
  - justification
  - action
- id: "required"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  fn: "requiredAmountOfSignatures()(uint256)"
  is: "0"
  says: "no signatures are required at the block"
  for:
  - what
  - justification
  - action
- id: "ownerlive"
  nonce: "0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700"
  is: "40"
  says: "the owner has sent 40 transactions"
  for:
  - notes
  - justification
- id: "members"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  fn: "getAmountOfMembers()(uint256)"
  is: "0"
  says: "the committee has no members at the block"
  for:
  - notes
  - justification
- id: "hash"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  fn: "committeeHash()(bytes32)"
  is: "0xc5d2460186f7233c927e7db2dcc703c0e500b653ca82273b7bfad8045d85a470"
  says: "the committee hash is the hash of an empty address list"
  for:
  - notes
  - justification
- id: "setup-owner"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  data: "0x078fba2a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014cccccccccccccccccccccccccccccccccccccccc000000000000000000000000"
  from: "0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700"
  is: "0x"
  says: "the owner can install a committee"
  for: [justification, action]
- id: "setup-other"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  data: "0x078fba2a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014cccccccccccccccccccccccccccccccccccccccc000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "verify-empty"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  data: "0xc7a823e0121212121212121212121212121212121212121212121212121212121212121200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x"
  says: "a hash with no signature passes, so nobody waits for one"
  for: [what, justification, notes]
- id: "owner-plain"
  code: "0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700"
  is: empty
  says: "the owner is an account with no code, one ECDSA key"
  for: [action, notes]
- id: "owner-hand"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700"
  is: "0x"
  says: "the owner can hand its role to another account"
  for: [action, notes]
- id: "owner-hand-other"
  call: "0x26dbad29188d5127f31f5a313b00f8faec1dcc30"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "caller is not the owner"
  says: "another account cannot"
  for: [notes]
- id: "proxy-owner"
  call: "0x2101245fde1760ebaaa27d2b4e918fc081bc1b01"
  fn: "owner()(address)"
  is: "0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700"
  says: "who owns the proxy admin, which can upgrade the committee"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures needs committee members; none is set, none required and the hash is of an empty list: dormant until the live owner sets one"
  claims: "4989acc4ae0035c6e6637b8caf69d2ae25894ffd8d47d3d12e17e0186d0f99ce"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds under the three conditions: no member and 0 required (members, required), only the owner can set one (setup-owner, setup-other), and verify-empty shows nobody waits."
  claims: "e83d6bbc5cd6d312ae82ed06ff7024e697f96bda973a70d14e8ceb34e59e498f"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW follows: the committee has 0 members and needs 0 signatures, so a forged owner key gains nothing a stranger lacks. The plain-key owner is in the action, and owns the proxy admin too."
  claims: "c8332cbf483dfaf36c2e1d4deb53c827e237f2d9f38678566ea6c0c934bfbd03"
related:
- cdkdatacommittee-26dbad29-rotate-signer-before-migrating
---

## What happens

This committee contract confirms that a network's data is available when enough members have signed with ECDSA. It has no member at the block. Once the owner sets some, a quantum attacker who derives their keys could attest data nobody has.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d#code) recovers each signature with ECDSA and requires it to be a committee member.
- [setupCommittee](https://etherscan.io/address/0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d#code) lets the owner replace the whole committee; the owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

The address is a transparent proxy for CDKDataCommittee. verifySignatures (lines 1308-1354) checks that the trailing address list hashes to the stored committeeHash, then recovers each of requiredAmountOfSignatures signatures with OpenZeppelin ECDSA.recover (ecrecover, line 574) and requires each recovered address to appear, in order, in that list. setupCommittee (lines 1259-1295, onlyOwner) replaces the members, the hash and the required count. At the block the owner is 0x9fe54e0b8e7b15f0e098f30e65e9b37f1eb36700, an account without code and with nonce 40; the committee has 0 members, requires 0 signatures, and committeeHash is the hash of empty bytes, so no member key is in use today. The owner can install a committee at any time. Rated LOW (exposure rubric; the three conditions for a closed path, the census on #5908): no member is set, only the owner can set one, and nobody is locked out, since a call with no signature passes. The path is dormant at the block: with no member and no signature required there is no key to forge, until the owner, a live key account, installs a committee.

Who can reopen it: the owner 0x9fe54e0b, a plain account. Whoever derives its key can set members of their own, so the action moves the ownership (owner-hand). The same key owns the proxy admin, which can upgrade the committee (proxy-owner), so that ownership moves too.

### Checks

- eth_getCode at block 26,700,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d
- EIP-1967 admin slot at block 26,700,000: 0x2101245fde1760ebaaa27d2b4e918fc081bc1b01
- Sourcify for 0x26dbad29188d5127f31f5a313b00f8faec1dcc30: verified, name TransparentUpgradeableProxy
- Sourcify for 0xbf92fa7235b367aa12a2a3fc03a88a6f190e060d: verified, name CDKDataCommittee
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the committee, its hash and the owner read at the block; LOW kept (exposure rubric, step 3: no key to forge at the block).
- 2026-12-28: LOW kept under the three conditions for a closed path (the census on #5908): the reason now names the guard, who can lift it, and why nobody waits behind it.
- 2026-12-28: the owner's plain key added to the action (the census's clarification of 05:04 UTC on #5908).
