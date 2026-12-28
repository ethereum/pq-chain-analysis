---
id: hull-2e083597-passkey-signer
format: 2
title: 'Token and NFT vault with a passkey signer a quantum attacker could forge'
status: confirmed
severity: MEDIUM
justification: 'A P-256 passkey is one of three vault signers; any two signers queue a withdrawal and two can replace it.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2e0835972f50645aa377e0e5e844d379766e08a9"
  name: "Hull"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e0835972f50645aa377e0e5e844d379766e08a9#code
  proxy_of: "0x722475130509a730206658210e2d5b43ed97a676"
  copies: 3
  family: c97251756f53e2bd3c72572c89054ded
  upgradeable: "yes"
  admin: "0x5b8cb9aca990b43a7fb42eb732f9155a7866196d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Rotate the passkey and the owner wallet to contract signers that check post-quantum signatures, using two current keys.'
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  has: '735b8cb9aca990b43a7fb42eb732f9155a7866196d14'
  says: 'the proxy lets its factory write the implementation slot, and delegates every other call to the implementation there'
  for:
  - proxy_of
  - upgradeable
  - admin
  - what
- id: implslot
  storage: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000722475130509a730206658210e2d5b43ed97a676'
  says: 'the implementation slot names the Hull-design implementation'
  for:
  - proxy_of
- id: q
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'queue((uint8,address,uint256,uint256,address,bytes32,bytes32,bytes,uint256,uint256,uint256,uint256),bytes[3])'
  says: 'the implementation has the two-signature queue entry point of the verified Hull'
  for:
  - what
  - notes
  - justification
- id: x
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'expedite((uint8,address,uint256,uint256,address,bytes32,bytes32,bytes,uint256,uint256,uint256,uint256),bytes[3])'
  says: 'the implementation has the three-signature expedite entry point of the verified Hull'
  for:
  - what
- id: rv
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'revoke(bytes32,uint8,bytes)'
  says: 'the implementation has the revoke entry point of the verified Hull'
  for:
  - notes
- id: p256
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: '6101005afa'
  says: 'the implementation staticcalls the P-256 precompile at 0x100'
  for:
  - evidence-1
  - what
- id: halfn
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: '7fffffff800000007fffffffffffffffde737d56d38bcf4279dce5617e3192a8'
  says: 'the implementation carries half the P-256 group order, the malleability bound of a P-256 check'
  for:
  - evidence-1
- id: bx
  call: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  fn: 'signerBx()(bytes32)'
  is: '0xde88e9bb15fe7fbebc3a653e5341b211cd3a17d35756172795e166c5a69cd21c'
  says: 'signer B x coordinate is set'
  for:
  - evidence-2
  - what
  - action
- id: by
  call: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  fn: 'signerBy()(bytes32)'
  is: '0x0b0e69b3d8ce5baaed49c2718ad463e146f10689ab5e36e532b37f0d03daebec'
  says: 'signer B y coordinate is non-zero: in the verified Hull that makes signer B a passkey'
  for:
  - evidence-2
  - what
- id: signera
  call: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  fn: 'signerA()(address)'
  is: '0x5c04911ba3a457de6fa0357b339220e4e034e8f7'
  says: 'signer A, the owner wallet'
  for:
  - evidence-3
  - action
- id: a-code
  code: '0x5c04911ba3a457de6fa0357b339220e4e034e8f7'
  is: empty
  says: 'signer A is an address with no code, signing with an ECDSA key'
  for:
  - evidence-3
- id: signerc
  call: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  fn: 'signerC()(address)'
  is: '0x4f353ba2beec53f80441d173149498a92067bad7'
  says: 'signer C, the operator'
  for:
  - notes
- id: created
  tx: '0xf032fcf1027b88f4bbddfca256a339742185833ff6ff04d3590c0117d936f7e7'
  ok: True
  says: 'the transaction that created the vault succeeded'
  for:
  - evidence-2
  - notes
- id: f-owner
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  fn: 'owner()(address)'
  is: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  says: 'the factory owner'
  for:
  - notes
- id: f-latest
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  fn: 'latestVersion()(uint256)'
  is: '1'
  says: 'the factory has registered one implementation version'
  for:
  - notes
- id: f-impl1
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  fn: 'implementation(uint256)(address)'
  args:
  - '1'
  is: '0x722475130509a730206658210e2d5b43ed97a676'
  says: 'version 1 is the implementation this vault runs'
  for:
  - notes
- id: f-switch-other
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  data: '0xb1ef644300000000000000000000000000000000000000000000000000000000000000020000000000000000000000002e0835972f50645aa377e0e5e844d379766e08a9'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x870880ea'
  says: 'the factory''s version switch refuses a caller that is not one of its vaults (NotAHull)'
  for:
  - notes
- id: f-switch-owner
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  data: '0xb1ef644300000000000000000000000000000000000000000000000000000000000000020000000000000000000000002e0835972f50645aa377e0e5e844d379766e08a9'
  from: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  reverts_with: '0x870880ea'
  says: 'the factory owner cannot call the version switch either, even naming this vault'
  for:
  - notes
