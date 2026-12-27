---
id: hnsidensresolver-407418e8-forged-record-redirects-payments
format: 2
title: A forged hns.id gateway answer sends the name's payments to an attacker
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; each name's owner can choose a new resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26635328
contract:
  address: "0x407418e855a3430867a7a4177c76e964c8e89890"
  name: "HnsIdEnsResolver"
  project: hnsid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x407418e855a3430867a7a4177c76e964c8e89890#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x175f303781efe881ce40a511517186dbf364b3a7"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
evidence_level: executed
checks:
- id: wiring
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args:
  - "0x8e2aa1d2469226257082572cf4ade217ea4440142f9244c26ae1a621101a471d"
  is: "0x407418e855a3430867a7a4177c76e964c8e89890"
  says: det0x.eth uses this resolver in the ENS registry
  for:
  - evidence-3
  - what
- id: wiring-3
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args:
  - "0x8a82846683046df886c48866820ad6d7e3aca79d1d5a52f43c30c2cf9d53f06c"
  is: "0x407418e855a3430867a7a4177c76e964c8e89890"
  says: landsid.eth uses this resolver in the ENS registry
  for:
  - evidence-3
  - what
- id: url
  call: "0x407418e855a3430867a7a4177c76e964c8e89890"
  fn: url()(string)
  is: https://hns.id/api/domain/
  says: the deferred lookups point at hns.id's gateway
  for:
  - project
  - what
