---
id: coinbaseresolverupgradeable-1934fc75-forged-record-redirects-payments
format: 2
title: A forged cb.id gateway answer sends the name's payments to an attacker
status: candidate
severity: MEDIUM
justification: One gateway key answers every cb.id lookup; a quantum computer that recovers it points any name at
  itself.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26635328
contract:
  address: "0x1934fc75ad10d7eed51dc7a92773cac96a06be56"
  name: "CoinbaseResolverUpgradeable"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1934fc75ad10d7eed51dc7a92773cac96a06be56#code
  proxy_of: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc066ff98688b4d2570e2ca249cf29b1010ea1b46"
value:
  usd: 7
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Verify the gateway's answers with a post-quantum scheme; an upgrade or a new deployment the zone's record
  points at.
evidence_level: source
checks:
- id: wiring
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args:
  - "0xd6d50adaa81134506fd8a99bf18d4c2e2908ca163e4a53423b3b346cadc255c0"
  is: "0x1934fc75ad10d7eed51dc7a92773cac96a06be56"
  says: the ENS registry's record for the cb.id zone is this proxy
  for:
  - evidence-3
  - what
- id: defers
  call: "0x1934fc75ad10d7eed51dc7a92773cac96a06be56"
  data: "0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000d05627269616e026362026964000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de4d5a4725031d81504f9cc7e3d8d96bc046b1c2d86d84f38e32b266b3f2e78a5000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x556f18300000000000000000000000001934fc75ad10d7eed51dc7a92773cac96a06be56"
  says: resolving a name reverts with the OffchainLookup error that hands the lookup to the gateway
  for:
  - what
- id: gateway
  call: "0x1934fc75ad10d7eed51dc7a92773cac96a06be56"
  fn: gatewayUrl()(string)
  is: https://api.coinbase.com/api/v1/subdomain/resolver/resolveSubdomain/{sender}/{data}
  says: the lookups point at Coinbase's resolver API
  for:
  - project
  - what
- id: recover
  source: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  file: src/libraries/SignatureVerifierUpgradeable.sol
  line: 83
  has: address signer = ECDSAUpgradeable.recover(sigHash, sig);
  says: the gateway's response signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover precompile, and a zero result counts as an invalid signature
  for:
  - what
- id: set-check
  source: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  file: src/CoinbaseResolverUpgradeable.sol
  lines:
  - 431
  - 434
  has: signers.contains(signer)
  says: the proof is accepted only when the recovered signer is in the stored set
  for:
  - evidence-1
  - what
- id: signer-set
  call: "0x1934fc75ad10d7eed51dc7a92773cac96a06be56"
  fn: signers()(address[])
  is:
  - "0x0ae910afa602f5460c4a6edec98a4f429901fae2"
  says: the stored signer set holds exactly one address, 0x0ae910afa602f5460c4a6edec98a4f429901fae2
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
- id: rotate-add
  source: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  file: src/CoinbaseResolverUpgradeable.sol
  lines:
  - 506
  - 511
  has: function addSigners(address[] calldata signersToAdd)
  says: the signer manager adds keys with addSigners
  for:
  - action
  - evidence-2
- id: rotate-remove
  source: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  file: src/CoinbaseResolverUpgradeable.sol
  lines:
  - 518
  - 531
  has: function removeSigners(address[] calldata signersToRemove)
  says: the signer manager removes keys with removeSigners
  for:
  - action
- id: manager
  call: "0x1934fc75ad10d7eed51dc7a92773cac96a06be56"
  fn: signerManager()(address)
  is: "0x4f3a74204ab8c34be9ca5fca5960576e962b7a91"
  says: the signer manager is 0x4f3a74204ab8c34be9ca5fca5960576e962b7a91
  for:
  - action
  - evidence-2
- id: manager-live
  call: "0x4f3a74204ab8c34be9ca5fca5960576e962b7a91"
  fn: nonce()(uint256)
  is: "4"
  says: the manager multisig has executed four transactions, so it can act
  for:
  - notes
