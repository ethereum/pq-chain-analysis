---
id: mojiregistrar-9bab6910-rotate-signer-before-migrating
format: 2
title: 'MojiRegistrar: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Registration is shut: the registrar lost control of moji.eth. A name holder can fix it; then a coded signer breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  name: MojiRegistrar
  code: verified
  code_url: https://etherscan.io/address/0x9bab69109127fb3e1e52f4a27293f901dd38da7d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 142
  has: address actualSigner = getActualMetadataSigner(subdomainBytes, metadata);
  says: register recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 143
  has: require(actualSigner == registrarSigner, 'subdomain metadata uri is invalid');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 242
  has: function changeSigner(address newSigner) public registrar_owner_only {
  says: only the registrar owner can change the signer with changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  fn: registrarSigner()(address)
  is: '0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8'
  says: The signer it keeps in storage is 0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8 at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: domain-condition
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 148
  has: require(keccak256(bytes(domain.name)) == label);
  says: register needs a configured domain
  for:
  - what
  - notes
- id: subnode-call
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 165
  has: ens.setSubnodeOwner(domainNode, subdomainLabel, address(this));
  says: register creates the subdomain in the ENS registry, which needs control of the domain's node
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: domain-configured
  call: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  fn: query(bytes32,string)(string,uint256,uint256)
  args:
  - '0x4ef2d555d81bb13eb1803a428aad0754f346adfee5385c71bedc8bfc48b108d7'
  - zzqq
  is:
  - moji
  - 1000000000000000000
  - 0
  says: moji.eth is the configured domain at the block
  for:
  - what
  - notes
- id: node-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xfe139491ad11384af434691d3792a3d297b5e8c018bb7e1518e3cf1858b6d20f'
  is: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  says: the ENS registry gives moji.eth's node to the NameWrapper, not this registrar
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: subnode-reverts
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: setSubnodeOwner(bytes32,bytes32,address)(bytes32)
  args:
  - '0xfe139491ad11384af434691d3792a3d297b5e8c018bb7e1518e3cf1858b6d20f'
  - '0xde8b1fd6f96dcc99c9f54e7a0cefe954832b5183ac8cf10ec6650387f52e30c2'
  - '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  from: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  reverts: true
  says: creating a moji.eth subdomain from this registrar reverts at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-names
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  is: 0
  says: the registrar holds no .eth name in the BaseRegistrar
  for:
  - what
  - evidence-3
  - notes
- id: reopen-setter
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: MojiRegistrar.sol
  line: 75
  has: function configureDomainFor(string memory name, uint price, address payable _owner, address _transfer) public override owner_only(keccak256(bytes(name))) {
  says: the holder of a .eth name can move it into the registrar
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner-only
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: AbstractSubdomainRegistrar.sol
  lines:
  - 32
  - 33
  has: 'modifier registrar_owner_only() { require(msg.sender == registrarOwner);'
  says: changeSigner is limited to the registrar owner
  for:
  - action
  - notes
- id: owner
  call: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  fn: registrarOwner()(address)
  is: '0x830016f4bda014df7fb7a22b6c1d52841f851b95'
  says: the registrar owner at the block
  for:
  - action
  - notes
- id: owner-code
  code: '0x830016f4bda014df7fb7a22b6c1d52841f851b95'
  is: empty
  says: the registrar owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x830016f4bda014df7fb7a22b6c1d52841f851b95'
  min: 1
  says: the registrar owner has sent transactions, so it can change the signer
  for:
  - action
  - notes
- id: not-stopped-guard
  source: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  file: AbstractSubdomainRegistrar.sol
  lines:
  - 27
  - 28
  has: 'modifier not_stopped() { require(!stopped);'
  says: register also requires that the registrar is not stopped
  for:
  - notes
- id: not-stopped
  call: '0x9bab69109127fb3e1e52f4a27293f901dd38da7d'
  fn: stopped()(bool)
  is: false
  says: the registrar is not stopped at the block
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: register ecrecovers (line 254) and requires the stored registrarSigner (line 143); no 1271 selector; changeSigner (line 242) is callable by a live EOA owner; signer has no code"
  claims: "1b1e457e5c4affca484969faf9bf914e64afbad70cc75d96deb91dd4858ebd6d"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: source shows ecrecover compared to stored registrarSigner (MojiRegistrar.sol:142-143), no 1271 selector, changeSigner (242) rotates it; node checks confirm the dormant-but-reopenable path"
  claims: "472c03b73480d5bbc5eaea09849d1916c8bb037a6bf7611692b76a22bc05a625"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: register's ecrecover must match the stored registrarSigner (MojiRegistrar.sol:142-143), no 1271 path; changeSigner (242) lets the live owner rotate first; node shows the path dormant but reopenable"
  claims: "fb51b70d852f27941a1a4dd8c580f37c44ae61db91e6e3475915d6c779c5c051"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: register's ecrecover must equal the stored registrarSigner (MojiRegistrar.sol:142-143); changeSigner (242) is callable by a live owner, and the node shows the path dormant but reopenable"
  claims: "4de1dc74d1253ca8943eeb1ef0d1954470ea91694bdbbcb06a71556340df9d9f"
related: []
---

## What happens

MojiRegistrar checks the stored signer's ECDSA signature for subdomains, but register is shut at the block: the registrar no longer controls moji.eth in ENS, so creating a subdomain reverts. A name holder can move a name in; then a coded signer breaks it. EIP-7702 delegations still work.

## Evidence

- [register](https://etherscan.io/address/0x9bab69109127fb3e1e52f4a27293f901dd38da7d#code) recovers the signature with ECDSA against the stored signer, then creates the subdomain in the ENS registry.
- [configureDomainFor](https://etherscan.io/address/0x9bab69109127fb3e1e52f4a27293f901dd38da7d#code) moves a .eth name into the registrar; its holder can call it.
- The moji.eth node belongs to the [ENS NameWrapper](https://etherscan.io/address/0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401), and the registrar holds no .eth name at the block.

## Reviewer notes

### Mechanism

register (MojiRegistrar.sol, line 126) recovers a signer on line 142 and tests it on line 143 against the signer it keeps in storage (registrarSigner() returns 0x99dcbb265be35b39df5f6e6c38f0a16d27cfa9d8). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (MojiRegistrar.sol, line 242) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: register needs a configured domain (line 148) and then calls ens.setSubnodeOwner on its node (line 165). Its configured domain, moji.eth, has a node held by the ENS NameWrapper, and that call from the registrar reverts at the block; the registrar holds no .eth name (BaseRegistrar balanceOf 0). The holder of a .eth name can move it here with configureDomainFor (line 75); the path is not closed for good. register is also guarded by not_stopped (line 27), and stopped() is false at the block. The registrar owner, an account without code that has sent transactions, can replace the signer with changeSigner.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states that the registrar no longer controls its domain and how a name holder can restore it; migration notice and rating stand.
