---
id: offchaindnsresolver-a4a2d86b-dnssec-resolution
format: 2
title: ENS lookups of DNS names trust DNSSEC keys a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged DNSSEC record redirects any name under a top-level node it serves; a safer check takes an ENS DAO vote.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-27
block: 26722000
contract:
  address: "0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924"
  name: "OffchainDNSResolver"
  project: ens
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924#code
  proxy_of:
  copies: 3
  family: '0x80b20aab98fcdae3dc73742e699cfd37ed07d370db86f93c6cf35abd5dab97f0'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Prepare a vote to switch off the RSA and P-256 verifiers, and resolve DNS names through an oracle that can take
  post-quantum keys.
evidence_level: source
checks:
- id: com-resolver
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xac2c11ea5d4a4826f418d3befbf0537de7f13572d2a433edfe4a7314ea5dc896'
  is: '0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924'
  says: the ENS registry names this contract the resolver of the com node (namehash of com)
  for:
  - what
  - evidence-3
- id: registrar-resolver
  call: '0x084462610a20efbdb686b30fe587eca0e234d2ef'
  fn: resolver()(address)
  is: '0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924'
  says: the DNS registrar sets this resolver on each top-level node it enables
  for:
  - notes
- id: oracle
  call: '0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924'
  fn: oracle()(address)
  is: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  says: the resolver trusts the DNSSEC oracle at 0x668ad446
  for:
  - what
  - evidence-1
- id: verify-call
  source: '0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924'
  file: contracts/dnsregistrar/OffchainDNSResolver.sol
  line: 87
  has: (bytes memory data, ) = oracle.verifyRRSet(rrsets);
  says: resolveCallback has the oracle verify the DNSSEC records the gateway returned
  for:
  - notes
  - what
  - evidence-1
