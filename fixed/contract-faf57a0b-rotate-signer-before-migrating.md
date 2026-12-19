---
id: contract-faf57a0b-rotate-signer-before-migrating
format: 2
title: This ACL module's signed approvals stop for a signer key that takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a stored signer key takes real code; the owner can replace the set with setSigners first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x77223f8738bcb5141f8bdfce65a3ed2b295985aa#code
  proxy_of: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  copies: 1
  family: "0x0f43369019a3d16b08c78735a8281af3b026ef335f8dcb56e8602e1fea2e308e"
  upgradeable: "yes"
  admin: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the owner call setSigners with keys that stay without code before any current signer takes real code.
evidence_level: bytecode
checks:
- id: impl-ecrecover
  bytecode: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  has: "60015afa"
  says: the implementation calls the ecrecover precompile
  for: [what, evidence-1]
- id: signer-index
  bytecode: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  has: "7fd4d8f795341f1aa5ae6d9c26ff003eec59d02cbce97f028cfb5ccc38ca5f22026020"
  says: the recovered address is looked up in the namespaced signer-index mapping (slot ...2202)
  for: [what, evidence-1]
- id: setsigners
  selector: "0x77223f8738bcb5141f8bdfce65a3ed2b295985aa"
  fn: "setSigners(address[],uint256,uint256)"
  says: setSigners(address[],uint256,uint256) is in the implementation
  for: [justification, action, evidence-2]
- id: setsigners-other
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  data: "0xb66583430000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7"
  says: setSigners from anyone but the owner reverts OwnableUnauthorizedAccount
  for: [justification, evidence-2]
- id: owner
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000005fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
  says: owner() is 0x5fdb...34e2
  for: [justification, action, evidence-2]
- id: owner-code
  code: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
  is: empty
  says: the owner has no code
  for: [notes]
- id: t
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  data: "0x22554f34"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: getT() is 2
  for: [what, evidence-3]
- id: n
  call: "0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e"
  data: "0x3e955225"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: getN() is 3
  for: [what, evidence-3]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover and the namespaced signer index are in 0x77223f87; setSigners reverts OwnableUnauthorizedAccount for others; getT 2, getN 3 on the node"
  claims: "249ad6094b59accfda3b5267480097d76ff15a1ab759eefbc32157ff445062f2"
related: []
---

## What happens

This ACL module accepts its signed entries (0xc8a06eb7, 0xb56e0bd3) only from members of a stored signer set, each recovered with ecrecover and looked up in its signer index. If a member's account takes real code, its signatures stop counting until the owner replaces the set with setSigners.

## Evidence

- [The implementation](https://etherscan.io/address/0x77223f8738bcb5141f8bdfce65a3ed2b295985aa#code) recovers each signature with ecrecover and looks the address up in its stored signer index.
- setSigners refuses anyone but the owner [0x5fdb...34e2](https://etherscan.io/address/0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2), an account without code.
- At the block [the module](https://etherscan.io/address/0xfaf57a0bd933ac1a30f156a712bfe52e4436ea8e#readProxyContract) holds six signers, with getT() 2 and getN() 3.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of 0x77223f87. Its signed entries 0xc8a06eb7 and 0xb56e0bd3 recover each signature (ecrecover at pc 0x19f5), map the recovered address to its index in the namespaced slot ...2202 and check it against the counts in ...2201 and ...2203 (pc 0x1371 to 0x1673); an address with no index fails. setSigners(address[],uint256,uint256), reinitialize and upgradeToAndCall are owner-only (OpenZeppelin Ownable2Step). Under EIP-8151 a signer with real code recovers nothing; the rest of the set still signs.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Guards read: no caller check on 0xc8a06eb7 or 0xb56e0bd3, and no pause in the implementation (no paused() or pause()).
- Second reading at block 26,590,000: runtimes read from the node and matched; owner(), getSigners(), getT() and getN() read; paths checked with a symbolic run over the disassembly.
- getSigners() returns six addresses at the block; what getT and getN count beyond these values is not decoded.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the signer set, the threshold fields, the owner, and the verification and re-key paths at the block; the compare target is the stored signer set, and the signed path is live as far as its read guards go. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: confirmed at the stamp; reworded the title, justification and action to what the checks back (the re-key dispatch, not the owner gating). parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: returned to candidate in triage/ per the lead's ruling on #1563; the stamp is removed and the narrowed question (whether owner() alone may call setSigners) stated. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): compare target (the stored signer index) and the owner-only setSigners read; confirmed.
- 2026-12-11: rebased on #1563's reading; this reading answers the lead's question with the node call showing setSigners reverts for anyone but the owner.