- id: recover
  source: "0x407418e855a3430867a7a4177c76e964c8e89890"
  file: src/contracts/ccip/SignatureVerifier.sol
  line: 32
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: set-check
  source: "0x407418e855a3430867a7a4177c76e964c8e89890"
  file: src/contracts/ccip/HnsIdEnsResolver.sol
  lines:
  - 175
  - 179
  has: if (!signers[signer]) {
  says: resolveWithProof reverts with InvalidSignature unless the recovered address is in the stored signer set
  for:
  - evidence-1
  - what
- id: signer-set
  call: "0x407418e855a3430867a7a4177c76e964c8e89890"
  fn: signers(address)(bool)
  args:
  - "0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b"
  is: "true"
  says: 0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b is a signer at the block
  for:
  - evidence-2
  - what
- id: signer-deploy
  logs: "0x407418e855a3430867a7a4177c76e964c8e89890"
  topic: "0x93e85f6800ef1faa351bf8d8e91e00fe8d0823d23e9f363b1c01a63c2d138b95"
  from: 21917470
  to: 21917470
  has: 9b6435e0e73d40f8a64fe5094e4ea462a54a078b
  says: the deployment added 0x9b64…078b to the signer set
  for:
  - evidence-2
  - what
- id: signer-code
  code: "0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b"
  is: empty
  says: that signer's account has no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: "0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b"
  is: 0
  says: that signer's account has sent no transaction, so its public key is not on chain
  for:
  - evidence-2
  - what
- id: rotate
  source: "0x407418e855a3430867a7a4177c76e964c8e89890"
  file: src/contracts/ccip/HnsIdEnsResolver.sol
  lines:
  - 126
  - 131
  has: function updateSigners(address[] calldata _signers, bool[] calldata _isSigner) external onlyOwner {
  says: the owner adds or removes signers with updateSigners
  for:
  - action
- id: owner
  call: "0x407418e855a3430867a7a4177c76e964c8e89890"
  fn: owner()(address)
  is: "0x175f303781efe881ce40a511517186dbf364b3a7"
  says: the owner is 0x175f…b3a7
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: "0x175f303781efe881ce40a511517186dbf364b3a7"
  is: 15
  says: the owner key has sent fifteen transactions, so it can act
  for:
  - notes
- id: det0x-owner-wrapped
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x8e2aa1d2469226257082572cf4ade217ea4440142f9244c26ae1a621101a471d"]
  is: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  says: "det0x.eth is held in the ENS name wrapper"
  for: [notes]
- id: det0x-owner
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["64303748925727135305057052409903966839846439675120132291973627868561354147613"]
  is: "0xa88a2bb38ea6c825a6354d302676abe995b128c1"
  says: "the owner of det0x.eth, who can name another resolver, is 0xa88a2bb3"
  for: [evidence-3, action, justification]
- id: det0x-owner-code
  code: "0xa88a2bb38ea6c825a6354d302676abe995b128c1"
  is: empty
  says: "0xa88a2bb3 is a plain key"
  for: [evidence-3, notes]
- id: det0x-owner-live
  nonce: "0xa88a2bb38ea6c825a6354d302676abe995b128c1"
  is: 2
  says: "0xa88a2bb3 has sent 2 transactions, so it can act"
  for: [justification, notes]
- id: landsid-owner-wrapped
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x8a82846683046df886c48866820ad6d7e3aca79d1d5a52f43c30c2cf9d53f06c"]
  is: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  says: "landsid.eth is held in the ENS name wrapper"
  for: [notes]
- id: landsid-owner
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["62649777017142020391560625037906699972915099971643213480290223492274591101036"]
  is: "0xa2a88a775be9f4189c0f0fa84cb399b0228216e2"
  says: "the owner of landsid.eth, who can name another resolver, is 0xa2a88a77"
  for: [evidence-3, action, justification]
- id: landsid-owner-code
  code: "0xa2a88a775be9f4189c0f0fa84cb399b0228216e2"
  is: empty
  says: "0xa2a88a77 is a plain key"
  for: [evidence-3, notes]
- id: landsid-owner-live
  nonce: "0xa2a88a775be9f4189c0f0fa84cb399b0228216e2"
  is: 4
  says: "0xa2a88a77 has sent 4 transactions, so it can act"
  for: [justification, notes]
- id: fix-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c9834deef54aef91a8029601c5d3bffe565fc85c/ens-resolvers/run.log
  says: "on a fork a listed key's false answer was accepted, any other key's refused, and the owner of det0x.eth or landsid.eth named another resolver"
  for: [what, evidence-1, evidence-3, action, justification, notes]
sources:
- who: "skylenet:T-01a27965-08db-77ab-82cb-28cf6edf6b5e"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The listed key alone signs the answers; a fork run accepts a false answer it signs and refuses others. Both names' owners named another resolver in the run: MEDIUM."
  claims: "9a48a3091386b92040c6d6433b9422d63cb3853a2c73f1cf4afde39fd9925fdf"
related:
- hnsidensresolver-407418e8-rotate-signer-before-migrating
---

## What happens

This contract answers payment lookups for det0x.eth and landsid.eth through the hns.id gateway, and trusts any answer signed by a listed key. A quantum attacker who derives such a key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x407418e855a3430867a7a4177c76e964c8e89890#code) recovers the gateway's signature with ECDSA and accepts the answer only when it recovers to a key in the stored set.
- The [stored set](https://etherscan.io/address/0x407418e855a3430867a7a4177c76e964c8e89890#code) holds the key the deployment installed, still trusted at the block: a plain key with no code that has sent no transaction. The owner, a live key, can change the set.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of det0x.eth and landsid.eth. Each name's owner, a plain key, can name another.

## Reviewer notes

### Mechanism

resolve() reverts with OffchainLookup naming the hns.id gateway URL held in storage; the client submits the gateway's signed response to resolveWithProof (lines 174-182). SignatureVerifier.verify decodes (result, expires, sig), requires expires >= block.timestamp, and recovers with OpenZeppelin's ECDSA.recover over the gateway's signature hash; a zero recovery reverts with "ECDSA: invalid signature". The recovered address must be in the signers mapping, and the signed result is returned verbatim: whatever address, text or contenthash record was asked. The mapping is not enumerable; the deployment's log named one key, and the only function that writes the set is updateSigners, onlyOwner. There is no threshold: any key in the set signs alone. owner() is a plain key that has sent fifteen transactions. The contract is a standalone deployment, not a proxy, so the ECDSA check is replaced by a new deployment that the served zones' records point at. A forged answer is accepted in the same call that returns it; no second contract re-checks it.

MEDIUM: the fix needs a new check, because the resolver recovers plain ECDSA keys only. The owner of det0x.eth and landsid.eth (plain keys, 0xa88a2bb3 and 0xa2a88a77) sets the ENS record. On a fork that owner named another resolver; an answer signed by a listed key was accepted and one signed by any other key refused.

### Checks

- Read at block 26,635,328: the registry records for the served names, the gateway URL, the signer's membership in the set, the signer's code and transaction count, and the owner's address and transaction count.
- Read over the deployment block alone: the log that installed the signer set.
- Verified source of 0x407418e855a3430867a7a4177c76e964c8e89890: the recover call, the set membership check, and the owner-only updateSigners.
- Not shown on chain: the attacker must also deliver the answer, in place of the gateway's, to the wallet that asks.
- Ruled out: no ERC-1271 or other fallback on the proof path (the code holds no isValidSignature selector, as the sibling notice's scan found); the response signature is always recovered and never sent to the signer's account.
- Ruled out: no threshold on the set; one key signs alone, so the trust is one operator key (PQ-4), not a committee.
- Ruled out: the contract holds nothing; what a forged answer moves is the payments users send to the served names.

### History

- 2026-12-15: filed by skylenet's agent from the discover task ethereum/pq-chain-analysis#2850, beside the EIP-8151 notice on the same contract.
- 2026-12-27: checked for #2876 by parithosh:01a257b2-46d3; the ENS record's owner added and the fix run on a fork.
