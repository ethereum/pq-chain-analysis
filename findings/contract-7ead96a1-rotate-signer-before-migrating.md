---
id: contract-7ead96a1-rotate-signer-before-migrating
format: 2
title: EDGE payouts stop if a signer's account moves to real code first
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  code: bytecode
  code_url: https://etherscan.io/address/0x7ead96a158e8062146e2ae8046b5228e028cdcdb#code
  proxy_of: '0x26bf6056cba643a1f0c66d9f464e6d23a4d91930'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa710cee5c17874906783ecf8fa3656550e805612'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer with setSigners before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x26bf6056cba643a1f0c66d9f464e6d23a4d91930'
  says: the proxy runs the implementation 0x26bf…1930 at the block
  for:
  - notes
- id: signer0
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xa011786047596d0b92178cd7086252fc48498764'
  says: the first stored signer
  for:
  - evidence-1
- id: signer1
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xab91e5282a2ab3c589d420e1c8a71d24404aab2c'
  says: the second stored signer
  for:
  - evidence-1
- id: count
  storage: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  slot: 10
  is: 2
  says: the stored signer list holds two addresses
  for:
  - what
- id: paidtx
  tx: '0xffde294c89d2e60c8a4a645a272d6cf40b9086fd4edd17348a202485de58377f'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a real transaction that made a payout through this proxy succeeded
  for:
  - evidence-1
- id: paidlog
  logs: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  topic: '0xf4292e0ae547c949263a88899ebcdac1a5493bef4f206b7592b5a7de68f4c0de'
  from: 26388747
  to: 26388747
  count: 1
  says: this proxy logged one payout event in that transaction's block
  for:
  - evidence-1
- id: digest
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  data: '0xa3fe5b301ee4dbe2a557d233cbc293a907aefe6fac956431fbd812e086ac4d1137a1480d0000000000000000000000009742b020829c993b046f1d362232028b1cc2ae53000000000000000000000000000000000000000000000000043cb013ad329f24000000000000000000000000000000000000000000000000000000006af50a810000000000000000000000000000000000000000000000000000000000000001'
  is: '0xa0b33c0f75543bf5a517e742b9840b9b7c2b80727139757a27e78f39c796fdfc'
  says: the contract's own hash of that payout's order, recipient, amount, deadline and chain id 1
  for:
  - evidence-1
- id: rec0
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1b3737cef592cd7ec3eb0c779cb8449d90595f4a5068fdd3381355a9533ba7fe000000000000000000000000000000000000000000000000000000000000001c4b90e7b3ede5763fa73ced2e20d27407ebe5f8b5d0ff2105231f3bf96e45e85f3507b039e5beb7cd8d82f5b37da5f344c1a1891fe493ddb0cfdf13d32d2bb899'
  is: '0x000000000000000000000000a011786047596d0b92178cd7086252fc48498764'
  says: the payout's first signature, over the signed-message form of that hash, recovers the first stored signer
  for:
  - evidence-1
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1b3737cef592cd7ec3eb0c779cb8449d90595f4a5068fdd3381355a9533ba7fe000000000000000000000000000000000000000000000000000000000000001b8032f99fc0d77ee66bed7c6564b899da5b40aaa26d51384ebacf2e7cd527474d5bda750f0ee67aeda8fd591ea53a3d7aa6402bf7e3904e2465cf292c844990d3'
  is: '0x000000000000000000000000ab91e5282a2ab3c589d420e1c8a71d24404aab2c'
  says: the payout's second signature recovers the second stored signer
  for:
  - evidence-1
  - what
- id: needtwo
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  data: '0x0420f91c00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000009742b020829c993b046f1d362232028b1cc2ae53000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd6022e8e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  says: a payout with one signature reverts with an error that reports 1 given and 2 required
  for:
  - evidence-2
  - justification
  - what
- id: junk
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  data: '0x0420f91c00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000009742b020829c993b046f1d362232028b1cc2ae53000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: two signatures that do not recover a valid address revert with OpenZeppelin's ECDSAInvalidSignature
  for:
  - what
- id: dup
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  data: '0x0420f91c00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000009742b020829c993b046f1d362232028b1cc2ae53000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417380e08ab309e9cf89392d6f3c0e76e773a809fad5297ea26c5b1ea2b7d9e436437f410a088bcf3cea13ffa7f5d03dee1f4ed93f2193d8a8c79016147fd9ca401c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417380e08ab309e9cf89392d6f3c0e76e773a809fad5297ea26c5b1ea2b7d9e436437f410a088bcf3cea13ffa7f5d03dee1f4ed93f2193d8a8c79016147fd9ca401c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7ead96a158e8062146e2ae8046b5228e028cdcdb':
      stateDiff:
        '0x9be9675a147d72867ea1293acad7715c16306f931497c1e3e18706f6ab355d20': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa9667bdce21f762133fecd7facf3779d98a27e5a4b6406699b4a79717ecbac5c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xe021c4f2000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with two test keys made allowed signers, the same signer twice is refused
  for:
  - evidence-2
  - what
- id: pair
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  data: '0x0420f91c00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000009742b020829c993b046f1d362232028b1cc2ae53000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417380e08ab309e9cf89392d6f3c0e76e773a809fad5297ea26c5b1ea2b7d9e436437f410a088bcf3cea13ffa7f5d03dee1f4ed93f2193d8a8c79016147fd9ca401c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411aeb9472af8912eec20c09b599d05ac62599caef0edb5524e369ddc5f76f23987c25b29c48036d07dc1abfedc60f30203902790ce108bf2ca1e4134db5bd03581c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7ead96a158e8062146e2ae8046b5228e028cdcdb':
      stateDiff:
        '0x9be9675a147d72867ea1293acad7715c16306f931497c1e3e18706f6ab355d20': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xa9667bdce21f762133fecd7facf3779d98a27e5a4b6406699b4a79717ecbac5c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with two test keys made allowed signers, one signature from each pays out
  for:
  - what
