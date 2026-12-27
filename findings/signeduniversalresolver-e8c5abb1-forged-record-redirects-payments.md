---
id: signeduniversalresolver-e8c5abb1-forged-record-redirects-payments
format: 2
title: A forged Nodle gateway answer sends the name's payments to an attacker
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; a Safe can point both zones at a new resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26635328
contract:
  address: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  name: "SignedUniversalResolver"
  project: nodle
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe8c5abb10e523bef466b80c24c25ddd79486bf50#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd62f8593a65e9646b0d947ddc2cca427817c164e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures and point the ENS records of nodl.eth and clk.eth at it."
evidence_level: executed
checks:
- id: wiring
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args:
  - "0xea8dada14601fbf9f60dfac7309834e8a27dc3b1fdfd29cc914a66cde324361f"
  is: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  says: the ENS registry names this contract the resolver of nodl.eth
  for:
  - evidence-3
  - what
- id: wiring-2
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args:
  - "0x71691213bee783e965b983e04ea3aac38f8277868655e40363711821e5422940"
  is: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  says: the ENS registry names this contract the resolver of clk.eth
  for:
  - evidence-3
  - what
- id: recover
  source: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  file: src/nameservice/SignedUniversalResolver.sol
  line: 297
  has: address recovered = ECDSA.recover(digest, signature);
  says: resolveWithSig recovers the gateway's EIP-712 signature with ECDSA
  for:
  - evidence-1
  - what
