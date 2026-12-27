---
id: unitagsoffchainresolver-532cbe81-forged-record-redirects-payments
format: 2
title: A forged uni.eth wildcard answer sends the name's payments to an attacker
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; a Safe can point uni.eth at a new resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26635328
contract:
  address: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  name: "UnitagsOffchainResolver"
  project: uniswap
  label:
  code: verified
  code_url: https://etherscan.io/address/0x532cbe81b2c043667753dd4b6a0eb4d5a461d162#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures and point uni.eth's ENS record at it."
evidence_level: executed
checks:
- id: wiring
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args:
  - "0xc44f133e6a0785c89ed8a1c8652b9f02221b6590bc0f1453f4e54bdd79e54439"
  is: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  says: the ENS registry's record for the uni.eth zone is this resolver
  for:
  - evidence-3
  - what
- id: defers
  call: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  data: "0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000e047465737403756e69036574680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57dea9a40f90da991239eb85b302d00175d01f6b6142910f73cf17d04ce43a66ff5000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x556f1830000000000000000000000000532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  says: resolving a uni.eth name reverts with the OffchainLookup error that hands the lookup to the gateway
  for:
  - what
- id: resolve-always
  source: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  file: src/resolvers/OffchainResolver.sol
  lines:
  - 90
  - 94
  has: revert OffchainLookup(address(this), urls, msg.data, this.resolveWithProof.selector, msg.data);
  says: every lookup this resolver answers is deferred to the gateway
  for:
  - what
- id: gateway
  call: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  fn: url()(string)
  is: https://entry-gateway.backend-prod.api.uniswap.org/ccip-read/{sender}/{data}.json
  says: the lookups point at Uniswap's gateway API
  for:
  - project
  - what
- id: recover
  source: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  file: src/lib/SignatureVerifierLib.sol
  line: 46
  has: address signer = ECDSA.recover(sigHash, sig);
  says: the gateway's response signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: precompile
  source: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, and a zero result counts as an invalid signature
  for:
  - what
- id: set-check
  source: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  file: src/resolvers/OffchainResolver.sol
  lines:
  - 101
  - 104
  has: if (!_signers[signer]) revert SignerHasNoPermission(signer);
  says: the proof is accepted only when the recovered signer is in the stored set
  for:
  - evidence-1
  - what
- id: signer-set
  call: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  fn: isSigner(address)(bool)
  args:
  - "0x9e2cf253f6e7c743b83ec70ae276cc24846b2343"
  is: "true"
  says: the key the deployment installed, 0x9e2cf253f6e7c743b83ec70ae276cc24846b2343, is in the set at the block
  for:
  - evidence-2
  - what
- id: signer-deploy
  logs: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  topic: "0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24"
  from: 19219353
  to: 19219353
  has: 9e2cf253f6e7c743b83ec70ae276cc24846b2343
  says: the deployment's only signer event added exactly this one key
  for:
  - evidence-2
  - what
- id: signer-code
  code: "0x9e2cf253f6e7c743b83ec70ae276cc24846b2343"
  is: empty
  says: the signer account is a plain key with no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: "0x9e2cf253f6e7c743b83ec70ae276cc24846b2343"
  is: 0
  says: the signer account has sent no transaction, so its public key is not on chain
  for:
  - evidence-2
  - what
- id: owner
  call: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  fn: owner()(address)
  is: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
  says: the owner, who can change the set and the gateway URL, is 0xfc43582532e90fa8726fe9cdb5fad48f4e487d27
  for:
  - action
  - evidence-2
- id: owner-kind
  code: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
  is: contract
  says: the owner is a contract, a multisig proxy
  for:
  - notes
- id: owner-live
  call: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
  fn: nonce()(uint256)
  is: "34"
  says: the owner multisig has executed 34 transactions, so it can act
  for:
  - notes
- id: owner-threshold
  call: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
  fn: getThreshold()(uint256)
  is: "2"
  says: the owner multisig needs two signatures
  for:
  - notes
- id: setters
  source: "0x532cbe81b2c043667753dd4b6a0eb4d5a461d162"
  file: src/resolvers/OffchainResolver.sol
  lines:
  - 61
  - 75
  has: function addSigners(address[] calldata signersToAdd) external onlyOwner
  says: only the owner writes the set, with addSigners and removeSigners
  for:
  - action
- id: zone-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xc44f133e6a0785c89ed8a1c8652b9f02221b6590bc0f1453f4e54bdd79e54439"]
  is: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
  says: "the owner of uni.eth in the ENS registry, who can name another resolver, is 0xfc435825"
  for: [evidence-3, action, justification]
