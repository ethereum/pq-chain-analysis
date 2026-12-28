---
id: dunediamond-07f4d069-signer-upgrade-only
format: 2
title: DuneDiamond's attribute signer needs a facet swap before taking real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the attributes and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  name: DuneDiamond
  code: verified
  code_url: https://etherscan.io/address/0x07f4d0691ee248b46fb71afa15f28a08d951a002#code
  copies: 1
  upgradeable: 'yes'
  admin: '0x677c42581b8a76722bb882e45f7eb7eef58b1415'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Swap in an attributes facet that checks a new key, with diamondCut, before the current signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: route
  call: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xa0f091f9'
  is: '0x1910Aa4a93C29F064840849F836074233661958f'
  says: the diamond sends selector 0xa0f091f9 to the attributes facet 0x1910aa4a
  for:
  - evidence-1
  - justification
  - what
- id: sigpath
  call: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  data: '0xa0f091f9000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041c4e2fbf4b71f341312ee5ce528240c5d6918b158aee8214a3a692d4fac9fc3bd4f21cc61cd248fa173cf1be50c931be3aa019348b60eef95a3349cafbe3841861c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a call of 0xa0f091f9 with a well-formed signature from an unrelated key, from no particular caller, reaches
    the signer check and is refused
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: signer
  bytecode: '0x1910aa4a93c29f064840849f836074233661958f'
  has: 73af3f56abc2063fd1cadcb55044b45b76b031d28b
  says: the facet's code holds the signer 0xaf3f56ab as a constant (PUSH20)
  for:
  - evidence-1
  - justification
  - what
- id: attrs
  bytecode: '0x1910aa4a93c29f064840849f836074233661958f'
  has: 746f6b656e4964732c20746f6b656e4174747269627574657341727261792c20
  says: the function takes token ids, token attributes and signatures (its revert text names them)
  for:
  - what
  - whose
- id: no1271
  bytecode: '0x1910aa4a93c29f064840849f836074233661958f'
  says: the facet never pushes the ERC-1271 selector
  has: 631626ba7e
  absent: true
  for:
  - notes
- id: fullgas
  bytecode: '0x1910aa4a93c29f064840849f836074233661958f'
  has: 855afa
  says: the recovery's STATICCALL forwards all remaining gas
  for:
  - notes
