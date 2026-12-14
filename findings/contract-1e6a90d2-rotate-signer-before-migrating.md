---
id: contract-1e6a90d2-rotate-signer-before-migrating
format: 2
title: A reporter key that moves its account to real code stops counting
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until two of the three reporters take real code, and the Safe can replace a key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  code: bytecode
  code_url: https://etherscan.io/address/0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Rotate a reporter key with the setter only the Safe can call, before moving that account to real code.
evidence_level: bytecode
checks:
- id: reporters-0
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  fn: reporters(uint256)(address)
  args:
  - 0
  is: '0x2391095aac4e3f11e9a6d10bf78f60a17cc3e894'
  says: the first of the three stored reporters
  for:
  - evidence-1
  - what
- id: reporters-1
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  fn: reporters(uint256)(address)
  args:
  - 1
  is: '0x4deb94d8268f9527ffbd84fa230d6b1ee0988f67'
  says: the second of the three stored reporters
  for:
  - evidence-1
  - what
- id: reporters-2
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  fn: reporters(uint256)(address)
  args:
  - 2
  is: '0x6de4f6796bfd038343e739548866c36836dd7532'
  says: the third of the three stored reporters
  for:
  - evidence-1
  - what
- id: reporter-0-code
  code: '0x2391095aac4e3f11e9a6d10bf78f60a17cc3e894'
  is: empty
  bytes: 0
  says: the first reporter is an account with no code at the block
  for:
  - notes
- id: reporter-1-code
  code: '0x4deb94d8268f9527ffbd84fa230d6b1ee0988f67'
  is: empty
  bytes: 0
  says: the second reporter is an account with no code at the block
  for:
  - notes
- id: reporter-2-code
  code: '0x6de4f6796bfd038343e739548866c36836dd7532'
  is: empty
  bytes: 0
  says: the third reporter is an account with no code at the block
  for:
  - notes
- id: halted
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  fn: halted()(bool)
  is: true
  says: the oracle reports itself halted at the block
  for:
  - what
- id: last-report
  storage: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  slot: '0x5'
  is: '0x0000000000000000000000000192f2aa000000006af7502b000000006af74f3b'
  says: the stored report is timestamped 0x6af74f3b (2026-11-13 17:56 UTC) and was made at block 26,407,594
  for:
  - what
- id: report-tx
  tx: '0xf461282d50ffdcb2e6553b6daf5fa3af48f86d497a0ef613b3fbfa52aa301483'
  to: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  ok: true
  says: a real report to this oracle succeeded
  for:
  - evidence-2
- id: report-call
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  data: '0x312de9f0000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b57000000000000000000000000000000000000000000000000000000000192f24ab3e657f931e642ca34d1ab839e99babce59c1e4916c356a463dc10453b112b5d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000165fbe0111d1e611f05aaab7a4e80f5b883e996037bb58fcddb1043534a5e9a61867df49d5c7ab1198b64f29e6be9b2c1be8482d35a59b38d0f9e243be448ae683c982c557d33a4ac40bfd6eead8ba5c9df182e5767bc5fa965fc01b31b89380300000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411020f2273918f3f64293efdb3aaf559de68d9ae5a45573dc5797bed5ff4180106b3d351fbea07d7d999d9f329e2e94a1e5e646fd56f36a927306c1b851f7ec7d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417110872758f3d07e8bec9c9b17d618be69466249d5d234e07e7f71f84542790e3755d263fc4b588e415b156d7bea417770f1aab410a9785e40964621f2fa191d1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0028f70e2d884836dc151d7ab89495aa0b1db95810ec49e8e20412db035a1695c000000000000000000000000000000000000000000000000f37c5c8ae83a8000000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b572cb9ef98a0ac4750fd030dd6dd313cd2ecbca1672c3e2f657129f37c27aabac5'
  from: '0xE8748EF5ff9902A901F51642dE66c87C8769D298'
  at: 26407582
  is: 0x
  says: the real report, replayed one block before it landed, is accepted with two reporter signatures
  for:
  - evidence-2
  - what
