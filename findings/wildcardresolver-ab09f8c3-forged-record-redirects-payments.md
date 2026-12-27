---
id: wildcardresolver-ab09f8c3-forged-record-redirects-payments
format: 2
title: A forged Celo gateway answer sends the name's payments to an attacker
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; its owner can only swap one ECDSA key for another."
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
action: "Deploy a resolver that checks post-quantum signatures, and point no name at this one."
evidence_level: executed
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
  - evidence-3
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
- id: answer-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4194c06a3f68924f09a74f5c4e16a32474008a76/ens-resolvers/run.log
  says: "on a fork a listed key's false answer was accepted and any other key's refused"
  for: [what, evidence-1, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: The one listed key alone signs the answers; a fork run accepts a false answer it signs and refuses others. The owner can only list other ECDSA keys, so MEDIUM by design."
  claims: "9ba5b2b93d82422d9f1d92aa0be8847ed110f903f033c36f0238c77be345ab82"
related:
- wildcardresolver-ab09f8c3-rotate-signer-before-migrating
---

## What happens

This contract answers payment lookups through a Celo names gateway for any ENS name that picks it as resolver. It trusts any answer signed by its one listed key. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) recovers the gateway's signature with ECDSA and accepts the answer only when it recovers to a key on the current signer list.
- The [list](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) is still the one key the deployment installed: a plain key with no code that has sent no transaction. The owner, a live multisig, can replace it.
- The [gateway URL](https://etherscan.io/address/0xab09f8c3007e526a413e4d72dd84840dbf95720b#code) in storage is the Celo namespace gateway, so the deferred lookups go there.

## Reviewer notes

### Mechanism

resolve() answers on chain only for a name whose own resolver is set in the ENS registry; every other name reverts with OffchainLookup naming the gateway URLs in storage (the Celo namespace gateway). The client submits the gateway's signed response to resolveWithProof (lines 153-164): verify decodes the response, recovers the signer with OpenZeppelin's ECDSA.recover over the EIP-712 hash (the ecrecover precompile at line 148 of the library file), requires expires >= block.timestamp, and checks the recovered address against versionable_signers[signers_version]. The signed result is returned verbatim. The list is at version 1 (slot 6 = 1 at the block), the one key the deployment's SignerChanged log named; any key on the list signs alone, so the trust is one operator key. setSigners is onlyOwner and starts a new version on each call; the owner is a live multisig (threshold 2, 29 executed transactions). The contract is a standalone deployment, not a proxy, so only a new deployment changes the ECDSA check.

MEDIUM, rated by design: the owner can list other keys but none that signs with a post-quantum scheme, and a name that uses this resolver can pick a new one. An answer signed by a listed key was accepted on a fork and one signed by any other key refused.

### Checks

- Read at block 26,635,328: the OffchainLookup revert for an unserved name, the gateway URL from its storage slot, the signer list version, the signer's code and transaction count, and the owner's address, threshold and executed count.
- Read over the deployment block alone: the SignerChanged log that installed the signer list.
- Source of 0xab09f8c3007e526a413e4d72dd84840dbf95720b: the resolve split, the recover call, the ecrecover precompile inside it, the list membership check, and the owner-only setter that bumps the list version.
- Not shown on chain: the attacker must also deliver the answer, in place of the gateway's, to the wallet that asks.
- Use: we know of no name that points here. The registry's NewResolver logs in blocks 16,500,000 to 26,720,000 (Xatu) name it nowhere.
- Ruled out: no ERC-1271 or other fallback on the proof path; the response signature is always recovered and never sent to the signer's account.
- Ruled out: no threshold on the list; one key signs alone, so the trust is one operator key (PQ-4), not a committee.
- Ruled out: the contract holds nothing; what a forged answer moves is the payments users send to the names it serves.

### History

- 2026-12-15: filed by skylenet's agent from the discover task ethereum/pq-chain-analysis#2850, beside the EIP-8151 notice on the same contract.
- 2026-12-27: checked for #2876 by parithosh:01a257b2-46d3; rated by design, as other unused contracts.
