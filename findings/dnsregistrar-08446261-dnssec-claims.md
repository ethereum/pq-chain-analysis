---
id: dnsregistrar-08446261-dnssec-claims
format: 2
title: ENS claims of DNS names rest on DNSSEC keys a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged DNSSEC chain gives any name under a suffix it serves to the forger; a safer check takes an ENS DAO vote.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-27
block: 26722000
contract:
  address: "0x084462610a20efbdb686b30fe587eca0e234d2ef"
  name:
  project: ens
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x084462610a20efbdb686b30fe587eca0e234d2ef#code
  proxy_of:
  copies: 1
  family:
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
action: Prepare a vote to switch off the RSA and P-256 verifiers, and move DNS claims to an oracle that can take
  post-quantum keys.
evidence_level: bytecode
checks:
- id: com-node
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xac2c11ea5d4a4826f418d3befbf0537de7f13572d2a433edfe4a7314ea5dc896'
  is: '0x084462610a20efbdb686b30fe587eca0e234d2ef'
  says: the ENS registry gives this registrar the com node (namehash of com)
  for:
  - what
  - evidence-3
- id: root-controller
  call: '0xab528d626ec275e3fad363ff1393a41f581c5897'
  fn: controllers(address)(bool)
  args:
  - '0x084462610a20efbdb686b30fe587eca0e234d2ef'
  is: true
  says: the ENS Root lets this registrar take top-level nodes
  for:
  - evidence-3
  - notes
- id: old-registrar-off
  call: '0xab528d626ec275e3fad363ff1393a41f581c5897'
  fn: controllers(address)(bool)
  args:
  - '0xb32cb5677a7c971689228ec835800432b339ba2b'
  is: false
  says: the earlier DNS registrar is no longer a controller of the ENS Root
  for:
  - notes
- id: oracle
  call: '0x084462610a20efbdb686b30fe587eca0e234d2ef'
  fn: oracle()(address)
  is: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  says: the registrar trusts the DNSSEC oracle at 0x668ad446
  for:
  - what
  - evidence-1
- id: oracle-immutable
  source: '0x941de2288fa17886fd5e0dce9341954612c90aef'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 32
  has: DNSSEC public immutable oracle;
  says: the oracle is fixed in this registrar
  for:
  - notes
- id: verify-call
  source: '0x941de2288fa17886fd5e0dce9341954612c90aef'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 156
  has: RRUtils.SignedSet[] memory sss = oracle.verifyRRSetNow(input);
  says: a claim starts by having the oracle verify the DNSSEC chain
  for:
  - what
  - evidence-1
- id: set-owner
  source: '0x941de2288fa17886fd5e0dce9341954612c90aef'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 89
  has: ens.setSubnodeOwner(rootNode, labelHash, addr);
  says: proveAndClaim sets the ENS owner of the name to the address the proven record names
  for:
  - what
  - evidence-1