- id: report-one-sig
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  data: '0x312de9f0000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b57000000000000000000000000000000000000000000000000000000000192f24ab3e657f931e642ca34d1ab839e99babce59c1e4916c356a463dc10453b112b5d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000165fbe0111d1e611f05aaab7a4e80f5b883e996037bb58fcddb1043534a5e9a61867df49d5c7ab1198b64f29e6be9b2c1be8482d35a59b38d0f9e243be448ae683c982c557d33a4ac40bfd6eead8ba5c9df182e5767bc5fa965fc01b31b89380300000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411020f2273918f3f64293efdb3aaf559de68d9ae5a45573dc5797bed5ff4180106b3d351fbea07d7d999d9f329e2e94a1e5e646fd56f36a927306c1b851f7ec7d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0028f70e2d884836dc151d7ab89495aa0b1db95810ec49e8e20412db035a1695c000000000000000000000000000000000000000000000000f37c5c8ae83a8000000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b572cb9ef98a0ac4750fd030dd6dd313cd2ecbca1672c3e2f657129f37c27aabac5'
  from: '0xE8748EF5ff9902A901F51642dE66c87C8769D298'
  at: 26407582
  reverts_with: '0xb26fca82'
  says: the same report with one signature instead of two is refused
  for:
  - evidence-2
  - justification
  - what
- id: report-other-reporters
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  data: '0x312de9f0000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b57000000000000000000000000000000000000000000000000000000000192f24ab3e657f931e642ca34d1ab839e99babce59c1e4916c356a463dc10453b112b5d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000165fbe0111d1e611f05aaab7a4e80f5b883e996037bb58fcddb1043534a5e9a61867df49d5c7ab1198b64f29e6be9b2c1be8482d35a59b38d0f9e243be448ae683c982c557d33a4ac40bfd6eead8ba5c9df182e5767bc5fa965fc01b31b89380300000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411020f2273918f3f64293efdb3aaf559de68d9ae5a45573dc5797bed5ff4180106b3d351fbea07d7d999d9f329e2e94a1e5e646fd56f36a927306c1b851f7ec7d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417110872758f3d07e8bec9c9b17d618be69466249d5d234e07e7f71f84542790e3755d263fc4b588e415b156d7bea417770f1aab410a9785e40964621f2fa191d1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0028f70e2d884836dc151d7ab89495aa0b1db95810ec49e8e20412db035a1695c000000000000000000000000000000000000000000000000f37c5c8ae83a8000000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b572cb9ef98a0ac4750fd030dd6dd313cd2ecbca1672c3e2f657129f37c27aabac5'
  from: '0xE8748EF5ff9902A901F51642dE66c87C8769D298'
  at: 26407582
  override:
    '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000002222222222222222222222222222222222222222'
  reverts_with: '0xb26fca82'
  says: 'with two other addresses in the reporter slots, the same two signatures are refused: they are compared
    with the stored reporters'
  for:
  - evidence-2
  - what
- id: report-third-slot
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  data: '0x312de9f0000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b57000000000000000000000000000000000000000000000000000000000192f24ab3e657f931e642ca34d1ab839e99babce59c1e4916c356a463dc10453b112b5d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000165fbe0111d1e611f05aaab7a4e80f5b883e996037bb58fcddb1043534a5e9a61867df49d5c7ab1198b64f29e6be9b2c1be8482d35a59b38d0f9e243be448ae683c982c557d33a4ac40bfd6eead8ba5c9df182e5767bc5fa965fc01b31b89380300000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411020f2273918f3f64293efdb3aaf559de68d9ae5a45573dc5797bed5ff4180106b3d351fbea07d7d999d9f329e2e94a1e5e646fd56f36a927306c1b851f7ec7d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417110872758f3d07e8bec9c9b17d618be69466249d5d234e07e7f71f84542790e3755d263fc4b588e415b156d7bea417770f1aab410a9785e40964621f2fa191d1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0028f70e2d884836dc151d7ab89495aa0b1db95810ec49e8e20412db035a1695c000000000000000000000000000000000000000000000000f37c5c8ae83a8000000000000000000000000000000000000000000000000000000000006af74a67000000000000000000000000000000000000000000000000000000006af74b572cb9ef98a0ac4750fd030dd6dd313cd2ecbca1672c3e2f657129f37c27aabac5'
  from: '0xE8748EF5ff9902A901F51642dE66c87C8769D298'
  at: 26407582
  override:
    '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000003333333333333333333333333333333333333333'
  is: 0x
  says: 'the same two signatures still pass with the third reporter''s slot changed: only two of the three are needed'
  for:
  - notes