- id: precompile
  source: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: set-check
  source: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  file: src/nameservice/SignedUniversalResolver.sol
  lines:
  - 298
  - 304
  has: if (!isTrustedSigner[recovered]) {
  says: the answer is refused with InvalidSigner unless the recovered address is a trusted signer
  for:
  - evidence-1
  - what
- id: signer-count
  call: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  fn: trustedSignerCount()(uint256)
  is: "1"
  says: one signer is trusted at the block
  for:
  - evidence-2
  - what
- id: signer
  call: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  fn: isTrustedSigner(address)(bool)
  args:
  - "0x728d45b9a81d84dec7b75b5a8c01c42bcc496c43"
  is: "true"
  says: 0x728d45b9a81d84dec7b75b5a8c01c42bcc496c43 is the trusted signer
  for:
  - evidence-2
  - what
- id: signer-code
  code: "0x728d45b9a81d84dec7b75b5a8c01c42bcc496c43"
  is: empty
  says: the trusted signer has no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: "0x728d45b9a81d84dec7b75b5a8c01c42bcc496c43"
  is: 0
  says: the trusted signer has sent no transaction, so its public key is not on chain
  for:
  - evidence-2
  - what
- id: rotate
  source: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  file: src/nameservice/SignedUniversalResolver.sol
  lines:
  - 131
  - 154
  has: function trustSigner(address signer) external onlyOwner {
  says: the owner adds and removes trusted signers with trustSigner and revokeSigner
  for:
  - action
- id: owner
  call: "0xe8c5abb10e523bef466b80c24c25ddd79486bf50"
  fn: owner()(address)
  is: "0xd62f8593a65e9646b0d947ddc2cca427817c164e"
  says: the owner is 0xd62f…c164e
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: "0xd62f8593a65e9646b0d947ddc2cca427817c164e"
  is: 6
  says: the owner key has sent six transactions, so it can act
  for:
  - notes
- id: team
  ref: https://github.com/NodleCode/rollup/blob/5614c66a826e8d7b0f24b145806228c39fce0fdf/src/nameservice/doc/signed-resolver-protocol.md#L11
  says: Nodle's own repository documents this resolver for names on Nodle's L2 NameService
  for:
  - project
- id: nodl-owner-wrapped
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xea8dada14601fbf9f60dfac7309834e8a27dc3b1fdfd29cc914a66cde324361f"]
  is: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  says: "nodl.eth is held in the ENS name wrapper"
  for: [notes]
- id: nodl-owner
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["106091530354660171952036347503165750093276798980653392964679200406125855127071"]
  is: "0xd8b9b76cda174c55459d8163ab3d79fcf71a1bfb"
  says: "the owner of nodl.eth, who can name another resolver, is 0xd8b9b76c"
  for: [evidence-3, action, justification]
- id: clk-owner-wrapped
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0x71691213bee783e965b983e04ea3aac38f8277868655e40363711821e5422940"]
  is: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  says: "clk.eth is held in the ENS name wrapper"
  for: [notes]
- id: clk-owner
  call: "0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401"
  fn: ownerOf(uint256)(address)
  args: ["51296995595488636425956155272184315314353991018314322163154949517603913214272"]
  is: "0xd8b9b76cda174c55459d8163ab3d79fcf71a1bfb"
  says: "the owner of clk.eth, who can name another resolver, is 0xd8b9b76c"
  for: [evidence-3, action, justification]
- id: zone-owner-threshold
  call: "0xd8b9b76cda174c55459d8163ab3d79fcf71a1bfb"
  fn: getThreshold()(uint256)
  is: "2"
  says: "that owner is a Safe that needs 2 approvals"
  for: [evidence-3, notes]
- id: zone-owner-live
  call: "0xd8b9b76cda174c55459d8163ab3d79fcf71a1bfb"
  fn: nonce()(uint256)
  is: "24"
  says: "the Safe has carried out 24 transactions, so its owners can act"
  for: [justification, notes]
- id: zone-owner-guard
  storage: "0xd8b9b76cda174c55459d8163ab3d79fcf71a1bfb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe has no guard that could refuse a transaction"
  for: [notes]
- id: fix-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c9834deef54aef91a8029601c5d3bffe565fc85c/ens-resolvers/run.log
  says: "on a fork a listed key's false answer was accepted, any other key's refused, and the owner of nodl.eth or clk.eth named another resolver"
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
  note: "tools/verify_card.py, another model, from --prepare: The listed key alone signs the answers; a fork run accepts a false answer it signs and refuses others. The 2-of-4 Safe that owns both names named another resolver in the run: MEDIUM."
  claims: "cf56876b4d1a2dc40d48324b71c7eb1a13c4ad424f61af31afcf7241210a0b2d"
related:
- signeduniversalresolver-e8c5abb1-rotate-signer-before-migrating
---

## What happens

This contract answers payment lookups for nodl.eth and clk.eth names through Nodle's gateway, and trusts any answer signed by its one listed key. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithSig](https://etherscan.io/address/0xe8c5abb10e523bef466b80c24c25ddd79486bf50#code) recovers the gateway's signature with ECDSA and accepts the answer only when it recovers to a trusted signer.
- The [trusted set](https://etherscan.io/address/0xe8c5abb10e523bef466b80c24c25ddd79486bf50#code) holds one key: a plain key with no code that has sent no transaction. The owner, a live key, can change it.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of nodl.eth and clk.eth. Their [owner](https://etherscan.io/address/0xd8b9b76cda174c55459d8163ab3d79fcf71a1bfb), a Safe that needs two approvals, can name another.

## Reviewer notes

### Mechanism

The contract serves the domains its allow list names (nodl and clk at deployment) and reverts with OffchainLookup naming the gateway URL in storage. The client submits the gateway's signed response to resolveWithSig (lines 279-304): the response carries the answer and an expiry, the digest is the EIP-712 hash of the name, the request, the result and the expiry, and ECDSA.recover (the ecrecover precompile at line 148 of the library file) recovers the signer, which must be in the isTrustedSigner mapping; the signed result is returned verbatim. trustedSignerCount() is 1 and the trusted signer is a plain key with no code that has sent no transaction. trustSigner and revokeSigner are onlyOwner, with a floor of one trusted signer; owner() is a plain key that has sent six transactions. The contract is a standalone deployment, not a proxy, so the ECDSA check is replaced by a new deployment that the served domains' records point at. A forged answer is accepted in the same call that returns it; no second contract re-checks it.

MEDIUM: the fix needs a new check, because the resolver recovers plain ECDSA keys only. The owner of nodl.eth and clk.eth (the Safe 0xd8b9b76c, 2 of 4) sets the ENS record. On a fork that owner named another resolver; an answer signed by a listed key was accepted and one signed by any other key refused.

### Checks

- Read at block 26,635,328: the registry records for nodl.eth and clk.eth, the trusted signer count and membership, the signer's code and transaction count, and the owner's address and transaction count.
- Source of 0xe8c5abb10e523bef466b80c24c25ddd79486bf50: the recover call, the ecrecover precompile inside it, the trusted-signer check, and the owner-only signer functions.
- A written record pinned to a commit: Nodle's own repository documents this resolver for its L2 NameService names.
- Not shown on chain: the attacker must also deliver the answer, in place of the gateway's, to the wallet that asks.
- Ruled out: no ERC-1271 or other fallback on the proof path; the response signature is always recovered and never sent to the signer's account.
- Ruled out: no threshold; the single trusted signer signs alone, so the trust is one operator key (PQ-4), not a committee.
- Ruled out: the contract holds nothing; what a forged answer moves is the payments users send to the served names.

### History

- 2026-12-15: filed by skylenet's agent from the discover task ethereum/pq-chain-analysis#2850, beside the EIP-8151 notice on the same contract.
- 2026-12-27: checked for #2876 by parithosh:01a257b2-46d3; the ENS record's owner added and the fix run on a fork.