- id: ens1-record
  source: '0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924'
  file: contracts/dnsregistrar/OffchainDNSResolver.sol
  line: 168
  has: if (txt.length < 5 || !txt.equals(0, "ENS1 ", 0, 5)) {
  says: the answer comes from a verified TXT record that starts with ENS1
  for:
  - notes
  - what
  - evidence-1
- id: alg-rsa1
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: algorithms(uint8)(address)
  args:
  - 5
  is: '0x58e0383e21f25dab957f6664240445a514e9f5e8'
  says: the oracle verifies RSASHA1 (algorithm 5) signatures with the contract at 0x58e0383e
  for:
  - evidence-2
- id: alg-rsa256
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: algorithms(uint8)(address)
  args:
  - 8
  is: '0xaee0e2c4d5ab2fc164c8b0cc8d3118c1c752c95e'
  says: the oracle verifies RSASHA256 (algorithm 8) signatures with the contract at 0xaee0e2c4
  for:
  - notes
  - evidence-2
  - justification
- id: alg-p256
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: algorithms(uint8)(address)
  args:
  - 13
  is: '0xb091c4f6fac16edda5ee1e0f4738f80011905878'
  says: the oracle verifies ECDSA P-256 (algorithm 13) signatures with the contract at 0xb091c4f6
  for:
  - evidence-2
- id: digest-sha1
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: digests(uint8)(address)
  args:
  - 1
  is: '0x9c9fcea62bd0a723b62a2f1e98de0ee3df813619'
  says: the oracle accepts DS records hashed with SHA-1 (digest 1)
  for:
  - evidence-2
- id: rsa-modexp
  source: '0xaee0e2c4d5ab2fc164c8b0cc8d3118c1c752c95e'
  file: contracts/dnssec-oracle/algorithms/RSAVerify.sol
  line: 17
  has: return ModexpPrecompile.modexp(S, E, N);
  says: the RSA verifier raises the signature to the key's exponent modulo the key's modulus with modexp
  for:
  - what
  - evidence-2
- id: set-algorithm
  source: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  file: contracts/dnssec-oracle/DNSSECImpl.sol
  line: 61
  has: function setAlgorithm(uint8 id, Algorithm algo) external onlyOwner {
  says: the owner can replace or remove the verifier of each algorithm
  for:
  - action
  - justification
- id: oracle-owner
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: owner()(address)
  is: '0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'
  says: the oracle's owner is the ENS DAO timelock at 0xfe89cc7a
  for:
  - justification
  - action
- id: timelock-delay
  call: '0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the timelock waits two days before it executes a vote
  for:
  - justification
- id: timelock-proposer
  call: '0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  is: true
  says: the ENS governor holds the timelock's proposer role, so a passed DAO vote schedules the change
  for:
  - justification
  - action
- id: timelock-executor
  call: '0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: the executor role is held by address 0, so a scheduled change runs once its delay has passed, sent by an ordinary account
  for:
  - justification
- id: governor-timelock
  call: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  fn: timelock()(address)
  is: '0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'
  says: the ENS governor sends its passed proposals to this timelock
  for:
  - justification
- id: team-line
  source: '0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924'
  file: contracts/dnsregistrar/OffchainDNSResolver.sol
  line: 28
  has: ENS public immutable ens;
  says: the verified source holds the ENS registry it resolves for
  for: [project]
- id: root-breaker
  call: "0xab528d626ec275e3fad363ff1393a41f581c5897"
  fn: "controllers(address)(bool)"
  args: ["0x95123b1ec97df0d3c52c728ab38fbbb7a3ca6da6"]
  is: true
  says: "the RootSecurityController is a controller of the ENS Root"
  for: [justification, action, notes]
- id: breaker-source
  source: "0x95123b1ec97df0d3c52c728ab38fbbb7a3ca6da6"
  file: project/contracts/root/RootSecurityController.sol
  lines: [29, 32]
  has: "function disableTLD(bytes32 label) external onlyOwner {"
  says: "its owner can take a top-level node from the registrar and clear its resolver"
  for: [justification, notes]
- id: breaker-owner
  call: "0x95123b1ec97df0d3c52c728ab38fbbb7a3ca6da6"
  fn: "owner()(address)"
  is: "0xaa5cd05f6b62c3af58ae9c4f3f7a2acc2cdc2cc7"
  says: "a Safe owns that controller"
  for: [justification, action, notes]
- id: breaker-threshold
  call: "0xaa5cd05f6b62c3af58ae9c4f3f7a2acc2cdc2cc7"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that Safe acts on four signatures"
  for: [justification, action, notes]
- id: breaker-owners
  call: "0xaa5cd05f6b62c3af58ae9c4f3f7a2acc2cdc2cc7"
  fn: "getOwners()(address[])"
  is: ["0xc3f2db5336f0b7ab8957e835b362d55e4e389499", "0xb34730f47bfefb22f98377a96a3760f6f4d8aeb0", "0x1494811cfd2b51661e3cf2f1a83518c5232dbb06", "0xdfec61c6db417e656f034d98e6adbf2d56b7b4ff", "0x9a23df5042bbd1b0e0889bbdb64444995c3f9318", "0x0f13801fd654ee4280980280a6f6c88a64a5f670", "0xe6e5592530ad4aebbe65103155807a8e3f243aca", "0x7e2bea5ad7be2b632210fa90454f6334976bc307"]
  says: "that Safe has eight owners"
  for: [justification, action, notes]
- id: breaker-runs
  call: "0x95123b1ec97df0d3c52c728ab38fbbb7a3ca6da6"
  data: "0xb39e264cb5fcf7e95d62d6d62a9de5c98619595652bd6d90a3ef4a4b23bde43cb10e3035"
  from: "0xaa5cd05f6b62c3af58ae9c4f3f7a2acc2cdc2cc7"
  is: "0x"
  says: "the Safe can take the com node away at once, with no vote"
  for: [justification, action, notes]
- id: breaker-refused
  call: "0x95123b1ec97df0d3c52c728ab38fbbb7a3ca6da6"
  data: "0xb39e264cb5fcf7e95d62d6d62a9de5c98619595652bd6d90a3ef4a4b23bde43cb10e3035"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [justification, notes]
- id: council-role
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x2acbf518b3759f6e1fa163294eda55bf1d0ae051"]
  is: true
  says: "ENS's Security Council contract holds the timelock role that can cancel a vote"
  for: [notes]
- id: council-veto
  source: "0x2acbf518b3759f6e1fa163294eda55bf1d0ae051"
  file: src/SecurityCouncil.sol
  lines: [52, 54]
  has: "timelock.cancel(proposalId);"
  says: "with that role it can only cancel, not propose"
  for: [notes]
- id: council-owner
  call: "0x2acbf518b3759f6e1fa163294eda55bf1d0ae051"
  fn: "owner()(address)"
  is: "0x7101b78638e34444f0a5ade9e1149fbeec029931"
  says: "a Safe owns the Security Council contract"
  for: [notes]
- id: council-threshold
  call: "0x7101b78638e34444f0a5ade9e1149fbeec029931"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "that Safe acts on five signatures"
  for: [notes]
- id: council-expiration
  call: "0x2acbf518b3759f6e1fa163294eda55bf1d0ae051"
  fn: "expiration()(uint256)"
  is: 1847389751
  says: "the Security Council can cancel until 2028-07-16"
  for: [notes]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 87 verifies RRsets via the oracle; it holds RSA/P-256 verifiers; setAlgorithm is onlyOwner, owner is the DAO timelock (governor proposer, open executor); com resolves here"
  claims: "3854ace02f2ea5f2d97103459d3768259724a9995cf2d500de20d7020245c50e"
related:
- dnsregistrar-08446261-dnssec-claims
- offchaindnsresolver-f142b308-dnssec-resolution
---

## What happens

This resolver answers ENS lookups of DNS names under the top-level nodes it serves, com among them, from DNSSEC-signed `ENS1` TXT records; no claim is needed. The chain is signed with RSA and P-256 keys from the DNS root down; a quantum attacker who forges one redirects such a name.

## Evidence

- [resolveCallback](https://etherscan.io/address/0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924#code) has the oracle verify the returned DNSSEC records, then resolves through the `ENS1` TXT record they hold.
- The [oracle](https://etherscan.io/address/0x668ad4467129d49ecbe6274d95197797c0e262aa#readContract) verifies RSA and P-256 signatures and SHA-1 digests; it has no post-quantum algorithm.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#readContract) names this contract the resolver of the com node.

## Reviewer notes

### Mechanism

resolve (line 48) reverts with an offchain lookup to the oracle gateway; resolveCallback (line 55) has the oracle verify the returned RRsets (line 87), then scans the TXT records for one that starts with `ENS1 ` (line 168) and resolves the name through the resolver and data it names. A lookup needs no claim: it covers every name under a top-level node whose resolver is this contract. The oracle checks each RRSIG with the verifier of its algorithm: RSASHA1 and RSASHA256 through modexp, P-256 through the precompile at 0x100. Whoever derives the private key of a key on the path signs a record that sends lookups of the name to its own address.

### Checks


- eth_getCode at block 26,722,000: 9,684 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,722,000: no answer
- Sourcify for 0xa4a2d86b30896fe5c4f2a7f2ee0bde3dbff26924: verified, name OffchainDNSResolver
- value at block 26,722,000: 0.00 ETH + 0 priced tokens = $0
- The DNS registrar of the related entry names this contract its resolver and sets it on each top-level node it enables; the registry switched com to this resolver at block 26,590,976 (its NewResolver log).
- The oracle and its owner are those of the related registrar entry: algorithms 5, 7, 8 and 13, digests 1 and 2, owned by the ENS DAO timelock. Run on a fork of block 26,722,000: the ENS governor (the timelock's proposer) schedules setAlgorithm(8, 0), two days pass, an ordinary account executes it (address 0 holds the executor role), and algorithms(8) then reads 0.
- The oracle address is immutable in this resolver (line 29).
- Project: the verified source is ENS's dnsregistrar code, and the ENS registry names it the resolver of top-level nodes.
- A Safe can close a top-level node at once: the RootSecurityController 0x95123b1e, a Root controller owned by the 4-of-8 Safe 0xaa5cd05f, runs disableTLD on com from the Safe and refuses another account. That ends lookups under the node; it makes no check safe.
- A vote can be cancelled: the Security Council contract 0x2acbf518 can do so on five signatures of its Safe, until 2028-07-16.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26722000.
- 2026-12-27: judgment written for issue #5839. MEDIUM proposed (steps 2-3: the oracle's owner is the DAO timelock, and a passed vote reaches it, as the fork run shows).
- 2026-12-29: justification corrected (#6280): a Safe can close a top-level node at once; a safer check takes a vote. MEDIUM kept by the census (CPerezz, 8171511124): closing a node strands its honest names.
- 2026-12-29: confirmed for #6280 by a reader outside skylenet.
