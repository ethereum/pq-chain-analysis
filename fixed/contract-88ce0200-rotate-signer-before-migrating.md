---
id: contract-88ce0200-rotate-signer-before-migrating
format: 2
title: SiberFootball claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  code: bytecode
  code_url: https://etherscan.io/address/0x88ce0200850eb5579aeaaa64df3d7805c901bbb3#code
  copies: 3
  family: d381124325b49aef20c850f484dfcdc8
  upgradeable: 'no'
  admin: '0x7e6ce0b78a141fda7b4cbd26ed4fc74ef1eb0db8'
value:
  usd: 3032
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new claim signer with setAdminAddress before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claim-dispatch
  bytecode: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  has: 63cb799eee146106d757
  says: selector 0xcb799eee (the claim) is dispatched in the runtime code
  for:
  - what
- id: cmp
  bytecode: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  has: 6010549091506001600160a01b0380831691161461143557
  says: the recovered address is compared with the address in slot 16; a mismatch takes the revert branch
  for:
  - evidence-1
  - justification
  - what
- id: notauth
  bytecode: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  has: 75139bdd08185d5d1a1bdc9a5e9959081d1bc81b5a5b9d60521b
  says: the mismatch branch reverts with 'Not authorized to mint'
  for:
  - evidence-1
- id: gasall
  bytecode: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  has: 855afa1580156123c6
  says: the recovery staticcall forwards all remaining gas
  for:
  - what
- id: admin
  storage: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  slot: 16
  is: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  says: the stored claim signer is 0x0e0e...fa72
  for:
  - evidence-2
  - what
- id: admin-read
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  fn: getAdminAddress()(address)
  from: '0x7e6ce0b78a141fda7b4cbd26ed4fc74ef1eb0db8'
  is: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  says: getAdminAddress returns the same signer
  for:
  - notes
- id: signer-code
  code: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: earned
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  fn: tokensEarned()(uint256)
  is: 28
  says: 28 claims have been minted
  for:
  - what
- id: cap
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  data: '0x2902f0ac'
  from: '0x7e6ce0b78a141fda7b4cbd26ed4fc74ef1eb0db8'
  is: '0x00000000000000000000000000000000000000000000000000000000000007d0'
  says: the claim cap is 2,000
  for:
  - what
- id: live
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  data: '0xcb799eee00000000000000000000000000000000000000000000000000000000000f423f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cd99edcab6fffe0051e79e2c6a0f3a49af095fd94fde11c11a424f262f1613aa1b725fadb3716daf214a0d89f6d664c5860f7cff3988a4e5485897bb8f6cd3631b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x001daaa0b2e05a6a102437e525042ce2f11f4818'
  reverts_with: Not authorized to mint
  says: 'a claim with an unused id passes every earlier guard and is refused only by the signer comparison: the
    path is open'
  for:
  - what
- id: used
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  data: '0xcb799eee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cd99edcab6fffe0051e79e2c6a0f3a49af095fd94fde11c11a424f262f1613aa1b725fadb3716daf214a0d89f6d664c5860f7cff3988a4e5485897bb8f6cd3631b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x001daaa0b2e05a6a102437e525042ce2f11f4818'
  reverts_with: Transaction already executed
  says: the claim id of the cited transaction is marked used
  for:
  - notes
- id: claimtx
  tx: '0xb386d96a2ae347d19000c7acca3ab1dfd10c8df7a88b4b21fa7aa25e5fe131fc'
  to: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  ok: true
  says: a claim call to this address succeeded
  for:
  - evidence-2
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0xd0bb94c0bdd46f473c88e382285e40e389cceb723866eb44e630efe704d85841000000000000000000000000000000000000000000000000000000000000001bcd99edcab6fffe0051e79e2c6a0f3a49af095fd94fde11c11a424f262f1613aa1b725fadb3716daf214a0d89f6d664c5860f7cff3988a4e5485897bb8f6cd363'
  is: '0x0000000000000000000000000e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  says: the cited claim's signature over keccak256(this, caller, id 0, 1) recovers with ECDSA to the stored signer
  for:
  - evidence-2
  - what
- id: setter-dispatch
  bytecode: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  has: 5b3480156103b857600080fd5b506102d76103c73660046125d1565b610b0256
  says: setAdminAddress (0x2c1e816d, dispatched to 0x03ac) decodes its address and jumps to 0x0b02
  for:
  - action
  - evidence-1
  - justification