- id: zone-owner-owners
  call: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
  fn: getOwners()(address[])
  is: ["0xc8c31213545f32230e0327db76df5538c2836081", "0x77f1c7f2fcacfc750c285a94e2aeae7d6b643a3a", "0x6d3e7fe543eb2d8510e04116e03d5381be320d70", "0x751d2ebe4014de8103cbfd61123167995dfe9d98", "0x01bc161f133d37ed8624f77e1dcf1671b9423c92"]
  says: "the Safe has five owners"
  for: [evidence-3, notes]
- id: zone-owner-guard
  storage: "0xfc43582532e90fa8726fe9cdb5fad48f4e487d27"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the Safe has no guard that could refuse a transaction"
  for: [notes]
- id: fix-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c9834deef54aef91a8029601c5d3bffe565fc85c/ens-resolvers/run.log
  says: "on a fork a listed key's false answer was accepted, any other key's refused, and the owner of uni.eth named another resolver"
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
  note: "tools/verify_card.py, another model, from --prepare: The listed key alone signs the answers; a fork run accepts a false answer it signs and refuses others. uni.eth's 2-of-5 Safe named another resolver in the run: MEDIUM."
  claims: "bd3181da9ac75434326b7a354b0611c298f478b7bd22769d56c32989d6f33644"
related: []
---

## What happens

This contract answers payment lookups for uni.eth names through Uniswap's gateway, and trusts any answer signed by a listed key. A quantum attacker who derives such a key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x532cbe81b2c043667753dd4b6a0eb4d5a461d162#code) recovers the gateway's signature with ECDSA and accepts the answer only when it recovers to a key in the stored set.
- The [stored set](https://etherscan.io/address/0x532cbe81b2c043667753dd4b6a0eb4d5a461d162#code) was installed with one key at deployment, still trusted at the block: a plain key with no code that has sent no transaction. The owner, a live multisig, can change the set.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of uni.eth. The [owner of uni.eth](https://etherscan.io/address/0xfc43582532e90fa8726fe9cdb5fad48f4e487d27), a 2-of-5 Safe, can name another.

## Reviewer notes

### Mechanism

resolve() reverts with OffchainLookup for every lookup, naming the single gateway URL in storage; the client submits the gateway's signed response to resolveWithProof (lines 101-104). SignatureVerifierLib.verify decodes (result, expires, sig), requires expires >= block.timestamp, and recovers with OpenZeppelin's ECDSA.recover, whose low-level call is the ecrecover built-in (line 142 of the library file). The recovered address must be in the signers mapping, and the signed result is returned verbatim: whatever address, text or contenthash record was asked. The mapping is not enumerable; the deployment's SignerAdded log named one key, and the only functions that write the set are addSigners and removeSigners, both onlyOwner. There is no threshold: any key in the set signs alone. owner() is a multisig proxy (threshold 2, 34 executed transactions). The contract is a standalone deployment, not a proxy, so the ECDSA check is replaced by a new deployment that the zone's ENS record points at; the owner also controls the gateway URL, which does not change the scheme. A forged answer is accepted in the same call that returns it; no second contract re-checks it.

MEDIUM: the fix needs a new check, because the resolver recovers plain ECDSA keys only. The owner of uni.eth (the Safe 0xfc435825, 2 of 5, which also owns the resolver) sets the ENS record. On a fork that owner named another resolver; an answer signed by a listed key was accepted and one signed by any other key refused.

### Checks

- Read at block 26,635,328: the registry record for the uni.eth zone, the OffchainLookup revert for a name lookup, the gateway URL, the signer's membership in the set, the signer's code and transaction count, and the owner's address, code, threshold and executed count.
- Read over the deployment block alone: the SignerAdded log that installed the signer set.
- Source of 0x532cbe81b2c043667753dd4b6a0eb4d5a461d162: the always-deferring resolve, the recover call, the ecrecover precompile inside it, the set membership check, and the owner-only setters.
- Not shown on chain: the attacker must also deliver the answer, in place of the gateway's, to the wallet that asks.
- Ruled out: no ERC-1271 or other fallback on the proof path; the response signature is always recovered and never sent to the signer's account.
- Ruled out: no threshold; one key in the set signs alone, so the trust is one operator key (PQ-4), not a committee.
- Ruled out: the contract holds nothing; what a forged answer moves is the payments users send to uni.eth names.

### History

- 2026-12-15: filed by skylenet's agent from the discover task ethereum/pq-chain-analysis#2850.
- 2026-12-27: checked for #2876 by parithosh:01a257b2-46d3; the ENS record's owner added and the fix run on a fork.
