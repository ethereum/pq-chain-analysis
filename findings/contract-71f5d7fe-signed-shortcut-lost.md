---
id: contract-71f5d7fe-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; approve stays open to the holder and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  code: bytecode
  code_url: https://etherscan.io/address/0x71f5d7fea7a578599dfb624a7440ffd4a2329b87#code
  copies: 2
  family: d2278079dc88f9bb0908fd5c0290f670
  upgradeable: 'no'
  admin: '0x013af764bac95b905a107ddfaf22e37c5a5cf48a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  says: the code dispatches the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-approve
  selector: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  fn: approve(address,uint256)(bool)
  says: the code dispatches approve, the direct way to set an allowance
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - what
- id: no-1271
  bytecode: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so it never asks an owner with code
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  has: 60006119d782878787613263565b90508973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611a47576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401611a3e9061456c565b60405180910390fd5b611a528a8a8a612788
  says: permit recovers the signer, reverts unless it equals the owner, then calls the internal approve
  for:
  - evidence-1
  - justification
  - what
- id: permit-msg
  bytecode: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code holds the revert text ERC20Permit invalid signature
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0x71f5d7fea7a578599dfb624a7440ffd4a2329b87'
  has: 5b60008061089e612780565b90506108ab81858561278856
  says: approve calls the same internal approve with the caller as owner
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71f5d7fe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token, read from its bytes: permit recovers with ECDSA and must match the owner, beside
    approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode
    level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show permit requiring the recovered signer to be the owner (permit-cmp), no ERC-1271 (no-1271); approve is direct (approve-direct)"
  claims: "a4b7ff1b3a9593d700a7464f242b544d417ef5f04b6a4856f401cadc8a2faced"
related: []
---

## What happens

The token offers permit next to approve, so a holder can approve a spender by signature or by a direct call. Permit accepts a signature only if the recovered signer is the owner. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x71f5d7fea7a578599dfb624a7440ffd4a2329b87#code) permit needs the recovered signer to be the owner; approve sets the allowance directly; no ERC-1271 check exists.

## Reviewer notes

### Mechanism

The code is not verified and was read as runtime bytecode at the block. Selector 0xd505accf (permit) jumps to 0x191c, which reverts past the deadline, hashes the EIP-2612 Permit type hash with the arguments and a nonce, calls the recover routine at 0x3263, compares the result with the owner argument (EQ at 0x1a08) and reverts with ERC20Permit invalid signature on a mismatch, then calls the internal approve at 0x2788. The recover routine reaches the code's only call to the ecrecover precompile (STATICCALL to address 1 with all gas, at 0x34d0); it has no other caller. Selector 0x095ea7b3 (approve) calls the same internal approve at 0x2788 with the caller as owner, with no pause check. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner, while approve sent by the owner itself still sets the allowance. No ERC-1271 selector is in the code, so no path asks an owner with code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a second signed path: the code's one ecrecover STATICCALL (0x34d0) is reached only through the recover routine called from permit (0x19d3).
- Ruled out: an ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 forwards all remaining gas.
- Ruled out: the other STATICCALL (0x202d) is an ownerOf call to an NFT contract, not a recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
