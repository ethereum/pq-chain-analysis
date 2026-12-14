---
id: coinbaseresolverupgradeable-1934fc75-rotate-signer-before-migrating
format: 2
title: cb.id resolver's gateway signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a gateway signer's account takes real code; the signer manager can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1934fc75ad10d7eed51dc7a92773cac96a06be56'
  name: CoinbaseResolverUpgradeable
  project: coinbase
  code: verified
  code_url: https://etherscan.io/address/0x16218ac207afa6acd9507df27aa69c621a0c9791#code
  proxy_of: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc066ff98688b4d2570e2ca249cf29b1010ea1b46'
value:
  usd: 9
  basis: held
activity: {}
impact: liveness
action: Replace the gateway signer key with addSigners and removeSigners before that signer's account moves to real
  code.
evidence_level: source
checks:
- id: wiring
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xd6d50adaa81134506fd8a99bf18d4c2e2908ca163e4a53423b3b346cadc255c0'
  is: '0x1934fc75ad10d7eed51dc7a92773cac96a06be56'
  says: the ENS registry's record for the cb.id zone is this proxy
  for:
  - evidence-3
  - what
- id: defers
  call: '0x1934fc75ad10d7eed51dc7a92773cac96a06be56'
  data: '0x9061b923000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000007026362026964000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57ded6d50adaa81134506fd8a99bf18d4c2e2908ca163e4a53423b3b346cadc255c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57ded6d50adaa81134506fd8a99bf18d4c2e2908ca163e4a53423b3b346cadc255c000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x556f18300000000000000000000000001934fc75ad10d7eed51dc7a92773cac96a06be56'
  says: resolving a name reverts with the OffchainLookup error that hands the lookup to the gateway
  for:
  - what
- id: gateway
  call: '0x1934fc75ad10d7eed51dc7a92773cac96a06be56'
  fn: gatewayUrl()(string)
  is: https://api.coinbase.com/api/v1/subdomain/resolver/resolveSubdomain/{sender}/{data}
  says: the lookups point at Coinbase's resolver API
  for:
  - project
  - what
- id: recover
  source: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  file: src/libraries/SignatureVerifierUpgradeable.sol
  line: 83
  has: address signer = ECDSAUpgradeable.recover(sigHash, sig);
  says: the gateway's response signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover precompile, and a zero result counts as an invalid signature
  for:
  - justification
  - what
- id: set-check
  source: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  file: src/CoinbaseResolverUpgradeable.sol
  lines:
  - 431
  - 434
  has: signers.contains(signer)
  says: the proof is accepted only when the recovered signer is in the stored set
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  call: '0x1934fc75ad10d7eed51dc7a92773cac96a06be56'
  fn: signers()(address[])
  is:
  - '0x0ae910afa602f5460c4a6edec98a4f429901fae2'
  says: the stored signer set holds exactly one address, 0x0ae910afa602f5460c4a6edec98a4f429901fae2
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x0ae910afa602f5460c4a6edec98a4f429901fae2'
  is: empty
  says: the signer account is a plain key with no code
  for:
  - evidence-2
  - what
- id: rotate-add
  source: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  file: src/CoinbaseResolverUpgradeable.sol
  lines:
  - 506
  - 511
  has: function addSigners(address[] calldata signersToAdd)
  says: the signer manager adds keys with addSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-remove
  source: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  file: src/CoinbaseResolverUpgradeable.sol
  lines:
  - 518
  - 531
  has: function removeSigners(address[] calldata signersToRemove)
  says: the signer manager removes keys with removeSigners
  for:
  - action
  - evidence-2
- id: manager
  call: '0x1934fc75ad10d7eed51dc7a92773cac96a06be56'
  fn: signerManager()(address)
  is: '0x4f3a74204ab8c34be9ca5fca5960576e962b7a91'
  says: the signer manager is 0x4f3a74204ab8c34be9ca5fca5960576e962b7a91
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager-live
  call: '0x4f3a74204ab8c34be9ca5fca5960576e962b7a91'
  fn: nonce()(uint256)
  is: '4'
  says: the manager multisig has executed four transactions, so it can act
  for:
  - notes
- id: manager-kind
  call: '0x4f3a74204ab8c34be9ca5fca5960576e962b7a91'
  fn: getThreshold()(uint256)
  is: '3'
  says: the manager multisig needs three signatures
  for:
  - notes