- id: signer-eoa
  code: '0xaf3f56abc2063fd1cadcb55044b45b76b031d28b'
  is: empty
  says: the signer key has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xaf3f56abc2063fd1cadcb55044b45b76b031d28b'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: cut-src
  source: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  file: contracts/facets/DiamondCutAndLoupeFacet.sol
  lines:
  - 28
  - 33
  has: ) external onlyOwner {
  says: diamondCut adds, replaces or removes facet functions and only the owner may call it
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: cut-owner
  call: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x677c42581b8a76722bb882e45f7eb7eef58b1415'
  is: 0x
  says: the owner can run diamondCut at the block (an empty cut succeeds)
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: cut-other
  call: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  data: '0x1f931c1c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused
  for:
  - notes
- id: owner
  call: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  fn: owner()(address)
  is: '0x677c42581B8A76722BB882E45F7eb7EEF58b1415'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x677c42581b8a76722bb882e45f7eb7eef58b1415'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x677c42581b8a76722bb882e45f7eb7eef58b1415'
  min: 1008
  says: the owner account has sent 1,008 transactions
  for:
  - notes
- id: paused
  call: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  fn: paused()(bool)
  is: 'false'
  says: the diamond is not paused
  for:
  - notes
- id: owner-attributes-facet
  call: '0x07f4d0691ee248b46fb71afa15f28a08d951a002'
  fn: facetAddress(bytes4)(address)
  args: ['0xadb1a764']
  is: '0xab5685409fe0d87ba8e93f794f2a0309631d441a'
  says: the owner attribute setter is routed to a separate facet
  for: [notes]
- id: "who-sends"
  tx: "0xad5d5550b1efa7eae2328f4c53cc135d57f7b7e5994942878803fcaa4e6f0f4a"
  to: "0x07f4d0691ee248b46fb71afa15f28a08d951a002"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07f4d069, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DuneDiamond (verified diamond, added in #227 behind its removed facet): function 0xa0f091f9,
    routed to facet 0x1910aa4a, sets a token''s attributes only on an ECDSA signature from one key fixed in the
    facet''s code, no ERC-1271 path, full gas; no other routed function writes the attributes. The owner, a live
    EOA, can swap the facet with diamondCut. Re-rated HIGH (the row''s placeholder) to INFORMATIONAL, PQ-17 (a migration
    notice). A candidate on bytecode; whether tokens are still unclaimed is the author''s open question. The refuter
    agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: facet 0x1910aa4a (routed for 0xa0f091f9) holds signer 0xaf3f56ab as a constant and reverts other keys; diamondCut is onlyOwner, owner a live EOA"
  claims: "c5f0af5b86e1f79818fc82195b5c413b4343750636392ef215818106a9bedee1"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned routing and facet runtime establish the fixed recovery signer and owner upgrade; the acknowledged 5-bit owner setters do not replace the signed 6-bit operation and oil accounting."
  claims: "d5e3bdd6e3e263b9305ecd0457516299ff80881be6ba52c0f721fba26b2eb404"
related: []
---

## What happens

DuneDiamond sets a token's attributes for any caller who brings a signature from one key written into its attributes facet. If that key's account takes real code, its signatures stop counting until the owner swaps the facet. Token holders cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [attributes facet](https://etherscan.io/address/0x1910aa4a93c29f064840849f836074233661958f#code) holds the signer 0xaf3f56ab as a constant and reverts "Invalid signature" for any other key.
- [diamondCut](https://etherscan.io/address/0x07f4d0691ee248b46fb71afa15f28a08d951a002#code) replaces facets and only the owner, an account without code, can call it.

## Reviewer notes

### Mechanism

The diamond's fallback delegates selector 0xa0f091f9 to facet 0x1910aa4a (facetAddress). That facet is unverified; from its bytecode: the function takes token ids, token attributes and signatures of equal length (revert text), hashes each entry with the 'Ethereum Signed Message:32' prefix, recovers it with OpenZeppelin ECDSA (a STATICCALL to the precompile forwarding all gas), compares the result with the constant 0xaf3f56abc2063fd1cadcb55044b45b76b031d28b (PUSH20 at offset 0x1219) and reverts 'Invalid signature' otherwise, then refuses a token already claimed ('Cheetah already claimed!') and stores the attributes. A call at the block with a signature from an unrelated key, sent from no particular caller, reverts 'Invalid signature', so the caller is not restricted before the signature check. No storage holds the signer: the only way to change it is diamondCut (onlyOwner in the verified source) to route the selector to a new facet. The owner 0x677c4258 has no code and has sent 1,008 transactions; an empty diamondCut from it succeeds, from another account reverts 'Ownable: caller is not the owner'. The diamond is not paused. Amended text: token holders need the key's signature and lose the attributes when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL that forwards gas() (DUP6 GAS STATICCALL), so the higher price alone breaks nothing.
- Ruled out: a key that is already a contract or unset: the signer constant has no code and nonce 0 at the block.
- Ruled out: a dormant contract nobody can change: the diamond is not paused and its owner is a live account that can run diamondCut.
- Ruled out: three other facets (0x3B32cdAf, 0xEEd79503, 0x539B6d1c) also hold the same signer constant; their routed functions answered my probes as owner-only, stake-only or views, so this card does not claim them.
- Another routed facet, 0xab568540, has owner-only attribute setters (0xadb1a764 and 0x52fa0f3e). They unpack 5-bit traits; the signed path unpacks 6-bit traits and updates oil accounting. They do not replace the full signed operation: a signed trait value of 32 cannot be set by these 5-bit setters.
- Attributes carry no money.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading corrects the earlier review's blanket exclusion of other attribute writers; the existing owner setters cover a narrower operation, so the migration mechanism remains.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
