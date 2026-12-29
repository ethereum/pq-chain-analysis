---
id: dnsregistrar-b32cb567-dnssec-claims
format: 2
title: ENS claims of DNS names rest on DNSSEC keys a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged DNSSEC chain gives any name under a suffix it serves to the forger; a safer check takes an ENS DAO vote.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb32cb5677a7c971689228ec835800432b339ba2b"
  name: "DNSRegistrar"
  project: ens
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb32cb5677a7c971689228ec835800432b339ba2b#code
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
evidence_level: source
checks:
- id: com-node
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xac2c11ea5d4a4826f418d3befbf0537de7f13572d2a433edfe4a7314ea5dc896'
  is: '0xb32cb5677a7c971689228ec835800432b339ba2b'
  says: the ENS registry gives this registrar the com node (namehash of com)
  for:
  - what
  - evidence-3
- id: root-controller
  call: '0xab528d626ec275e3fad363ff1393a41f581c5897'
  fn: controllers(address)(bool)
  args:
  - '0xb32cb5677a7c971689228ec835800432b339ba2b'
  is: true
  says: the ENS Root still lets this registrar take top-level nodes
  for:
  - evidence-3
  - notes
- id: oracle
  call: '0xb32cb5677a7c971689228ec835800432b339ba2b'
  fn: oracle()(address)
  is: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  says: the registrar trusts the DNSSEC oracle at 0x0fc31529
  for:
  - what
  - evidence-1
- id: verify-call
  source: '0xb32cb5677a7c971689228ec835800432b339ba2b'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 137
  has: (bytes memory data, uint32 inception) = oracle.verifyRRSet(input);
  says: a claim starts by having the oracle verify the DNSSEC chain
  for:
  - what
  - evidence-1
- id: set-owner
  source: '0xb32cb5677a7c971689228ec835800432b339ba2b'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 98
  has: ens.setSubnodeOwner(rootNode, labelHash, addr);
  says: proveAndClaim sets the ENS owner of the name to the address the proven record names
  for:
  - what
  - evidence-1