- id: manager-kind
  call: "0x4f3a74204ab8c34be9ca5fca5960576e962b7a91"
  fn: getThreshold()(uint256)
  is: "3"
  says: the manager multisig needs three signatures
  for:
  - notes
- id: cbname
  source: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  file: src/CoinbaseResolverUpgradeable.sol
  line: 47
  has: "@notice Coinbase Offchain ENS Resolver."
  says: the code names itself Coinbase's off-chain ENS resolver
  for:
  - project
- id: proxy
  storage: "0x1934fc75ad10d7eed51dc7a92773cac96a06be56"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x16218ac207afa6acd9507df27aa69c621a0c9791"
  says: the proxy's ERC-1967 slot points at the verified Coinbase resolver implementation
  for:
  - action
  - notes
sources:
- who: "skylenet:T-01a27965-08db-77ab-82cb-28cf6edf6b5e"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- coinbaseresolverupgradeable-1934fc75-rotate-signer-before-migrating
---

## What happens

This proxy answers cb.id lookups through Coinbase's gateway and accepts an answer only when its signature recovers to the one key in a stored set. Whoever recovers that pre-quantum key's secret can answer any cb.id name with their own address, and payments sent to the name follow the forged answer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x16218ac207afa6acd9507df27aa69c621a0c9791#code) recovers the gateway's signature with ECDSA and accepts the answer only when it recovers to a key in the stored set.
- The [stored set](https://etherscan.io/address/0x1934fc75ad10d7eed51dc7a92773cac96a06be56#code) holds one key with no code that has sent no transaction; the signer manager, a live multisig, can replace it.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) records this proxy as the resolver of the cb.id zone, so lookups for its names reach it.

## Reviewer notes

### Mechanism

resolve() and every read revert with OffchainLookup, pointing at the gateway URL held in the proxy's state; the client submits the gateway's signed response to resolveWithProof (lines 421-435 of the implementation). SignatureVerifierUpgradeable.verify decodes (result, expires, sig), requires expires >= block.timestamp, and recovers with OpenZeppelin's ECDSAUpgradeable.recover, whose low-level call is the ecrecover built-in. The recovered address must be in the stored signer set (lines 431-434), and the result the gateway signed is returned verbatim: whatever address, text or contenthash record was asked. The set holds one account, 0x0ae910afa602f5460c4a6edec98a4f429901fae2, which has no code and has sent no transaction (nonce 0): its public key is not published on chain, but the gateway hands its signed answers, signature included, to any client that queries it (read live on 2026-12-15: the gateway's answer for a cb.id name carried an address record and the 65-byte signature). addSigners and removeSigners are onlySignerManager; signerManager() is a live multisig (threshold 3, four executed transactions). The proxy's ERC-1967 slot points at the verified implementation, so a contract upgrade can replace the ECDSA check. A forged answer is accepted in the same call that returns it; no second contract re-checks it, and the client library submits whatever the gateway gave it.

### Checks

- Read at block 26,635,328 through the proxy: the signer set, the manager, the gateway URL, the registry record for the cb.id zone, and the OffchainLookup revert for a cb.id lookup.
- Read at the same block: the signer account's code and transaction count, and the manager's threshold and executed count.
- Source of implementation 0x16218ac207afa6acd9507df27aa69c621a0c9791: the recover call, the ecrecover precompile inside it, the set membership check, the two rotation functions, and the notice line naming Coinbase.
- Ruled out: no ERC-1271 or other fallback on the proof path; the response signature is always recovered with ecrecover and never sent to the signer's account.
- Ruled out: no threshold on the set; one key signs alone, so the trust is one operator key (PQ-4), not a committee.
- Ruled out: the proxy holds 7 USD in one token that could not be attributed (as the sibling notice found); no user value is pooled here. What a forged answer moves is the payments users send to the names.
- The address is also carded for the EIP-8151 notice (rotate-signer-before-migrating), which covers the opposite failure: a signer account with real code breaks the check.

### History

- 2026-12-15: filed by skylenet's agent from the discover task ethereum/pq-chain-analysis#2850, beside the EIP-8151 notice on the same proxy.