- id: cbname
  source: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  file: src/CoinbaseResolverUpgradeable.sol
  line: 47
  has: '@notice Coinbase Offchain ENS Resolver.'
  says: the code names itself Coinbase's off-chain ENS resolver
  for:
  - project
- id: proxy
  storage: '0x1934fc75ad10d7eed51dc7a92773cac96a06be56'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x16218ac207afa6acd9507df27aa69c621a0c9791'
  says: the proxy's ERC-1967 slot points at the verified Coinbase resolver implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1934fc75, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Coinbase''s cb.id ENS resolver proxy, running implementation 0x16218ac2 (its own row removed
    as never initialized): a lookup accepts the gateway''s response only on an ECDSA signature recovering into the
    stored signer set, one key-less-code account today, which the signer manager (a live 3-of-n Safe) can extend
    or replace with addSigners and removeSigners. INFORMATIONAL PQ-17 notice, not LOW: if that signer account takes
    real code, lookups fail until the manager rotates the key. Use is by configuration, not traffic: the ENS registry
    names this proxy for cb.id and resolve reverts OffchainLookup to the Coinbase gateway at the block. project
    coinbase from the verified source line and the on-chain gateway URL. whose left empty: the single held token
    could not be attributed. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: resolveWithProof recovers the gateway's signature and requires it to be in the stored set (one codeless key today), the live 3-of-n Safe manager can rotate it, and the ENS registry names this proxy for cb.id"
  claims: "2baa924a52a48a85e3b7e991dd72bbde99e7078069eff65e6abd8bbbce149bdd"
related: []
---

## What happens

This resolver answers cb.id lookups with a signed response from a Coinbase gateway. It accepts a response only when its signature recovers to a key in a stored set, which holds one plain key. If that signer's account takes real code, lookups fail until the signer manager replaces the key.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x16218ac207afa6acd9507df27aa69c621a0c9791#code) recovers the gateway's signature with ECDSA and requires the signer to be in the stored set.
- The [signer manager](https://etherscan.io/address/0x4f3a74204ab8c34be9ca5fca5960576e962b7a91) can replace the set with addSigners and removeSigners; the set holds one key with no code today.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) records this address as the cb.id zone's resolver.

## Reviewer notes

### Mechanism

resolve() and every read revert with OffchainLookup, pointing at the gateway URL held in the proxy's state; the client submits the gateway's signed response to resolveWithProof (lines 421-435). SignatureVerifierUpgradeable.verify decodes (result, expires, sig), requires expires >= block.timestamp, and recovers with OpenZeppelin's ECDSA.recover, whose low-level call is the ecrecover built-in (ECDSAUpgradeable line 152), so it forwards the caller's gas and takes no fixed amount. The recovered address must be in the stored signer set (431-434), an EnumerableSet in this proxy's own storage. addSigners (506-511) and removeSigners (518-531) rewrite the set; both are onlySignerManager, and signerManager() is 0x4F3a74204AB8C34be9Ca5Fca5960576e962b7A91, a Gnosis Safe 1.3.0 proxy (slot 0 holds the Safe 1.3.0 singleton) with threshold 3 and four executed transactions. The set holds one EOA, 0x0ae910AFA602F5460c4A6eDEc98A4F429901fAE2 (no code, no transactions). Under EIP-8151 the precompile returns empty output for an account with real code, so ecrecover gives the zero address, recover reverts with "ECDSA: invalid signature", and the proof call fails; an EIP-7702 delegation still recovers. The write-deferral setters (setAddr, setText, ...) revert with StorageHandledByOffChainDatabase and no function in the source verifies a user's write signature on chain, so only the gateway's response signature is at stake.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 or other fallback for a signer with code: the proof path always recovers with ECDSA and never calls the signer's account (read through resolveWithProof).
- Ruled out: No fixed gas amount: the recovery is the ecrecover built-in inside OpenZeppelin's ECDSA.recover, which forwards the caller's gas, and no gas constant sits in the code.
- Ruled out: Not the re-checked-signature issue: the response signature is verified in the same call that returns the answer, and the client can re-fetch a response signed by a replacement key.
- Ruled out: Nothing fails with nobody migrating: no replay of this address exists in the study's tables (the dossier's scan is empty), and the extra recovery gas on the proof call is the submitting client's own limit.
- Ruled out: The write-deferral path never verifies a signature on chain: the setters revert with StorageHandledByOffChainDatabase and no function in the source accepts a signed write.
- Ruled out: This card covers the proxy address alone; the code behind it is the implementation named in the ERC-1967 slot (read at the block), and the header's facts are the tool's reads through the proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
