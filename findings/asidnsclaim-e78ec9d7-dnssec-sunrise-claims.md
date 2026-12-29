---
id: asidnsclaim-e78ec9d7-dnssec-sunrise-claims
format: 2
title: .asi sunrise claims rest on DNSSEC keys a quantum attacker could forge
status: confirmed
severity: LOW
justification: A forged DNSSEC chain claims a reserved .asi name until the sunrise ends; the team's Safe can close each
  label.
category: classical-exposure
pattern: PQ-10
study:
as_of: 2026-12-27
block: 26722000
contract:
  address: "0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0"
  name: "ASIDNSClaim"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x589198af132aa196866478677535ee2f343a945c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Unreserve the labels still open to a DNSSEC proof and assign them by hand once each holder is checked.
evidence_level: source
checks:
- id: oracle
  call: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  fn: oracle()(address)
  is: '0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa'
  says: the sunrise contract trusts the DNSSEC oracle at 0x7d0198fc
  for:
  - what
  - evidence-1
- id: verify-call
  source: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  file: contracts/asi/ASIDNSClaim.sol
  line: 114
  has: (bytes memory data, uint32 inception) = oracle.verifyRRSet(input);
  says: proveAndClaim has the oracle verify the DNSSEC chain of the reserved domain
  for:
  - what
  - evidence-1
- id: deliver
  source: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  file: contracts/asi/ASIDNSClaim.sol
  line: 132
  has: base.reclaim(id, to); // registry owner = claimant
  says: a claim hands the reserved name to the address the proven record names
  for:
  - what
  - evidence-1
- id: sunrise-guard
  source: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  file: contracts/asi/ASIDNSClaim.sol
  line: 108
  has: if (block.timestamp >= sunriseEnd) revert SunriseOver();
  says: proof claims stop at sunriseEnd
  for:
  - what
  - justification
  - notes
- id: sunrise-end
  call: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  fn: sunriseEnd()(uint256)
  is: 1801093247
  says: the sunrise ends at Unix time 1801093247, about 2027-01-27, and is immutable
  for:
  - what
  - justification
  - notes
- id: reserved-guard
  source: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  file: contracts/asi/ASIDNSClaim.sol
  line: 111
  has: if (expected == bytes32(0)) revert NotReserved(label);
  says: only a reserved label can be claimed with a proof
  for:
  - notes
  - action
- id: open-label
  call: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  fn: claimDomain(bytes32)(bytes32)
  args:
  - '0x53728f23ecc4cd81508c26715f88c5fa9a962203516ba94cd1f53ee2573bc490'
  is: '0xd5fa63f75f1bef116b7911dcbe3f9e4d120a2e7bcc4a82961ae8027ab5d8a96e'
  says: a reserved label is still open to a proof at the block
  for:
  - notes
- id: base-controller
  call: '0x961a030ed67f52ab0589c6e0f41c9b50d16e3e12'
  fn: controllers(address)(bool)
  args:
  - '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  is: true
  says: the .asi base registrar still lets this contract renew and hand over names
  for:
  - notes
  - evidence-3
- id: reserved-count
  logs: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  topic: '0x4764a9165455d33a5a73d80dedc8a3247133dc47add2476e3fcbeafd47cdce7c'
  from: 26517000
  count: 314
  says: the Safe reserved 314 labels
  for:
  - notes
- id: assigned-count
  logs: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  topic: '0xc865a8bd7856530f7c95eb998f219c713678afda4db2cd2d2cf5dcf72eaabbf0'
  from: 26517000
  count: 31
  says: the Safe assigned 31 labels by hand, the last at block 26,652,153
  for:
  - notes
  - justification
- id: claimed-count
  logs: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  topic: '0x6a144b5cbf9963009927e537917ddb1151937022e132a63879bae71c908c07e6'
  from: 26517000
  count: 1
  says: one label has been claimed with a proof
  for:
  - notes
- id: alg-rsa1
  call: '0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa'
  fn: algorithms(uint8)(address)
  args:
  - 5
  is: '0x58e0383e21f25dab957f6664240445a514e9f5e8'
  says: the oracle verifies RSASHA1 (algorithm 5) signatures with the contract at 0x58e0383e
  for:
  - evidence-2
