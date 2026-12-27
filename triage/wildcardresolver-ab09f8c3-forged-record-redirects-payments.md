---
id: wildcardresolver-ab09f8c3-forged-record-redirects-payments
format: 2
title: A forged Celo gateway answer sends the name's payments to an attacker
status: candidate
severity: MEDIUM
justification: One gateway key answers the names served here; a quantum computer that recovers it points any of
  them at itself.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26635328
contract:
  address: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  name: "WildcardResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb7b18611b8c51b4b3f400baf09db49e61e0af044"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Verify the gateway's answers with a post-quantum scheme; a new deployment the served zone's record points
  at.
evidence_level: source
checks:
- id: defers
  call: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  data: "0x9061b923000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000012076578616d706c650463656c6f0365746800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de96240d21f3a027ab09b9c045cdf34a6026e551c67135b3f942c56f91fe72203600000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x556f1830000000000000000000000000ab09f8c3007e526a413e4d72dd84840dbf95720b"
  says: a name with no resolver in the registry reverts with the OffchainLookup error that hands the lookup to the
    gateway
  for:
  - what
- id: url
  storage: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  slot: "0x607bca8f7c1c56da874da29cd62c3769b9880d38a258a91fc6dd1cfb6b4d1a8e"
  is: "0x68747470733a2f2f63656c6f2d676174657761792e6e616d6573706163652e6e"
  says: the gateway URL starts with https://celo-gateway.namespace.n
  for:
  - what
- id: recover
  source: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  file: contracts/WildcardResolver.sol
  line: 209
  has: address signer = ECDSA.recover(
  says: verify recovers the signer of the gateway's answer with ECDSA
  for:
  - evidence-1
  - what
- id: precompile
  source: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: set-check
  source: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  file: contracts/WildcardResolver.sol
  line: 159
  has: if (!versionable_signers[signers_version][signer]) {
  says: resolveWithProof checks the recovered address against the current signer list
  for:
  - evidence-1
  - what
- id: version
  storage: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  slot: "0x06"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the signer list is still at version 1, the list the deployment installed
  for:
  - evidence-2
  - what
- id: signer-deploy
  logs: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  topic: "0xaf1646002fe3d76b6c6626b35e84dff5c401d73bc4c00fbdeea2eb595b048a5f"
  from: 24254621
  to: 24254621
  has: 77ed968f322c544ff0da4543c9947d101e82a272
  says: the deployment's SignerChanged log named exactly one key, 0x77ed968f322c544ff0da4543c9947d101e82a272
  for:
  - evidence-2
  - what
- id: signer-code
  code: "0x77ed968f322c544ff0da4543c9947d101e82a272"
  is: empty
  says: the signer account is a plain key with no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: "0x77ed968f322c544ff0da4543c9947d101e82a272"
  is: 0
  says: the signer account has sent no transaction, so its public key is not on chain
  for:
  - evidence-2
  - what
- id: owner
  call: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  fn: owner()(address)
  is: "0xb7b18611b8c51b4b3f400baf09db49e61e0af044"
  says: the owner, who can replace the whole signer list, is 0xb7b18611b8c51b4b3f400baf09db49e61e0af044
  for:
  - action
  - evidence-2
- id: owner-live
  call: "0xb7b18611b8c51b4b3f400baf09db49e61e0af044"
  fn: nonce()(uint256)
  is: "29"
  says: the owner multisig has executed 29 transactions, so it can act
  for:
  - notes
- id: owner-threshold
  call: "0xb7b18611b8c51b4b3f400baf09db49e61e0af044"
  fn: getThreshold()(uint256)
  is: "2"
  says: the owner multisig needs two signatures
  for:
  - notes
- id: setters
  source: "0xab09f8c3007e526a413e4d72dd84840dbf95720b"
  file: contracts/WildcardResolver.sol
  lines:
  - 243
  - 249
  has: function setSigners(address[] memory _signers) public onlyOwner {
  says: only the owner replaces the signer list, and each call starts a new list version
  for:
  - action
sources:
- who: "skylenet:T-01a27965-08db-77ab-82cb-28cf6edf6b5e"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- wildcardresolver-ab09f8c3-rotate-signer-before-migrating
---

## What happens

This resolver answers names with no resolver in the ENS registry through a Celo namespace gateway. It accepts an answer only when its signature recovers to a key on the current list. Whoever recovers that pre-quantum key's secret can point any served name at their own address, and payments follow.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) recovers the gateway's signature with ECDSA and accepts the answer only when it recovers to a key on the current signer list.
- The [list](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) is still the one key the deployment installed: a plain key with no code that has sent no transaction. The owner, a live multisig, can replace it.
- The [gateway URL](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) in storage is the Celo namespace gateway, so the deferred lookups go there.

## Reviewer notes

### Mechanism

resolve() answers on chain only for a name whose own resolver is set in the ENS registry; every other name reverts with OffchainLookup naming the gateway URLs in storage (the Celo namespace gateway). The client submits the gateway's signed response to resolveWithProof (lines 153-164): verify decodes the response, recovers the signer with OpenZeppelin's ECDSA.recover over the EIP-712 hash (the ecrecover precompile at line 148 of the library file), requires expires >= block.timestamp, and checks the recovered address against versionable_signers[signers_version]. The signed result is returned verbatim. The list is at version 1 (slot 6 = 1 at the block), the one key the deployment's SignerChanged log named; any key on the list signs alone, so the trust is one operator key. setSigners is onlyOwner and starts a new version on each call; the owner is a live multisig (threshold 2, 29 executed transactions). The contract is a standalone deployment, not a proxy, so the ECDSA check is replaced by a new deployment that the served zone's record points at. A forged answer is accepted in the same call that returns it; no second contract re-checks it.

### Checks

- Read at block 26,635,328: the OffchainLookup revert for an unserved name, the gateway URL from its storage slot, the signer list version, the signer's code and transaction count, and the owner's address, threshold and executed count.
- Read over the deployment block alone: the SignerChanged log that installed the signer list.
- Source of 0xab09f8c3007e526a413e4d72dd84840dbf95720b: the resolve split, the recover call, the ecrecover precompile inside it, the list membership check, and the owner-only setter that bumps the list version.
- Ruled out: no ERC-1271 or other fallback on the proof path; the response signature is always recovered and never sent to the signer's account.
- Ruled out: no threshold on the list; one key signs alone, so the trust is one operator key (PQ-4), not a committee.
- Ruled out: the contract holds nothing; what a forged answer moves is the payments users send to the names it serves.

### History

- 2026-12-15: filed by skylenet's agent from the discover task ethereum/pq-chain-analysis#2850, beside the EIP-8151 notice on the same contract.
- 2026-12-27: read for #2876 by parithosh:01a257b2-46d3; no name using it was found.

### Questions

- Does any name use this resolver? No ENS record is known to name it: a search of the registry's NewResolver logs in blocks 16,500,000 to 26,720,000 found none, and the traces in blocks 23,500,000 to 26,720,000 hold one call to it, from its deployment. No check here can show that absence, so the entry stays a candidate.
