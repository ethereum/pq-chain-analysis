---
id: contract-0e5d7405-signed-shortcut-lost
format: 2
title: .agency name permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e5d74051ca74395d84a52174946e5630f006144'
  code: bytecode
  code_url: https://etherscan.io/address/0x0e5d74051ca74395d84a52174946e5630f006144#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2727
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Holders whose accounts take real code approve with approve or setApprovalForAll instead of a permit signature.
evidence_level: bytecode
checks:
- id: name
  call: '0x0e5d74051ca74395d84a52174946e5630f006144'
  fn: name()(string)
  is: .agency
  says: the token reports its name as .agency
  for:
  - what
- id: typehash-permit
  bytecode: '0x0e5d74051ca74395d84a52174946e5630f006144'
  has: 49ecf333e5b8c95c40fdafc95c1ad136e8914a8fb55e9dc8bb01eaa83a2df9ad
  says: the code holds the typehash of Permit(address spender,uint256 tokenId,uint256 nonce,uint256 deadline)
  for:
  - what
- id: typehash-all
  bytecode: '0x0e5d74051ca74395d84a52174946e5630f006144'
  has: 47ab88482c90e4bb94b82a947ae78fa91fb25de1469ab491f4c15b9a0a2677ee
  says: the code holds the typehash of PermitForAll(address owner,address operator,bool approved,uint256 nonce,uint256
    deadline)
  for:
  - what
- id: recover
  bytecode: '0x0e5d74051ca74395d84a52174946e5630f006144'
  has: 6020604051602081039080840390855afa1580156133d6573d6000803e3d6000fd
  says: the permit helper calls the ecrecover precompile with all the gas it has and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x0e5d74051ca74395d84a52174946e5630f006144'
  has: 6001600160a01b038116158061340b5750826001600160a01b0316816001600160a01b031614155b15611980576040517f37e8456b
  says: the recovered address must be nonzero and equal the expected signer, else the call reverts with 0x37e8456b
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e5d74051ca74395d84a52174946e5630f006144'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a holder's account is never asked
  for:
  - evidence-1
  - what
- id: permit-foreign
  call: '0x0e5d74051ca74395d84a52174946e5630f006144'
  data: '0x7ef67f99000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000011000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000ee6b2800'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x37e8456b'
  says: a permit for token 1 with a foreign signature reaches the signature check and is refused
  for:
  - evidence-2
  - what
- id: permitall-foreign
  call: '0x0e5d74051ca74395d84a52174946e5630f006144'
  data: '0x89028a13000000000000000000000000f941a13788a342b488fa4c5d4b75fb53a40fab8b000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000011000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000ee6b2800'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x37e8456b'
  says: a permitForAll for the holder of token 1 with a foreign signature is refused
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x0e5d74051ca74395d84a52174946e5630f006144'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf941a13788a342b488fa4c5d4b75fb53a40fab8b'
  is: 0x
  says: the holder of token 1 approves a spender by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approveall-direct
  call: '0x0e5d74051ca74395d84a52174946e5630f006144'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf941a13788a342b488fa4c5d4b75fb53a40fab8b'
  is: 0x
  says: a holder sets an operator for all its names by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder
  call: '0x0e5d74051ca74395d84a52174946e5630f006144'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xf941a13788a342b488fa4c5d4b75fb53a40fab8b'
  says: the address used in the direct-call checks holds token 1
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e5d7405, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A ''.agency'' name NFT (unverified): permit and permitForAll accept only an ECDSA signature recovering
    to the holder, no ERC-1271 path; direct approve and setApprovalForAll work: migration notice, INFORMATIONAL
    (PQ-19), down from the study''s LOW. A second read-only recovery against a per-token resolver''s signer moves
    nothing and is out of scope. Bytecode evidence plus calls, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/permitForAll (typehashes and selectors recomputed) revert 0x37e8456b on a foreign signature, while the holder of token 1 approves and setApprovalForAll by direct call"
  claims: "73c80e0abb281ffe28373582a5c7efa2e3117878cef3f5a050558a59bb102833"
related: []
---

## What happens

This .agency name NFT lets a holder approve a spender for one name, or an operator for all its names, with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly, and an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x0e5d74051ca74395d84a52174946e5630f006144#code) recovers the permit signer with ecrecover, requires it to be the holder, and has no ERC-1271 check.
- [At the block](https://etherscan.io/address/0x0e5d74051ca74395d84a52174946e5630f006144#code), permits with a foreign signature revert, while a holder's direct approve and setApprovalForAll succeed.

## Reviewer notes

### Mechanism

Unverified OpenZeppelin-5-style ERC-721 named .agency (148 tokens). permit(spender, tokenId, (v,r,s,deadline)) at 0x2042 reads ownerOf(tokenId), bumps sigNonces[owner] (slot 0x0c), hashes Permit(address spender,uint256 tokenId,uint256 nonce,uint256 deadline) into an EIP-712 digest and calls the helper at 0x3332 with (digest, owner, sig). The helper reverts past the deadline (0x0819bdcd), calls ecrecover (address 1) with all remaining gas, and reverts with 0x37e8456b unless the result is nonzero and equals the owner; then _approve(spender, tokenId, 0, true) runs. permitForAll(owner, operator, approved, sig) at 0x213f does the same with PermitForAll(address owner,address operator,bool approved,uint256 nonce,uint256 deadline) against the owner named in the call, then _setApprovalForAll(owner, operator, approved). approve (0x184d) calls _approve(to, id, msg.sender) and setApprovalForAll (0x280f) calls _setApprovalForAll(msg.sender, op, approved), so the same acts stay open by a direct call. Under EIP-8151 a holder whose account has real code is not recovered, so only its permits stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: the selectors 0x1626ba7e and 0x20c13b0b are absent and the helper at 0x3332 goes straight to ecrecover.
- Ruled out: a fixed gas amount: both ecrecover calls pass GAS; the only constant-gas staticcall (30,000 at 0x477a) is an ERC-165 supportsInterface probe, not the precompile.
- Ruled out: the second recovery: the view 0x9f3c4b69(bytes,bytes) recovers an eth_sign message and compares it with getSigner() of the per-token contract in slot-1 mapping, reverting 'Signer is not the signer of the token'; it is a view that moves nothing, so it adds no on-chain loss here.
- Ruled out: a closed path: a permit with a foreign signature reaches the signature check and reverts with 0x37e8456b at the block, so the path is live.

### Questions

- Whose is the 1.51 ETH the contract holds (the operator's mint proceeds, or holders' funds in its wrap or bid functions)? The code is unverified, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