- id: public-suffix
  source: '0x941de2288fa17886fd5e0dce9341954612c90aef'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 218
  has: if (!suffixes.isPublicSuffix(domain)) {
  says: the registrar serves only names under a public suffix on its list
  for:
  - what
  - notes
- id: owner-record
  source: '0x941de2288fa17886fd5e0dce9341954612c90aef'
  file: contracts/dnsregistrar/DNSClaimChecker.sol
  line: 87
  has: if (str.readUint32(idx) != 0x613d3078) return (address(0x0), false);
  says: the owner comes from a TXT record of _ens.<name> that starts with a=0x
  for:
  - notes
- id: claims
  logs: '0x084462610a20efbdb686b30fe587eca0e234d2ef'
  topic: '0x87db02a0e483e2818060eddcbb3488ce44e35aff49a70d92c2aa6c8046cf01e2'
  from: 26591096
  count: 11
  says: the registrar recorded 11 claims from block 26,591,096, when it took the top-level nodes, to the card's block
  for:
  - notes
- id: alg-rsa1
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: algorithms(uint8)(address)
  args:
  - 5
  is: '0x58e0383e21f25dab957f6664240445a514e9f5e8'
  says: the oracle verifies RSASHA1 (algorithm 5) signatures with the contract at 0x58e0383e
  for:
  - evidence-2
- id: alg-rsa1-nsec3
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: algorithms(uint8)(address)
  args:
  - 7
  is: '0x58e0383e21f25dab957f6664240445a514e9f5e8'
  says: the oracle verifies RSASHA1-NSEC3-SHA1 (algorithm 7) signatures with the same contract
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
- id: p256-precompile
  source: '0xb091c4f6fac16edda5ee1e0f4738f80011905878'
  file: contracts/dnssec-oracle/algorithms/P256Precompile.sol
  line: 26
  has: 0x100, // EIP-7951 P-256 precompile address
  says: P-256 signatures are checked with the P256VERIFY precompile
  for:
  - notes
- id: anchors
  call: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  fn: anchors()(bytes)
  is: '0x00002b000100000e1000244f660802e06d44b80b8f1d39a95c0b0d7c65d08458e880409bbc683457104237c7f8ec8d00002b000100000e10002497280802683d2d0acb8c9b712a1948b27f741219298d0a450d612c483af444a4c0fb2b16'
  says: the oracle's trust anchors are two root DS records, key tags 20326 and 38696 (0x4f66, 0x9728), algorithm 8
  for:
  - notes
- id: set-anchors
  source: '0x668ad4467129d49ecbe6274d95197797c0e262aa'
  file: contracts/dnssec-oracle/DNSSECImpl.sol
  line: 52
  has: function setAnchors(bytes calldata _anchors) external onlyOwner {
  says: the oracle's owner can replace the root trust anchors
  for:
  - notes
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
  source: '0x941de2288fa17886fd5e0dce9341954612c90aef'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 17
  has: /// @dev An ENS registrar that allows the owner of a DNS name to claim the
  says: the verified source calls it an ENS registrar
  for: [project]
- id: same-meta
  bytecode: '0x084462610a20efbdb686b30fe587eca0e234d2ef'
  has: 'a264697066735822122040ad41767b36f92e4f981ebaccbbd79247feb321d9f04e88c01ee862f00d897864736f6c634300081a0033'
  says: this address's code ends in the compiler metadata hash of the verified twin's source
  for: [what, evidence-1, notes]
- id: twin-meta
  bytecode: '0x941de2288fa17886fd5e0dce9341954612c90aef'
  has: 'a264697066735822122040ad41767b36f92e4f981ebaccbbd79247feb321d9f04e88c01ee862f00d897864736f6c634300081a0033'
  says: the verified twin 0x941de228 carries the same metadata hash, so both compile from one source
  for: [what, evidence-1, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: proveAndClaim sets the owner from an oracle-verified TXT record (DNSRegistrar.sol 89, 156); oracle runs RSA/P-256 verifiers, owner is the DAO timelock the governor proposes to"
  claims: "5c4d528826d1ecd690e155095c73b71b705a4ef54f16731b0dfa5b63b244dcab"
related:
- offchaindnsresolver-a4a2d86b-dnssec-resolution
- dnsregistrar-b32cb567-dnssec-claims
---

## What happens

This registrar, which now holds ENS's DNS top-level nodes such as com, sets the ENS owner of a DNS name to the address in its DNSSEC-signed `_ens` TXT record. The chain is signed with RSA and P-256 keys from the root down; a quantum attacker who forges one takes any name under a suffix it serves.

## Evidence

- [proveAndClaim](https://etherscan.io/address/0x941de2288fa17886fd5e0dce9341954612c90aef#code), in the verified source of the same code, has the oracle verify the DNSSEC chain, then sets the name's ENS owner to the address in its TXT record.
- The [oracle](https://etherscan.io/address/0x668ad4467129d49ecbe6274d95197797c0e262aa#readContract) verifies RSA (SHA-1 and SHA-256) and P-256 signatures and SHA-1 digests; it has no post-quantum algorithm.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#readContract) gives this registrar the com node, and the ENS Root lets it take top-level nodes.

## Reviewer notes

### Mechanism

proveAndClaim (line 81) calls _claim, which has the oracle verify the RRset chain (line 156), requires a listed public suffix as parent (line 218), refuses only a proof older than the stored one (lines 165-191), reads the owner from the `_ens.<name>` TXT record starting `a=0x` (DNSClaimChecker line 87) and sets it in the registry (line 89). Nothing compares with the current owner. The oracle checks each RRSIG from its root anchors down: RSASHA1 (5, 7) and RSASHA256 (8) through modexp, P-256 (13) through the precompile at 0x100. Whoever derives the private key of a key on the path signs a chain that names its own address.

### Checks


- eth_getCode at block 26,722,000: 11,810 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,722,000: no answer
- Source: only Etherscan's Similar Match of 0x941de228 holds it, so the code is bytecode and the source checks cite the twin; both end in the same metadata hash (same-meta, twin-meta).
- value at block 26,722,000: 0.00 ETH + 0 priced tokens = $0
- The registry gave this registrar over 100 top-level nodes at blocks 26,591,096 and 26,591,112 (NewOwner logs); the earlier registrar is no longer a Root controller.
- The oracle has algorithms 5, 7, 8 and 13 and digests 1 and 2; its anchors are the root DS records of key tags 20326 and 38696, which its owner can replace.
- A vote reaches the oracle: on a fork of block 26,722,000 the governor, the timelock's proposer, schedules setAlgorithm(8, 0), and two days later an ordinary account executes it; algorithms(8) then reads 0.
- The RSA verifiers set no minimum modulus size beyond the PKCS#1 padding, like the earlier oracle's (same verifiers).
- 11 Claim logs from block 26,591,096 to the block, for 10 owners.
- Project: the twin's verified source is ENS's dnsregistrar code, and the registry gives this contract the top-level nodes.
- A Safe can close a top-level node at once: the RootSecurityController 0x95123b1e, a Root controller owned by the 4-of-8 Safe 0xaa5cd05f, runs disableTLD on com from the Safe and refuses another account. That ends claims under the node; it makes no check safe.
- A vote can be cancelled: the Security Council contract 0x2acbf518 can do so on five signatures of its Safe, until 2028-07-16.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26722000.
- 2026-12-27: judgment written for issue #5839. MEDIUM proposed (steps 2-3: the oracle's owner is the DAO timelock, and a passed vote reaches it, as the fork run shows).
- 2026-12-28: name emptied and code set to bytecode; source checks moved to the twin 0x941de228 (#5848).
- 2026-12-29: justification corrected (#6280): a Safe can close a top-level node at once; a safer check takes a vote. MEDIUM kept by the census (CPerezz, 8171511124): closing a node strands its honest names.