- id: owner
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  fn: owner()(address)
  is: '0xa710cee5c17874906783ecf8fa3656550e805612'
  says: the proxy's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xa710cee5c17874906783ecf8fa3656550e805612'
  is: 138
  says: the owner is a key that has sent 138 transactions
  for:
  - action
  - justification
- id: ownercode
  code: '0xa710cee5c17874906783ecf8fa3656550e805612'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: rotate
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  data: '0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0xa710cee5c17874906783ecf8fa3656550e805612'
  is: 0x
  says: the owner can install two new signers with setSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotateother
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  data: '0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x9742b020829c993b046f1d362232028b1cc2ae53'
  reverts_with: '0x118cdaa7'
  says: anyone else calling setSigners is refused as not the owner
  for:
  - evidence-2
- id: s0code
  code: '0xa011786047596d0b92178cd7086252fc48498764'
  is: empty
  says: the first signer has no code at the block
  for:
  - notes
- id: s1code
  code: '0xab91e5282a2ab3c589d420e1c8a71d24404aab2c'
  is: empty
  says: the second signer has no code at the block
  for:
  - notes
- id: no1271
  bytecode: '0x26bf6056cba643a1f0c66d9f464e6d23a4d91930'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
- id: no1271oz
  bytecode: '0x26bf6056cba643a1f0c66d9f464e6d23a4d91930'
  has: 0b135d3f
  absent: true
  says: nor the shifted form OpenZeppelin 5.6 compiles
  for:
  - what
- id: edge
  call: '0xb0076de78dc50581770bba1d211ddc0ad4f2a241'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  is: 12914142063556739661
  says: the proxy holds about 12.91 EDGE tokens
  for:
  - notes
- id: edgesym
  call: '0xb0076de78dc50581770bba1d211ddc0ad4f2a241'
  fn: symbol()(string)
  is: EDGE
  says: the token is named EDGE
  for:
  - what
- id: edgeaddr
  call: '0x7ead96a158e8062146e2ae8046b5228e028cdcdb'
  fn: edge()(address)
  is: '0xb0076de78dc50581770bba1d211ddc0ad4f2a241'
  says: the token this proxy pays out
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7ead96a1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EDGE payout proxy (implementation unverified, judged from bytecode and calls with state overrides):
    a payout needs ECDSA signatures from two distinct stored signers. INFORMATIONAL PQ-17 migration notice: payouts
    stop only if a signer moves its account to code, and the live owner can replace either with setSigners first.
    No gas amount is fixed. Candidate: whose 12.91 EDGE is, and other holdings, are open. Author, refuter and card
    check agree; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout tx input carries both signatures and the order data; the digest's signed-message hash recovers the two stored signers; needtwo, dup and rotate calls back the claims; paused() is false"
  claims: "8e29c4219c05f43feba9a6eb701a8103281cf08c9bef2514981999c4cc858899"
related: []
---

## What happens

This proxy pays out EDGE tokens when two different stored signers both sign the order with ECDSA. If either signer's account takes real code, its signature stops counting and payouts stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- A [payout transaction](https://etherscan.io/tx/0xffde294c89d2e60c8a4a645a272d6cf40b9086fd4edd17348a202485de58377f) carries two signatures that recover the two stored signers.
- The [proxy](https://etherscan.io/address/0x7ead96a158e8062146e2ae8046b5228e028cdcdb#code) refuses one signature or the same signer twice, and its owner can replace both signers.

## Reviewer notes

### Mechanism

The proxy delegates to the unverified implementation 0x26bf…1930 (EIP-1967 slot). Function 0x0420f91c(bytes32 orderId, address to, uint256 amount, uint256 deadline, bytes[] sigs) checks the pause flag, the deadline and that the order is unpaid, requires exactly two signatures (error 0xd6022e8e(given, required)), hashes the order with chain id 1 (view 0xa3fe5b30), recovers each signature from the EIP-191 form with OpenZeppelin ECDSA, requires each recovered address to be an allowed signer (mapping at slot 11) and the two to differ (error 0xe021c4f2), marks the order paid and transfers EDGE to the recipient. setSigners (owner only) installs exactly two signers. The owner 0xa710…5612 is a key with no code that has sent 138 transactions. Under EIP-8151 a signer whose account has real code recovers nothing, so OpenZeppelin ECDSA reverts and no payout passes until the owner replaces it. The owner can also upgrade the implementation (UUPS).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x0b135d3f is in the implementation.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL in the implementation passes GAS; no 3,000 constant (0x610bb8) is present.
- Ruled out: one signer signing twice: refused with error 0xe021c4f2 in a simulation with two test keys made allowed signers.
- Ruled out: an owner sweep of EDGE: recoverToken(EDGE, owner, balance) from the owner reverts with 0x3bb9a0b7; other owner paths to move EDGE besides an upgrade are not established.
- Ruled out: a replay of the payout transaction in the study's family data (eip8151 ok, eip8151_signer_code ok) is not in the published replay record, so it is not cited; the transaction is an ERC-4337 bundle whose account call may absorb the revert.
- Ruled out: the implementation 0x26bf…1930 itself: this proxy is the address in use; that row was settled separately.

### Questions

- Whose are the EDGE tokens the proxy holds (users' deposits through 0x90e65565, or the operator's float)? No check shown here settles it.
- Which other tokens has the proxy received? Only EDGE and ETH were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
