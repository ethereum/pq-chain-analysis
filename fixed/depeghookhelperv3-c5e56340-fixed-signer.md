---
id: depeghookhelperv3-c5e56340-fixed-signer
format: 2
title: Owner-signed legs stop for good if the fixed owner key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; the signed legs then have no direct-call fallback.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  name: DepegHookHelperV3
  code: bytecode
  code_url: https://etherscan.io/address/0xc5e56340595360d8fe105c52c6a2bc192e6a39d8#code
  copies: 4
  family: f084038978ef6d6615ab7001292f374d
  upgradeable: 'no'
value:
  usd: 16
  whose: operator
  basis: held
activity:
  txs_90d: 94
impact: liveness
action: Before the owner's account takes real code, deploy a helper whose legs signer can be replaced, and approve
  order digests directly.
evidence_level: bytecode
checks:
- id: owner-const
  call: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  fn: OWNER()(address)
  is: '0xc8ea531a1ec869de55905d9bdc0754ddabb338d1'
  says: the owner address is fixed in the code and returned by OWNER()
  for:
  - action
  - justification
  - what
  - whose
- id: ecdsa-owner
  bytecode: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  has: 7f000000000000000000000000c8ea531a1ec869de55905d9bdc0754ddabb338d116911614611744577fffffffff
  says: isValidSignature compares the recovered address with the owner constant and returns 0xffffffff when it differs
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: approved-branch
  bytecode: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  has: 5f525f60205260ff60405f20541661176857
  says: isValidSignature first reads the digest's entry in the slot-0 mapping and jumps to return the magic value
    when it is set
  for:
  - evidence-2
  - what
- id: other-sig
  call: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x52b3774c49bda26d458c0eed1e3fdb146c8c331c24bd508f6ce1effa20aec38158309bc5daaaa9ae7e6ac4087d3ae7972796ebfa6f5af696a1e1b105bab1dfa91c'
  is: '0xffffffff'
  says: a valid signature from another key is refused
  for:
  - evidence-1
- id: approve-owner
  call: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  data: '0x7a4e0fd511111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc8ea531a1ec869de55905d9bdc0754ddabb338d1'
  is: 0x
  says: setApprovedDigest(bytes32,bool) succeeds when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-other
  call: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  data: '0x7a4e0fd511111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'DepegHookHelperV3: not owner'
  says: setApprovedDigest reverts for anyone but the owner, and the contract names itself DepegHookHelperV3
  for:
  - evidence-2
  - name
  - what
- id: sweep-other
  call: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  fn: sweep(address,address)()
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'DepegHookHelperV3: not owner'
  says: only the owner can sweep the tokens the contract holds
  for:
  - whose
- id: owner-code
  code: '0xc8ea531a1ec869de55905d9bdc0754ddabb338d1'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: legs-public
  call: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  data: '0x336763420000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'DepegHookHelperV3: bad legs signature'
  says: a second public function (selector 0x33676342), callable by anyone, refuses a bundle of legs whose signature
    is not the owner's
  for:
  - what
- id: legs-owner-ecdsa
  bytecode: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  has: 61200c565b168015159081612432575b506122be565b905073ffffffffffffffffffffffffffffffffffffffff7f000000000000000000000000c8ea531a1ec869de55905d9bdc0754ddabb338d11614
  says: the legs function recovers a signer from its typed digest and requires it to be non-zero and equal to the
    owner constant, with no
  for:
  - action
  - justification
  - what
- id: legs-revert
  bytecode: '0xc5e56340595360d8fe105c52c6a2bc192e6a39d8'
  has: 4465706567486f6f6b48656c70657256333a20626164206c656773207369676e
  says: the legs check reverts with 'bad legs signature' when the recovered signer is not the owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-c5e56340, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: omits a second signed path: public function 0x33676342 executes legs signed by OWNER
    (deadline, ''bad legs signature''); what-2/justification: setApprovedDigest is not consulted by the legs check,
    so that path has no direct fallback once the owner has code; action: should also say the signed-legs path needs
    a new deployment (or the owner to stop relying on it) before migrating (the card was edited after this answer)'
- who: reader-46, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified DepegHookHelperV3: its public legs function accepts trade legs only with an ECDSA
    signature from the owner key fixed in code, and its ERC-1271 check also accepts digests the owner approves on
    chain. PQ-17 notice, INFORMATIONAL from LOW. Reader correction from the refuter: the author had PQ-19 on the
    approved-digest path; the refuter showed the signed-legs path (0x33676342) never reads approved digests, so
    the card is fixed-signer, adds the refuter''s legs checks, and its action now says to deploy a helper with a
    replaceable legs signer. Name from revert text, with a check. Candidate at bytecode level.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: legs compare ecrecover with the immutable owner (bytecode, OWNER()); setApprovedDigest is owner-only; approved digests pass without ECDSA; no setter"
  claims: "d96e1e6b1b857d3b4927c75e32a89ae5d0ed1048dac724f4aa854e214b8d31f3"
related: []
---

## What happens

Anyone may run trade legs the owner signed, checked only against the owner key fixed in its code. Its ERC-1271 check also accepts digests the owner approves on chain. If the owner's account takes real code, signed legs stop for good; ERC-1271 orders can still use approved digests.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc5e56340595360d8fe105c52c6a2bc192e6a39d8#code) recovers the signer and compares it with the owner address fixed in the code; others get 0xffffffff.
- Its [setApprovedDigest](https://etherscan.io/address/0xc5e56340595360d8fe105c52c6a2bc192e6a39d8#code) succeeds from the owner and reverts for anyone else; an approved digest passes without a signature.

## Reviewer notes

### Mechanism

Unverified code. isValidSignature(bytes32,bytes) (0x1626ba7e) first reads the mapping at slot 0 for the digest (approvedDigest) and returns the magic value if it is set (bytecode from 0x16c9). Otherwise it recovers the signer with the ecrecover precompile, forwarding all gas (PUSH1 1, GAS, STATICCALL at 0x20d3), and compares it with the owner, an immutable 0xc8ea531a1ec869de55905d9bdc0754ddabb338d1 (also returned by OWNER()); a match returns 0x1626ba7e, anything else 0xffffffff (0x16e2 to 0x1767). setApprovedDigest(bytes32,bool) (0x7a4e0fd5) is gated by msg.sender == owner and writes that same slot-0 mapping; an eth_call from the owner at the block succeeds, from another address it reverts 'DepegHookHelperV3: not owner'. With a state override setting approvedDigest for a test digest, isValidSignature returned 0x1626ba7e with an empty signature (author's own simulation, not a registry check). The owner is an account with no code and nonce 143 at the block. The recovered address in 64 window calls is this owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (60015afa), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for an owner with code: the signature branch only compares the recovered address with the constant; there is no call to the owner.
- Ruled out: no direct path: setApprovedDigest is callable by the owner's address whatever code it holds, and an approved digest passes isValidSignature without a signature, so the same act stays open by a direct call.
- Ruled out: a key that is unset or already code: the owner constant is an account with empty code and nonce 143 at the block.
- Ruled out: not in use: the dossier counts 94 transactions calling this address in the 90 days to the block; the other three addresses of the same code are not named in the dossier and are not covered here.
- Ruled out: sweep and sweepETH are owner-only direct calls and need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