- id: setter-write
  bytecode: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  has: 5b610b0a611830565b601080546001600160a01b0319166001600160a01b039290921691909117905556
  says: at 0x0b02 the owner check runs, then the new address is written to slot 16
  for:
  - action
  - evidence-1
  - justification
- id: setter-owner
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  data: '0x2c1e816d000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x7e6ce0b78a141fda7b4cbd26ed4fc74ef1eb0db8'
  is: 0x
  says: the owner can call setAdminAddress at the block
  for:
  - action
  - evidence-1
  - justification
- id: setter-nonowner
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  data: '0x2c1e816d000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - notes
- id: owner
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  fn: owner()(address)
  is: '0x7e6ce0b78a141fda7b4cbd26ed4fc74ef1eb0db8'
  says: the owner is 0x7e6c...0db8
  for:
  - action
  - justification
  - whose
- id: owner-code
  code: '0x7e6ce0b78a141fda7b4cbd26ed4fc74ef1eb0db8'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  is: 1680000000000000000
  says: the contract holds 1.68 ETH
  for:
  - whose
- id: withdraw-nonowner
  call: '0x88ce0200850eb5579aeaaa64df3d7805c901bbb3'
  data: '0x3ccfd60b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: withdraw of the ETH is refused to anyone but the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88ce0200, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The SiberFootball NFT claim
    checks only that the recovered address (keccak256 of contract, caller, id, 1, no prefix) equals the stored signer
    0x0e0e...fa72, with no ERC-1271 path; claims are open (28 of 2,000); the owner, a live account, can replace
    the signer with setAdminAddress. The 1.68 ETH is the operator''s. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the recovered claim signer with slot 16 (Not authorized to mint), live call reaches that check, setAdminAddress is owner-only and writes slot 16; claim tx recovers to the signer"
  claims: "084b0e8a20903d1270fbec672401abab30878c80565a3f623cf82ecd94fa5f87"
related: []
---

## What happens

This NFT contract mints a token to a caller who shows a claim signed by one signer address stored in it; 28 of 2,000 claims are used and the path is open. If that signer's account takes real code, claims stop; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x88ce0200850eb5579aeaaa64df3d7805c901bbb3#code): the claim compares the recovered signer with a stored address, which the owner replaces with setAdminAddress.
- [A claim](https://etherscan.io/tx/0xb386d96a2ae347d19000c7acca3ab1dfd10c8df7a88b4b21fa7aa25e5fe131fc) whose signature recovers to the stored signer.

## Reviewer notes

### Mechanism

Selector 0xcb799eee (uint256 id, bytes sig) dispatches to 0x1277: a reentrancy guard; tokensEarned (slot 13, 28) plus one must not exceed the claim cap (slot 9, 2,000, set by an owner-only setter, 0x535be2f4); id must be unused (mapping at slot 20, else 'Transaction already executed'). It hashes abi.encodePacked(address(this), msg.sender, id, 1) without an Ethereum message prefix, recovers with OpenZeppelin ECDSA (staticcall to the precompile with all gas), and compares the result with slot 16 (getAdminAddress, 0x0e0e...fa72, an account without code); a mismatch reverts 'Not authorized to mint'. On a match it marks id used and mints the next token to msg.sender. No sale or claim flag guards this path. setAdminAddress (0x2c1e816d, dispatched to 0x0b02) is onlyOwner and writes slot 16. The owner (slot 6) is 0x7e6c...0db8, an account without code. The 1.68 ETH held leaves through withdraw and emergencyWithdraw, both onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: the claim reaches the precompile recovery and compares its result with slot 16 directly, then reverts.
- Ruled out: a fixed gas amount: the precompile staticcall passes GAS (all remaining gas).
- Ruled out: a closed path: an unused id with a wrong signature reaches the signer comparison at the block (reverts 'Not authorized to mint'), and 1,972 claims remain under the cap.
- Ruled out: a rechecked signature held by another party: the claim is checked in the same call that mints, so nobody relies on it earlier.
- Ruled out: a direct path for users: no function mints these claim tokens to a user without the signer's signature; the owner's own mint (0x04c12ef1) mints to the owner.
- Ruled out: copies: two other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