- id: f-switch-vault
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  data: '0xb1ef644300000000000000000000000000000000000000000000000000000000000000020000000000000000000000002e0835972f50645aa377e0e5e844d379766e08a9'
  from: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  reverts_with: '0xa9146eeb'
  says: 'called by the vault itself, the switch passes the caller gate and stops only because version 2 is not registered (InvalidVersion)'
  for:
  - notes
- id: transfer-fn
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'transferPending()'
  says: 'this version has an ownership-transfer state the verified Hull lacks'
  for:
  - notes
- id: transfer-none
  call: '0x2e0835972f50645aa377e0e5e844d379766e08a9'
  data: '0x188b9991000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x9c6b0866'
  says: 'a state-changing function outside the verified Hull reverts NoTransferPending: no transfer is pending on this vault'
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at the block, the header facts match the node, and the open question is answered by the probe recorded under Checks"
  claims: "4fa91c6fbeb773ebbe1b40e881e54adde049ee12b7df8b3ff7c2b90a17872ad3"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at the block, the header facts match the node, and the open question is answered by the probe recorded under Checks"
  claims: "cd8657d3fbd94ba70aeba4bc03fb31cceaab2d160e7a2f011a4de22115798915"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Etherscan has the implementation's source (Hull) now; it agrees with the card: any two signers queue, and a queued RotateSigner replaces the passkey. MEDIUM and every other claim hold."
  claims: "e857f465f8f615805efafad8ba22136dd3a56a452eff03b5ea4bf693d3b93e58"
related: []
---

## What happens

This vault keeps a user's assets under three signers; signer B is a passkey (P-256). Any two of the three signers queue a withdrawal, and two can replace the passkey, so an attacker who forges the passkey and the owner wallet can take the assets.

## Evidence

- The [vault code](https://etherscan.io/address/0x722475130509a730206658210e2d5b43ed97a676#code) calls the P-256 precompile and has the queue, expedite and revoke entry points of the verified Hull.
- The [creating transaction](https://etherscan.io/tx/0xf032fcf1027b88f4bbddfca256a339742185833ff6ff04d3590c0117d936f7e7) set this vault's signer B as a P-256 key; both coordinates are still set.
- Its signer A, [the owner's wallet](https://etherscan.io/address/0x5c04911ba3a457de6fa0357b339220e4e034e8f7), is an address with no code, which signs with an ECDSA key.

## Reviewer notes

### Mechanism

Same deployer (0xc7da1b9c96110b7ff3e32186826cf7d0abd94738) and same selectors (queue, execute, expedite, revoke, signerA, signerBx, signerBy, signerC) as Hull 0xb47e03c9b3634af85403d877dabee8a65525d982, whose source is verified with HullFactory 0x213ae75f2c2595ce81b58d07574caac16fa35777: there signer B with a non-zero y is checked as a WebAuthn P-256 assertion, any two signers queue an operation that runs after exitDelay, all three expedite it, and a queued RotateSigner replaces a signer. The proxy is ERC-7760-style: a call from factory 0x5b8cb9aca990b43a7fb42eb732f9155a7866196d writes the slot and value it names (the implementation slot), so the factory can point this vault at new code. The factory is unverified; its owner is 0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40 and it has one registered version, this implementation. Its version switch (selector 0xb1ef6443) refuses any caller that is not one of its vaults, the owner included, and accepts the vault itself up to the version check: through this switch a vault moves to a newer version only when the vault itself calls it, after the owner registers one. Signers: A 0x5c04911ba3a457de6fa0357b339220e4e034e8f7, B the passkey (0xde88e9bb15fe7fbe..., 0x0b0e69b3d8ce5baa...), C 0x4f353ba2beec53f80441d173149498a92067bad7 (operator contract). exitDelay 86400 seconds.

### Checks

- Value at block 26,590,000: $0. Read from the bytecode; the source Etherscan has now agrees: any two signers queue,
  and a queued RotateSigner replaces the passkey.
- Probed on a fork of this block (not a check above): with signers A and C answering ERC-1271 for any
  digest, slot 0 alone and slot 2 alone revert `InvalidSignatureCount()`, slots 0 and 2 queue, and after `exitDelay`
  an `execute` pays the vault's ETH out. The same pair queues kind 4 (RotateSigner, `id = 1`) and later
  replaces `signerBx`/`signerBy` and lifts `epoch` to 2. A garbage signature in slot 1 reverts `InvalidSignature(1)`, so
  slot 1 is the passkey; a RotateSigner to a point off the curve reverts `InvalidSigner()`.
- Kind 11, new in this version, queues and, executed, sets `transferPending()`; `0x188b9991` and `0x79722ce6` revert with
  `0x9c6b0866` while none is pending.

### History

- 2026-12-09: filed for task #465: vault created at block 26,532,260, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the factory's version switch takes only the vault itself as caller, with one version registered; team question dropped (lead on #209).
- 2026-12-10: open questions answered: this version queues on any two of the three signers and a pair can replace the passkey (probe on a fork of block 26,590,000, described under Checks); the transfer flag and its two functions were read, their completed effect was not.
- 2026-12-27: Etherscan has the implementation's source now (#5760): name and `verified` set, nothing else.