- id: setter-safe
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  data: '0x256cd2c5000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000003333333333333333333333333333333333333333'
  from: '0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e'
  is: 0x
  says: the Safe can call the function that installs a new reporter set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-other
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  data: '0x256cd2c5000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000003333333333333333333333333333333333333333'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xb26fca82'
  says: any other caller is refused by the setter
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-code
  code: '0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e'
  is: contract
  bytes: 171
  says: the constant the setter checks is a contract, a Gnosis Safe proxy
  for:
  - evidence-3
- id: emergency-halted
  call: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  fn: emergencyHalted()(bool)
  is: false
  says: the guardian's emergency halt is not set at the block
  for:
  - notes
- id: safe-version
  call: '0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e'
  fn: VERSION()(string)
  is: 1.4.1
  says: the timelock constant is a Gnosis Safe 1.4.1
  for:
  - notes
- id: safe-threshold
  call: '0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e'
  fn: getThreshold()(uint256)
  is: 2
  says: two of the Safe's three owners must sign a replacement
  for:
  - evidence-3
- id: safe-owners
  call: '0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e'
  fn: getOwners()(address[])
  is:
  - '0x26572B599be6E66F182dD402fb6FB5f0c4225CCB'
  - '0xE8748EF5ff9902A901F51642dE66c87C8769D298'
  - '0xff0653A31Efe0EB0e1c03CB82e4c1945fC9607Ef'
  says: the Safe has three owners, one of which sends this oracle's reports
  for:
  - evidence-3
- id: ecrecover-gas
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 6020604051602081039080840390855afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: half-order
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code checks s against the secp256k1 half order, as OpenZeppelin's ECDSA recovery does
  for:
  - notes
- id: sig-length
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 5f604182146110cd57
  says: each signature must be 65 bytes
  for:
  - notes
- id: threshold
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 600281105b80610b325750600381115b15
  says: the code refuses fewer than two or more than three signatures
  for:
  - what
- id: reporter-compare
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 01546001600160a01b0390811690841603610bdb57
  says: each recovered address is masked and compared with an address read from storage
  for:
  - evidence-1
  - what
- id: setter-caller
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 336001600160a01b037f000000000000000000000000dd8f98fae4a18875e38fc3b1e82cf3c805bc691e1614
  says: the setter requires the caller to be the contract 0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e
  for:
  - notes
- id: setter-write
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 61066091906115fd565b6001826003811061067357610673611672565b0180546001600160a01b0319166001600160a01b0392909216919091179055
  says: the setter writes each of its three arguments into the reporter slots 1, 2 and 3
  for:
  - notes
- id: setter-event
  bytecode: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  has: 7fbe24710831bad7ac53b7f92c4b0dc62803e636da7c31739f2b67142d8af05be9
  says: the setter announces the three new addresses in an event
  for:
  - notes