- id: alg-rsa256
  call: '0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa'
  fn: algorithms(uint8)(address)
  args:
  - 8
  is: '0xaee0e2c4d5ab2fc164c8b0cc8d3118c1c752c95e'
  says: the oracle verifies RSASHA256 (algorithm 8) signatures with the contract at 0xaee0e2c4
  for:
  - evidence-2
- id: alg-p256
  call: '0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa'
  fn: algorithms(uint8)(address)
  args:
  - 13
  is: '0xb091c4f6fac16edda5ee1e0f4738f80011905878'
  says: the oracle verifies ECDSA P-256 (algorithm 13) signatures with the contract at 0xb091c4f6
  for:
  - evidence-2
- id: digest-sha1
  call: '0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa'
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
- id: owner
  call: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  fn: owner()(address)
  is: '0x589198af132aa196866478677535ee2f343a945c'
  says: the contract's owner is the Safe at 0x589198af
  for:
  - notes
  - justification
  - action
- id: oracle-owner
  call: '0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa'
  fn: owner()(address)
  is: '0x589198af132aa196866478677535ee2f343a945c'
  says: the same Safe owns the oracle
  for:
  - notes
- id: safe-threshold
  call: '0x589198af132aa196866478677535ee2f343a945c'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe acts on two signatures
  for:
  - justification
- id: safe-owners
  call: '0x589198af132aa196866478677535ee2f343a945c'
  fn: getOwners()(address[])
  is: ['0x0104c88ea4f55c26df89f5cd3ec62f3c8288d69b', '0x2d037f66b9e0ede90c2080558a7d3ff7be36e9a1', '0x645cf432e829f9def6eb8e3974d3aee4580cbcdd']
  says: the Safe has three owners
  for:
  - justification
