---
id: ivtpermission-b7ff5cf7-fixed-signer
format: 2
title: Upgrade approvals here stop if two fixed signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if two of the three signers move their accounts to real code; no function replaces a
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  name: IVTPermission
  code: verified
  code_url: https://etherscan.io/address/0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep at least two of the three signer keys out of real code while any proxy still relies on these upgrade
  approvals.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  file: IVTPermission.sol
  line: 367
  has: tempAddresses[i]  = ecrecover(_msgHash, _v[i], _r[i], _s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: listed
  source: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  file: IVTPermission.sol
  line: 369
  has: require(signers[tempAddresses[i]]);
  says: the recovered address must be a listed signer
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  file: IVTPermission.sol
  line: 379
  has: require(hasConfirmed >= required);
  says: at least required distinct signers
  for:
  - evidence-1
  - justification
  - what
- id: setonly
  source: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  file: IVTPermission.sol
  line: 301
  has: signers[_signers[i]] = true;
  says: signers are written in the constructor loop, the only write to the mapping
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  file: IVTPermission.sol
  line: 348
  has: require(contractAddress == address(msg.sender));
  says: the signed data must name the caller
  for:
  - what
- id: callback
  source: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  file: IVTPermission.sol
  line: 324
  has: msg.sender.call(abi.encodeWithSelector(_callbackSelector, _newAddress));
  says: on success the caller is called back with the new address
  for:
  - what
- id: required
  call: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  fn: required()(uint8)
  args: []
  is: '2'
  says: two signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  tx: '0xc933c0306b37dfa623077e028a238506052b118f7fd7d405c56907be0b15e7d8'
  ok: true
  says: creation transaction; constructor arguments list signers 0x4f562683..., 0x120a601a..., 0xb2ba8ab4... and
    required 2
  for:
  - what
- id: s1
  call: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  fn: signers(address)(bool)
  args:
  - '0x4f5626836da5e26b08ebb5dcf289b7abab35e237'
  is: 'true'
  says: the deployer 0x4f562683... is a signer
  for:
  - action
  - justification
  - what
- id: s2
  call: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  fn: signers(address)(bool)
  args:
  - '0x120a601ad7f892a52e330a20d20db23c87dd8526'
  is: 'true'
  says: 0x120a601a... is a signer
  for:
  - action
  - justification
  - what
- id: s3
  call: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  fn: signers(address)(bool)
  args:
  - '0xb2ba8ab4712f15fb75cda3e821a13ee677990dfa'
  is: 'true'
  says: 0xb2ba8ab4... is a signer
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x4f5626836da5e26b08ebb5dcf289b7abab35e237'
  is: empty
  says: signer 0x4f562683... is a plain account
  for:
  - action
- id: c2
  code: '0x120a601ad7f892a52e330a20d20db23c87dd8526'
  is: empty
  says: signer 0x120a601a... is a plain account
  for:
  - action
- id: c3
  code: '0xb2ba8ab4712f15fb75cda3e821a13ee677990dfa'
  is: empty
  says: signer 0xb2ba8ab4... is a plain account
  for:
  - action
- id: n1
  nonce: '0x4f5626836da5e26b08ebb5dcf289b7abab35e237'
  is: 8
  says: the deployer signer has sent 8 transactions
  for:
  - notes
- id: n2
  nonce: '0x120a601ad7f892a52e330a20d20db23c87dd8526'
  is: 0
  says: signer 0x120a601a... has sent none
  for:
  - notes
- id: n3
  nonce: '0xb2ba8ab4712f15fb75cda3e821a13ee677990dfa'
  is: 0
  says: signer 0xb2ba8ab4... has sent none
  for:
  - notes
- id: no1271
  bytecode: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  has: 1626ba7e
  absent: true
  says: no final ERC-1271 selector
  for:
  - what
- id: no1271old
  bytecode: '0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-b7ff5cf7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: IVTPermission (verified): an approval contract for proxy upgrades, not a wallet: confirmChange needs
    2 of 3 ECDSA signers fixed in the constructor (creation tx 0xc933c030...), all plain accounts, no replacement
    path; it holds nothing. Moved from wallets-fixed-signers to fixed-signer, PQ-17, re-rated MEDIUM to INFORMATIONAL
    (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: IVTPermission (verified): an approval contract for proxy upgrades, not a wallet: confirmChange needs 2 of 3 ECDSA signers fixed in the constructor (creation tx 0xc933c030...), all plain accounts, n..."
  claims: "9597e6643c7c58ae098ed93c54df49b62244499f293525a57353e9cca8143766"
related: []
---

## What happens

This contract approves an upgrade for the proxy that calls it when two of three signers, fixed at deployment, sign with ECDSA, then calls that proxy back with the new address. If two signers move their accounts to real code, approvals stop for good; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xb7ff5cf7bd9ac0b162ed34a54fd4235d32844742#code) recovers each signature with ecrecover and needs two distinct listed signers; only the constructor fills the list.

## Reviewer notes

### Mechanism

confirmChange (line 316) first checks that the first 40 characters of the signed data name the caller (line 348) and that its timestamp was not used (343), then hashes a transaction-shaped message and calls verifySignatures. That recovers each signature with ecrecover (367), requires the recovered address to be in the signers mapping (369), all distinct (375), and at least required of them (379). required is 2 at the block. The mapping is written only in the constructor (301); no function adds, removes or replaces a signer, and the contract has no owner. On success it calls the caller back with the callback selector and the new address (324), which is how a proxy built for it would switch its implementation. The creation transaction's constructor arguments list three signers: 0x4f562683... (the deployer, a plain account with 8 transactions sent and 1.18 ETH), 0x120a601a... and 0xb2ba8ab4... (plain accounts with no transaction sent); all three read true in the mapping. One signer moving to real code leaves two, still enough; a second one ends approvals for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wallet: the contract holds no ETH or priced tokens and has no transfer path; it is an approval contract for proxy upgrades, so the issue is a fixed signer, not a wallet's owners.
- Ruled out: an ERC-1271 path for signers with code: neither the final (1626ba7e) nor the legacy (20c13b0b) isValidSignature selector is in the code, and verifySignatures has no code-size branch.
- Ruled out: a setter for signers: only the constructor writes the mapping (line 301); no owner or admin exists.
- Ruled out: a signer already with code: all three signers are plain accounts at the block.

### Questions

- Which proxies call confirmChange here, and when did the last one do so? Completed events (topic 0x36eb7f8e2abe97c1216b2c0dbded7a1c4cb84587b401387ee0a771a2019efe74) from this address between blocks 7,617,688 and 26,438,999 would show it; the explorer lists no direct transaction to it besides its creation, so the path may be dormant, and only a proxy that names this address could use it again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