- id: no-1271
  selector: '0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e6a90d2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The oracle takes a report only from two of its three stored reporter keys: two signatures pass, one
    is refused, and a changed reporter slot is refused. The setter 0x256cd2c5 writes the three reporter slots and
    is accepted only from the 2-of-3 Safe 0xdd8f...c691e, so the Safe can replace a reporter. INFORMATIONAL, PQ-17:
    nothing fails unless a reporter''s account takes real code, and the Safe can replace it first. The oracle is
    halted at the block (last report 2026-11-13), so the path is dormant rather than closed. Candidate: the code
    is unverified and the card rests on bytecode and calls. The sender-gas-limits question on the same address is
    a separate row, named in the notes. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The oracle takes a report signed by at least two of its three stored reporters, each recovered with ecrecover and matched against a stored key; a report with two signatures succeeds and one signature or other stored reporters revert. The setter is accepted only from the 2-of-3 Safe 0xdd8f...c691e, so a reporter can be replaced. PQ-17 and INFORMATIONAL fit; the oracle is halted at the block, which the card states. The card is a candidate from unverified code."
  claims: "6ba1a9214bc8957b9ec9454a04c3bf9e1bca47254263ea6a82150060fd45a4b5"
related: []
---

## What happens

The oracle takes a price report signed by at least two of its three stored reporters, each recovered and matched with a stored key. A reporter whose account takes real code stops recovering; two of them stop the feed until the Safe replaces them. It is halted at the block, last report 2026-11-13.

## Evidence

- [The oracle](https://etherscan.io/address/0x1e6a90d2ef5fdbb1678149736fa37a3d5d5bac49#code) recovers every report signature with ecrecover and matches it against one of the three reporters it stores.
- A [real report](https://etherscan.io/tx/0xf461282d50ffdcb2e6553b6daf5fa3af48f86d497a0ef613b3fbfa52aa301483) with two reporter signatures succeeds; the same call with one signature, or with other reporters stored, reverts.
- The [Safe](https://etherscan.io/address/0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e) that can replace the reporters is 2-of-3, and its call to the setter succeeds where any other caller reverts.

## Reviewer notes

### Mechanism

The report function (selector 0x312de9f0) decodes a twelve-word report, an array of signatures and a bytes payload. It refuses fewer than two or more than three signatures (0xb23-0xb34: len < 2 or len > 3 reverts with 0xb26fca82), computes one EIP-712 digest from the report, and for each 65-byte signature (0x10ac: length 0x41; 0x10dc: v 27 or 28; 0x1111: s below the secp256k1 half order) calls ecrecover with all remaining gas (0x1192: GAS STATICCALL to 0x01). Each recovered address is masked and compared with the addresses in storage slots 1, 2 and 3 (0xbbc-0xbce); a match sets a bit, and an address in no slot, or one already seen, reverts. The report is then written to slots 5 to 11, the price adapter 0xbce7319257a508656a407c8c3c50072fb5b7042a is called, and the call requires halted() to be false. The setter (0x256cd2c5) requires msg.sender to equal the constant 0xdd8f98fae4a18875e38fc3b1e82cf3c805bc691e (0x50e-0x539), writes three distinct non-zero arguments into slots 1, 2 and 3 (0x692), bumps signerSetEpoch in slot 4, clears the stored report and emits an event carrying the three addresses. The constructor installed the same three reporters and epoch 1 at block 26,283,803; the setter has not run since. The constant is a Gnosis Safe 1.4.1 with three owners and threshold 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the runtime code holds no isValidSignature selector, so a reporter whose account has real code is only ever seen through ecrecover.
- Ruled out: One migrated reporter does not stop the feed: the report needs two signatures and the third slot is not required (the same report passes with slot 3 changed), so the feed stops only when two of the three keys take real code.
- Ruled out: Not a fixed-gas finding: the recovery hands the precompile all remaining gas (GAS STATICCALL), so the higher recovery price alone does not fail the call.
- Ruled out: The real report transaction spent its whole 454,517 gas limit, so it would fail under EIP-8151 on its sender's limit; that is this address's separate sender-gas-limits question, settled as a question, and not this card.
- Ruled out: Not an unused implementation: the code runs at its own address (no proxy, no delegation) and it took 4 calls in the 90 days to the block, the last on 2026-11-13.
- Ruled out: Not closed for good: the oracle is halted at the block, but emergencyHalted is false, the three reporter keys are accounts with no code, and the Safe can replace them.
- Ruled out: The stored reporters are the three addresses in slots 1, 2 and 3, and the constructor wrote them at deployment; the setter has not run, so there is no earlier reporter set to compare with.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