- id: unreserve
  source: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  file: contracts/asi/ASIDNSClaim.sol
  line: 86
  has: function unreserve(bytes32 labelhash) external onlyOwner {
  says: the owner can detach a label from its DNS domain, which closes the proof claim for it
  for:
  - action
  - justification
- id: assign
  source: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  file: contracts/asi/ASIDNSClaim.sol
  line: 92
  has: function assign(string calldata label, address to) external onlyOwner {
  says: the owner can hand a reserved name to its holder by hand
  for:
  - action
  - justification
- id: set-oracle
  source: '0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'
  file: contracts/asi/ASIDNSClaim.sol
  line: 61
  has: function setOracle(DNSSEC _oracle) external onlyOwner {
  says: the owner can change the oracle
  for:
  - notes
- id: all-algorithms
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000007d0198fcd316e10a354c7b0aca357c0439dfd4aa"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x5f5f5b80610100146100375763c327deef60e01b5f52806004526020604060245f5f355afa506040511515811b821791506001016002565b505f5260205ff3"
  is: "0x00000000000000000000000000000000000000000000000000000000000021a0"
  says: "asked for all 256 algorithm numbers, the oracle has a verifier for four: 5, 7 and 8 (RSA) and 13 (P-256)"
  for: [evidence-2, what, notes]
- id: anchors
  call: "0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa"
  fn: anchors()(bytes)
  is: "0x00002b000100000e1000244f660802e06d44b80b8f1d39a95c0b0d7c65d08458e880409bbc683457104237c7f8ec8d00002b000100000e10002497280802683d2d0acb8c9b712a1948b27f741219298d0a450d612c483af444a4c0fb2b16"
  says: "the oracle's trust anchors are the two DNS root keys, tags 20326 and 38696, both RSA (algorithm 8)"
  for: [what, notes]
- id: registrar-owner
  call: "0x961a030ed67f52ab0589c6e0f41c9b50d16e3e12"
  fn: owner()(address)
  is: "0x589198af132aa196866478677535ee2f343a945c"
  says: "the same Safe owns the base registrar"
  for: [notes]
- id: unreserve-run
  call: "0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0"
  data: "0xc6e84a6453728f23ecc4cd81508c26715f88c5fa9a962203516ba94cd1f53ee2573bc490"
  from: "0x589198af132aa196866478677535ee2f343a945c"
  is: "0x"
  says: "the Safe's call that closes one open label goes through"
  for: [action, justification, notes]
- id: unreserve-other
  call: "0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0"
  fn: unreserve(bytes32)
  args: ["0x53728f23ecc4cd81508c26715f88c5fa9a962203516ba94cd1f53ee2573bc490"]
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "anyone else's is refused"
  for: [action, justification, notes]
- id: p256-precompile
  source: "0xb091c4f6fac16edda5ee1e0f4738f80011905878"
  file: project/contracts/dnssec-oracle/algorithms/P256Precompile.sol
  line: 26
  has: "0x100, // EIP-7951 P-256 precompile address"
  says: "the P-256 verifier asks the precompile at 0x100"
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
  note: "tools/verify_card.py, another model, from --prepare: proveAndClaim (ASIDNSClaim.sol:108-133) gives a reserved name per oracle-verified DNSSEC proof; oracle has only RSA/P-256 verifiers (bitmap 0x21a0); 2-of-3 Safe can unreserve (run ok)"
  claims: "fe5a502e11e951e2cd8edd4d19a8e8cb75ed07447621a2acdebb033c4e20dc1c"
related: []
---

## What happens

This contract runs the trademark sunrise of .asi names: a reserved name goes to the address in the DNSSEC-signed `_asi` TXT record of its DNS domain, until the sunrise ends in late January 2027. The chain is signed with RSA and P-256 keys from the root down; whoever forges one claims the name.

## Evidence

- [proveAndClaim](https://etherscan.io/address/0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0#code) has the oracle verify the DNSSEC chain, then hands the reserved name to the address in its TXT record.
- The [oracle](https://etherscan.io/address/0x7d0198fcd316e10a354c7b0aca357c0439dfd4aa#readContract) verifies RSA (SHA-1 and SHA-256) and P-256 signatures and SHA-1 digests; it has no post-quantum algorithm.
- The [base registrar](https://etherscan.io/address/0x961a030ed67f52ab0589c6e0f41c9b50d16e3e12#readContract) of .asi still lets this contract hand over names.

## Reviewer notes

### Mechanism

proveAndClaim (line 104) requires the sunrise to be open (line 108) and the label to be reserved for the given DNS name (lines 111-112), has the oracle verify the chain (line 114), refuses only a proof older than the last accepted one for the label (line 115), reads the owner from the `_asi.<domain>` TXT record, then renews the name and hands its registry entry and token to that owner (lines 131-133). The oracle checks each RRSIG with the verifier of its algorithm: RSASHA1 and RSASHA256 through modexp, P-256 through the precompile at 0x100. Whoever derives the private key of a key on the path (the root KSK, a TLD key, the domain's zone key) claims the label.

### Checks


- eth_getCode at block 26,722,000: 8,267 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,722,000: 0x589198af132aa196866478677535ee2f343a945c
- Sourcify for 0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0: verified, name ASIDNSClaim
- value at block 26,722,000: 0.00 ETH + 0 priced tokens = $0
- 314 labels reserved, 31 assigned by the Safe and 1 claimed with a proof, so 282 stay open to a proof at the block.
- Who can act: the owner is a Safe 1.5.0, two of three owners, which sent the 31 assignments. Run on a fork of block 26,722,000: two owners approve the hash of unreserve(0x53728f23…) and the Safe's execTransaction runs it; claimDomain of that label then reads 0, so proveAndClaim reverts NotReserved. One known operator closes each label and can assign it by hand.
- The path closes for good at sunriseEnd, an immutable value (about 2027-01-27).
- The same Safe owns the oracle and the base registrar, so it can also change the oracle (line 61).
- Who runs the .asi namespace is not established: no verified source of the claim contract, the registrar controller or the name wrapper names a team, so `contract.project` is left empty.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26722000.
- 2026-12-27: judgment written for issue #5839. LOW proposed (steps 2-3: one known operator, the team's Safe, closes each label and assigns it by hand, as the fork run shows).
- 2026-12-29: the open question on the team became a sentence under Checks, after parithosh's reading (#6280).
