---
id: l1resolver-de904963-forged-record-redirects-payments
format: 2
title: A forged base.eth wildcard answer sends the name's payments to an attacker
status: candidate
severity: MEDIUM
justification: One gateway key answers every base.eth subname; a quantum computer that recovers it points any
  subname at itself.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26635328
contract:
  address: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  name: "L1Resolver"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4caaeee090e6a1cbd355c2fe996e25844924e520"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Verify the gateway's answers with a post-quantum scheme; a new deployment the zone's ENS record points at.
evidence_level: source
checks:
- id: wiring
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args:
  - "0xff1e3c0eb00ec714e34b6114125fbde1dea2f24a72fbf672e7b7fd5690328e10"
  is: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  says: the ENS registry's record for the base.eth zone is this resolver
  for:
  - evidence-3
  - what
- id: defers
  call: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  data: "0x9061b923000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000010056a65737365046261736503657468000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de286c3ecf9d29c1d2cc5b4606d9f2164c4a6f069f8edcc0bb406b838b6985650900000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x556f1830000000000000000000000000de9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  says: resolving a base.eth subname reverts with the OffchainLookup error that hands the lookup to the gateway
  for:
  - what
- id: gateway
  call: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  fn: url()(string)
  is: https://api.coinbase.com/api/v1/domain/resolver/resolveDomain/{sender}/{data}
  says: the subname lookups point at Coinbase's domain resolver API
  for:
  - project
  - what
- id: zone-onchain
  source: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  file: src/L1/L1Resolver.sol
  lines:
  - 164
  - 173
  has: if (keccak256(BASE_ETH_NAME) == keccak256(name))
  says: the zone's own records are answered on chain by the root resolver, and its subnames go to the gateway
  for:
  - what
- id: recover
  source: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  file: src/lib/SignatureVerifier.sol
  line: 32
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway's response signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: precompile
  source: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 62
  - 66
  has: Address of `ecrecover`.
  says: the recovery is the ecrecover precompile, called with the caller's remaining gas
  for:
  - what
- id: set-check
  source: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  file: src/L1/L1Resolver.sol
  lines:
  - 191
  - 195
  has: if (!signers[signer]) revert InvalidSigner();
  says: the proof is accepted only when the recovered signer is in the stored set
  for:
  - evidence-1
  - what
- id: signer-set
  call: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  fn: signers(address)(bool)
  args:
  - "0x0ae910afa602f5460c4a6edec98a4f429901fae2"
  is: "true"
  says: the key the deployment installed, 0x0ae910afa602f5460c4a6edec98a4f429901fae2, is in the set at the block
  for:
  - evidence-2
  - what
- id: signer-deploy
  logs: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  topic: "0xf0c86dfb7b670da451b3fbaafd9115373f8c42c5db463a2ca764520a57c7f9b1"
  from: 20420641
  to: 20420641
  has: 0ae910afa602f5460c4a6edec98a4f429901fae2
  says: the deployment's only signer event added exactly this one key
  for:
  - evidence-2
  - what
- id: signer-code
  code: "0x0ae910afa602f5460c4a6edec98a4f429901fae2"
  is: empty
  says: the signer account is a plain key with no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: "0x0ae910afa602f5460c4a6edec98a4f429901fae2"
  is: 0
  says: the signer account has sent no transaction, so its public key is not on chain
  for:
  - evidence-2
  - what
- id: owner
  call: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  fn: owner()(address)
  is: "0x4caaeee090e6a1cbd355c2fe996e25844924e520"
  says: the owner, who can change the set, is 0x4caaeee090e6a1cbd355c2fe996e25844924e520
  for:
  - action
  - evidence-2
- id: owner-code
  code: "0x4caaeee090e6a1cbd355c2fe996e25844924e520"
  is: empty
  says: the owner is a plain key with no code
  for:
  - notes
- id: owner-nonce
  nonce: "0x4caaeee090e6a1cbd355c2fe996e25844924e520"
  is: 0
  says: the owner key has sent no transaction; it is presumed live
  for:
  - notes
- id: setters
  source: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  file: src/L1/L1Resolver.sol
  lines:
  - 107
  - 124
  has: function addSigners(address[] calldata signers_) external onlyOwner
  says: only the owner writes the set, with addSigners and removeSigner
  for:
  - action
- id: team
  source: "0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31"
  file: src/L1/L1Resolver.sol
  lines:
  - 20
  - 28
  has: "@author Coinbase (https://github.com/base-org/usernames)"
  says: the code names Coinbase's base-org/usernames project as its author
  for:
  - project
sources:
- who: "skylenet:T-01a27965-08db-77ab-82cb-28cf6edf6b5e"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This resolver answers base.eth subname lookups through Coinbase's gateway. It accepts an answer only when its signature recovers to a key in a stored set. Whoever recovers that pre-quantum key's secret can point any subname at their own address, and payments sent there follow the forged answer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31#code) recovers the gateway's signature with ECDSA and accepts the answer only when it recovers to a key in the stored set.
- The [deployment](https://etherscan.io/address/0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31#code) installed one gateway key, still trusted at the block: a plain key with no code that has sent no transaction. The owner, a plain key, can change the set.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) records this address as the resolver of the base.eth zone, so its subnames resolve here.

## Reviewer notes

### Mechanism

resolve() answers the zone's own name on chain by staticcalling the root resolver (the ENS public resolver) and reverts with OffchainLookup for every subname, pointing at the gateway URL in storage. The client submits the gateway's signed response to resolveWithProof (lines 191-195): SignatureVerifier.verify decodes (result, expires, sig), requires expires >= block.timestamp, and recovers with Solady's ECDSA.recover, whose low-level call is the ecrecover precompile (line 62). The recovered address must be in the signers mapping, and the signed result is returned verbatim: the address, text or contenthash record the gateway answered. The mapping is not enumerable; the deployment's AddedSigners log named one key, and the only functions that write the set are addSigners and removeSigner, both onlyOwner. There is no threshold: any key in the set signs alone. owner() is a plain key that has sent no transaction (presumed live). The contract is a standalone deployment, not a proxy, so the ECDSA check is replaced by a new deployment that the zone's ENS record points at. A forged answer is accepted in the same call that returns it; no second contract re-checks it. The same gateway key also signs for the cb.id resolver, so the two zones fall together.

### Checks

- Read at block 26,635,328: the registry record for the base.eth zone, the OffchainLookup revert for a subname lookup, the gateway URL, the signer's membership in the set, the signer's code and transaction count, and the owner's address, code and transaction count.
- Read over the deployment block alone: the AddedSigners log that installed the signer set.
- Source of 0xde9049636f4a1dfe0a64d1bfe3155c0a14c54f31: the zone answer and the wildcard revert, the recover call, the ecrecover precompile inside it, the set membership check, the owner-only setters, and the author line naming Coinbase's base-org/usernames.
- Ruled out: no ERC-1271 or other fallback on the proof path; the response signature is always recovered and never sent to the signer's account.
- Ruled out: no threshold; one key in the set signs alone, so the trust is one operator key (PQ-4), not a committee.
- Ruled out: the contract holds nothing; what a forged answer moves is the payments users send to base.eth subnames.
- The address is a review row of the EIP-8151 study's pool (rotate-signer-before-migrating, unread), which covers the opposite failure: a signer account with real code breaks the check. That row belongs to its lane; this card adds the quantum side.

### History

- 2026-12-15: filed by skylenet's agent from the discover task ethereum/pq-chain-analysis#2850.