- id: public-suffix
  source: '0xb32cb5677a7c971689228ec835800432b339ba2b'
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 168
  has: if (!suffixes.isPublicSuffix(domain)) {
  says: the registrar serves only names under a public suffix on its list
  for:
  - what
  - notes
- id: owner-record
  source: '0xb32cb5677a7c971689228ec835800432b339ba2b'
  file: contracts/dnsregistrar/DNSClaimChecker.sol
  line: 72
  has: if (str.readUint32(idx) != 0x613d3078) return (address(0x0), false);
  says: the owner comes from a TXT record of _ens.<name> that starts with a=0x
  for:
  - notes
- id: alg-rsa256
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  fn: algorithms(uint8)(address)
  args:
  - 8
  is: '0xaee0e2c4d5ab2fc164c8b0cc8d3118c1c752c95e'
  says: the oracle verifies RSASHA256 (algorithm 8) signatures with the contract at 0xaee0e2c4
  for:
  - evidence-2
  - justification
- id: alg-rsa1
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  fn: algorithms(uint8)(address)
  args:
  - 5
  is: '0x58e0383e21f25dab957f6664240445a514e9f5e8'
  says: the oracle also verifies RSASHA1 (algorithm 5) signatures
  for:
  - evidence-2
- id: alg-p256
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  fn: algorithms(uint8)(address)
  args:
  - 13
  is: '0xb091c4f6fac16edda5ee1e0f4738f80011905878'
  says: the oracle verifies ECDSA P-256 (algorithm 13) signatures with the contract at 0xb091c4f6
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
- id: rsa-floor
  source: '0xaee0e2c4d5ab2fc164c8b0cc8d3118c1c752c95e'
  file: contracts/dnssec-oracle/algorithms/RSAPKCS1Verify.sol
  line: 75
  has: if (paddingLen < 8) {
  says: the only bound on the RSA modulus is the PKCS#1 padding length
  for:
  - notes
- id: p256-precompile
  source: '0xb091c4f6fac16edda5ee1e0f4738f80011905878'
  file: contracts/dnssec-oracle/algorithms/P256Precompile.sol
  line: 26
  has: 0x100, // EIP-7951 P-256 precompile address
  says: P-256 signatures are checked with the P256VERIFY precompile
  for:
  - notes
- id: anchors
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  fn: anchors()(bytes)
  is: '0x00002b000100000e1000244a5c080249aac11d7b6f6446702e54a1607371607a1a41855200fd2ce1cdde32f24e8fb500002b000100000e1000244f660802e06d44b80b8f1d39a95c0b0d7c65d08458e880409bbc683457104237c7f8ec8d'
  says: the oracle's trust anchors are two root DS records, key tags 19036 and 20326 (0x4a5c, 0x4f66), algorithm 8
  for:
  - notes
- id: anchors-fixed
  source: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  file: contracts/dnssec-oracle/DNSSECImpl.sol
  line: 55
  has: anchors = _anchors;
  says: the oracle's root trust anchors are written once, in its constructor
  for:
  - notes
- id: oracle-owner
  call: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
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
- id: set-algorithm
  source: '0x0fc3152971714e5ed7723fafa650f86a4baf30c5'
  file: contracts/dnssec-oracle/DNSSECImpl.sol
  line: 64
  has: function setAlgorithm(uint8 id, Algorithm algo) public owner_only {
  says: the owner can replace or remove the verifier of each algorithm
  for:
  - action
  - justification
- id: team-line
  source: "0xb32cb5677a7c971689228ec835800432b339ba2b"
  file: contracts/dnsregistrar/DNSRegistrar.sol
  line: 18
  has: "* @dev An ENS registrar that allows the owner of a DNS name to claim the"
  says: the verified source calls it an ENS registrar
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
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proveAndClaim sets the owner from a DNSSEC chain the oracle checks with RSA and P-256 only (lines 90-98, 137); the oracle's owner is the DAO timelock, so the fix is a vote: MEDIUM."
  claims: "e5c8f480b98329f2caa1a0cff7aa24a65e0f3aa23883b1144c230c5fdd15de4e"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claiming a DNS name checks DNSSEC keys; the verified source calls the contract an ENS registrar, which backs the project"
  claims: "3417a1f4fdc00ed124dbedacb571867be25ae4939058c502d5c41389bc62699a"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: a 4-of-8 Safe can disableTLD com at once through the Root's RootSecurityController, but that only closes the node; a safer check still takes a DAO vote, so MEDIUM stays."
  claims: "a3729bc57afa33a2af07af470f1de94ba612a2636054d2655765f507b67a6382"
related:
- offchaindnsresolver-f142b308-dnssec-resolution
---

## What happens

This registrar sets the ENS owner of a DNS name to the address in its DNSSEC-signed `_ens` TXT record, and a later proof replaces the current owner. The chain is signed with RSA and P-256 keys from the root down; a quantum attacker who forges one takes any name under a suffix it serves.

## Evidence

- [proveAndClaim](https://etherscan.io/address/0xb32cb5677a7c971689228ec835800432b339ba2b#code) has the oracle verify the DNSSEC chain, then sets the name's ENS owner to the address in its TXT record.
- The [oracle](https://etherscan.io/address/0x0fc3152971714e5ed7723fafa650f86a4baf30c5#readContract) verifies RSA (SHA-1 and SHA-256) and P-256 signatures; it has no post-quantum algorithm.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#readContract) gives this registrar the com node, and the ENS Root still lets it take top-level nodes.

## Reviewer notes

### Mechanism

proveAndClaim (line 90) calls _claim, which asks the oracle to verify the RRset chain (line 137), refuses only a proof older than the last accepted one (lines 152-155), and reads the owner from the `_ens.<name>` TXT record that starts with `a=0x` (DNSClaimChecker line 72), then sets that owner in the ENS registry (line 98). Nothing compares with the current owner. The oracle walks the chain from its root anchors (DNSSECImpl lines 117-126) and checks each RRSIG with the verifier of its algorithm (lines 316-320): RSASHA1 (5, 7) and RSASHA256 (8) through modexp, P-256 (13) through the precompile at 0x100. Whoever derives the private key of a key on the path (the root KSK, a TLD key, a zone key) signs a chain that names its own address.

### Checks

- eth_getCode at block 26,588,000: 8,723 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xb32cb5677a7c971689228ec835800432b339ba2b: verified, name DNSRegistrar
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Read at the block: the registry also gives this registrar the io, org, xyz and net nodes; the oracle has algorithms 5, 7, 8 and 13 and digests 1 (SHA-1) and 2 (SHA-256), no other id of 0 to 16. The oracle and resolver addresses are immutable in this registrar (lines 26-30).
- The oracle's anchors are the root DS records of key tags 19036 and 20326 (RSASHA256), written only in its constructor (line 55); it has no setter for them.
- The RSA verifiers set no minimum modulus size beyond the PKCS#1 padding (RSAPKCS1Verify line 75).
- Project: the verified source is ENS's dnsregistrar and dnssec-oracle code, and the ENS registry assigns this contract the top-level nodes.
- Who else can act: the 4-of-8 Safe 0xaa5cd05f, through the RootSecurityController 0x95123b1e, can take a top-level node such as com and clear its resolver at once, with no vote (breaker-runs). That closes the node for honest users too and gives nobody a safer check, so MEDIUM stays (the census on #6280).
- A vote can be cancelled: ENS's Security Council contract 0x2acbf518 can do so on five signatures of its Safe.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #269.
- 2026-12-09: checked by parithosh:01a257b2-46d3. Impact stays funds-loss (step 1: a forger who takes a name receives what is sent to it; value never changes the rating). MEDIUM stays (steps 2-3: the oracle's owner is the DAO timelock, so the fix is a vote).
- 2026-12-09: the finder's other questions do not bear on this card: the new registrar gets its own entry once in use; the oracle still trusts both anchors.
- 2026-12-29: corrected "only an ENS DAO vote switches it off": a Safe can close a top-level node (#6280).
