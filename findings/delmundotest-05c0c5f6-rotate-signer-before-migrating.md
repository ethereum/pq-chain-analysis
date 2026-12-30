---
id: delmundotest-05c0c5f6-rotate-signer-before-migrating
format: 2
title: "An NFT mint signer that nobody can replace must not take real code"
status: confirmed
severity: INFORMATIONAL
justification: "If the key takes real code, buyers lose the signed mint and can't make it vouch; nobody can name another key."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059#code
  copies: 3
  family: 9dc976f26b6bfb9b8bc884f0db058c72
  admin: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: "Keep account 0x348f389d free of real code while signed mints are wanted; the admin can still mint for buyers."
evidence_level: source
checks:
- id: recover
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 307
  has: return ECDSA.recover(digest, voucher.signature);
  says: the signer is recovered with ECDSA
  for: [evidence-1, justification, what, notes]
- id: verify-line
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 351
  has: address signer = _verify(voucher);
  says: the minting function takes the signer from the verify function
  for: [evidence-1, notes]
- id: role-line
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 353
  has: if (!hasRole(MINTER_ROLE, signer)) {
  says: a signer without the minter role is refused
  for: [evidence-1, justification, what, notes]
- id: minter-role
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the role id of MINTER_ROLE
  for: [notes, evidence-2]
- id: has-role
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: true
  says: that account holds the minter role at the block
  for: [evidence-2, what, action, notes]
- id: holder-code
  code: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: empty
  says: that account has no code at the block
  for: [justification, what, action, notes]
- id: holder-nonce
  nonce: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: 548
  says: that account has a nonce of 548
  for: [notes]
- id: grant-log
  logs: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 24261424
  to: 24261424
  has: 348f389d3c8b68cdb089e101b2e6838ffff7a20e
  says: in block 24,261,424 the minter role was granted to the account 0x348f389d3c8b68cdb089e101b2e6838ffff7a20e
  for: [evidence-2, notes]
- id: admin-role
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of the minter role is the zero role
  for: [evidence-2, what, justification, notes]
- id: grant-guard
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for: [evidence-2, justification, what, notes]
- id: ws-end
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: whitelistEndTime()(uint256)
  is: 1768731947
  says: the whitelist end reads 1768731947
  for: [what, notes]
- id: safe-guard
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 381
  has: external onlyRay
  says: safeMint carries the onlyRay modifier
  for: [what, action, notes]
- id: onlyray-line
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 107
  has: if (!hasRole(ADMIN_ROLE, msg.sender)) {
  says: onlyRay refuses a caller without ADMIN_ROLE
  for: [what, notes]
- id: role-minter
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 100
  has: "_grantRole(MINTER_ROLE, _minter);"
  says: "the constructor grants the minter role; no other line of the contract grants it"
  for: [evidence-2, what, justification, notes]
- id: role-admin
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 101
  has: "_grantRole(ADMIN_ROLE, _admin);"
  says: "the constructor grants ADMIN_ROLE, and nothing grants the zero role"
  for: [evidence-2, notes]
- id: role-add
  source: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  file: src/DelMundoTest.sol
  line: 117
  has: "_grantRole(ADMIN_ROLE, newAdmin);"
  says: "the only later grant is of ADMIN_ROLE, by an admin"
  for: [evidence-2, justification, notes]
- id: grant-refused
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  reverts_with: 'AccessControl: account'
  says: "the admin, who deployed the contract, can't name another minter"
  for: [evidence-2, justification, what, notes]
- id: revoke-refused
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  from: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  reverts_with: 'AccessControl: account'
  says: "nor can that account take the role away"
  for: [notes]
- id: live
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  data: '0x36778d3e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001e61000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041473cf59972602e1142f2871847c89be8cffddb30cd954e6ccf867aea0809332071e90b2d1c9c8e8dc322ace2ba92e348f1992e6db74126e676fbf262899d401a1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9999999999999999999999999999999999999999'
  override:
    '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059':
      stateDiff:
        '0x1ef7189f823f253f9511497615c586a488952eb59a587a81b2487356d951da44': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000001e61'
  says: "with a test key as minter, redeem mints a new token for a plain account at the block"
  for: [what, notes]
- id: live-other
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  data: '0x36778d3e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001e61000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041473cf59972602e1142f2871847c89be8cffddb30cd954e6ccf867aea0809332071e90b2d1c9c8e8dc322ace2ba92e348f1992e6db74126e676fbf262899d401a1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9999999999999999999999999999999999999999'
  reverts: true
  says: "the same voucher is refused while the test key has no role"
  for: [evidence-1, notes]
- id: is-admin
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775', '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e']
  is: true
  says: "the same account holds ADMIN_ROLE"
  for: [what, action, notes]
- id: admin-mint
  call: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  data: '0xa144819400000000000000000000000099999999999999999999999999999999999999990000000000000000000000000000000000000000000000000000000000001e61'
  from: '0x348f389d3c8b68cdb089e101b2e6838ffff7a20e'
  is: '0x'
  says: "the admin mints without a voucher at the block"
  for: [what, action, notes]
- id: twin-size
  code: '0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059'
  is: contract
  bytes: 16163
  says: 'the code here is as long as the code of 0x19afe94a, whose source is verified'
  for: [name, notes]
- id: twin-size-2
  code: '0x19afe94a01c02274fa78ccec347515c5600e6184'
  is: contract
  bytes: 16163
  says: 'the code of 0x19afe94a, whose source is verified'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x05c0c5f6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The voucher signer is recovered with ECDSA and must hold MINTER_ROLE; the
    holder read here has no code. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ECDSA.recover at DelMundoTest.sol:307, hasRole(MINTER_ROLE) at :353, holder no code/nonce 548, whitelist times read; live state stated as unread in a candidate."
  claims: "9806f8c26d9dc23661179bdabe6e9e032e5d27a7958368554c0b3c5ab9117332"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers the voucher signer with ECDSA and needs MINTER_ROLE; grantRole needs the zero role, which no line grants, and refuses the admin; the test-key redeem mints at the block."
  claims: "86524aef5ac75c36badbc5ecde4dd582079bfc03edc343288e6d4d4780865345"
related: []
---

## What happens

Buyers mint with a voucher that an ECDSA key signed. That key got its role at deployment, and nobody can give the role to another. If its account takes real code, its vouchers are refused for good, and buyers can't make it vouch. The admin can still mint for them without a voucher.

## Evidence

- [redeem](https://etherscan.io/address/0x19afe94a01c02274fa78ccec347515c5600e6184#code), in the source verified for a contract with the same bytecode, recovers the voucher's signer with ECDSA and refuses one without the minter role.
- [grantRole](https://etherscan.io/address/0x05c0c5f6c3057eb7aa0af26b5542f83bb3607059#code) needs the zero role, which no line of the contract grants; it refuses even the admin, the account 0x348f…a20e that holds the minter role.

## Reviewer notes

### Mechanism

redeem calls _mintWithVoucher, which recovers the signer (line 307) and requires MINTER_ROLE (line 353). Only the constructor grants that role (line 100). Its admin role is the zero role. The contract grants two roles only, MINTER_ROLE and ADMIN_ROLE (lines 100, 101 and 117), and never the zero role, so nobody can grant or revoke MINTER_ROLE. The one holder is the deployer, 0x348f389d, which also holds ADMIN_ROLE.

The signed path is live at the block. The whitelist window closed (its end, 1768731947, is before the block's time, 1794969479), and after it redeem has no gate but the voucher: role, unused token id and price. With a test key as minter, redeem minted a new token for a plain account, so the ERC-721C transfer hooks let a mint through. No limit on supply stands in redeem.

Amended text: buyers need the key's signature and lose the mint when it is refused; they can't make the key vouch, and no direct call replaces it: unfixed third-party (patterns.md PQ-17). Nothing already paid or held is lost, so it stays INFORMATIONAL.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code. The other two are 0x19afe94a01c02274fa78ccec347515c5600e6184 and 0x519085192cd001470de6968d74efce99f6f82547, and the same account holds the minter role on both.
- Etherscan shows source for this address only as a Similar Match of 0x19afe94a01c02274fa78ccec347515c5600e6184 (DelMundoTest), so it has no verified source of its own. The two codes differ in 52 bytes: each contract's own address and its signing domain, which contains that address.
- Ruled out: a second holder of the zero role found only in logs. Roles change only through the grants named above, and the zero role would have to be granted first.
- Ruled out: an unsigned way for buyers. safeMint, batchMint and batchMintMultiple mint without a voucher, but only ADMIN_ROLE may call them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: confirmed (check zero-held) the minter-role holder (0x348f389d) does not itself hold the zero/admin role that guards grantRole; could not identify who does (getRoleMemberCount is absent, so the role is not enumerable, and a wider log scan is out of reach here). Moved from fixed/ to triage/, still a candidate, pending that answer.
- 2026-12-29: questions answered for #6363: nobody holds the zero role, the signer can't be replaced, and the signed path is live. Marked unfixed third-party; the rating stays.
