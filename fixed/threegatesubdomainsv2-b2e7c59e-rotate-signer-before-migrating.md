---
id: threegatesubdomainsv2-b2e7c59e-rotate-signer-before-migrating
format: 2
title: 3GATE subname sales stop if their signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2e7c59e3bfec19bbbb0e33c0899be7f15667f95'
  name: ThreeGateSubdomainsV2
  project: 3gate
  code: verified
  code_url: https://etherscan.io/address/0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f#code
  proxy_of: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe42e4f21a750c1cc1ba839e5b1e4efc3ed1fe454'
value:
  usd: 81
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner, or give its new code an ERC-1271 check, before the signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: contracts/GSUpgradeableV2.sol
  lines:
  - 144
  - 145
  has: return SignatureChecker.isValidSignatureNow(signer, hash, signature);
  says: the signature is checked against the stored signer through SignatureChecker
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: contracts/GSUpgradeableV2.sol
  lines:
  - 200
  - 206
  has: require(msg.value == 0.003 ether, "Wrong eth value");
  says: register takes 0.003 ETH and requires the signature check
  for:
  - what
  - whose
- id: ecdsafirst
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(hash, signature);
  says: ECDSA recovery is tried first and accepted when it matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: after an ECDSA mismatch the signer is asked through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: ozver
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.8.0
  says: the library is OpenZeppelin 4.8.0
  for:
  - evidence-1
- id: setsigner
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: contracts/GSUpgradeableV2.sol
  lines:
  - 171
  - 173
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: contracts/GSUpgradeableV2.sol
  lines:
  - 69
  - 73
  has: onlyOwner
  says: the owner authorizes UUPS upgrades
  for:
  - evidence-2
- id: withdraw
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: contracts/GSUpgradeableV2.sol
  lines:
  - 286
  - 288
  has: payable(bank).transfer(address(this).balance);
  says: the fees it holds go to the operator's bank address on the owner's withdraw
  for:
  - whose
- id: live
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: contracts/GSUpgradeableV2.sol
  lines:
  - 96
  - 98
  has: require(ens.owner(baseNode) == address(this));
  says: registration needs the ENS registry to list this contract as owner of the base node
  for:
  - what
- id: team
  source: '0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f'
  file: contracts/GSUpgradeableV2.sol
  line: 60
  has: __ERC721_init("3GATE Subdomains", "3GATEID");
  says: the verified source names the 3GATE subdomain collection
  for:
  - project
- id: signer
  call: '0xb2e7c59e3bfec19bbbb0e33c0899be7f15667f95'
  fn: signer()(address)
  is: '0xc5b0c020a0ab9e7f41E8297a40FF33CF21202ce9'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xc5b0c020a0ab9e7f41e8297a40ff33cf21202ce9'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0xb2e7c59e3bfec19bbbb0e33c0899be7f15667f95'
  fn: owner()(address)
  is: '0xE42E4F21A750C1cC1ba839E5B1e4EfC3eD1fe454'
  says: the owner that can call setSigner and upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xe42e4f21a750c1cc1ba839e5b1e4efc3ed1fe454'
  is: 561
  says: the owner is an account that has sent 561 transactions
  for:
  - notes
- id: basenode
  call: '0xb2e7c59e3bfec19bbbb0e33c0899be7f15667f95'
  fn: baseNode()(bytes32)
  is: '0xf03c3ff37b2b596feae20ffcd1906cc65a077ea62654cfec3ecd08f0ea492d57'
  says: the base node is the namehash of 3gate.eth
  for:
  - what
- id: ensowner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xf03c3ff37b2b596feae20ffcd1906cc65a077ea62654cfec3ecd08f0ea492d57'
  is: '0xb2e7C59e3BFec19bBBb0e33c0899BE7F15667f95'
  says: the ENS registry lists this proxy as owner of 3gate.eth, so the live guard passes
  for:
  - what
- id: supply
  call: '0xb2e7c59e3bfec19bbbb0e33c0899be7f15667f95'
  fn: totalSupply()(uint256)
  is: 2551
  says: 2,551 names have been registered
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b2e7c59e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 3GATE subdomains proxy 0xb2e7c59e (EIP-1967, runs 0x2f4b939e; ENS owner of 3gate.eth, 2,551 names):
    register at 0.003 ETH needs the stored signer 0xc5b0 (no code, nonce 0) through OpenZeppelin 4.8 SignatureChecker,
    ECDSA first then ERC-1271, so it stays affected. INFORMATIONAL PQ-17 migration notice. Live: no pause, cap or
    window. Fix: the owner 0xe42e (561 transactions) can setSigner or upgrade. Holds 0.045 ETH of fees withdraw
    sends to the bank address (whose operator). Project 3gate from source line 60. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register (GSUpgradeableV2.sol:200-206) needs the stored signer's sig via OZ 4.8 SignatureChecker, ECDSA first; setSigner onlyOwner (171-173); live guard passes: ENS owner is proxy"
  claims: "529ad432e573054299a01e69a377f080f9275975de9fc0e5f12105aae4f51cfb"
related: []
---

## What happens

Registering a 3gate.eth subname costs 0.003 ETH and needs the stored signer's ECDSA signature; registration is open at the block. If the signer's account takes real code that does not answer ERC-1271, registration stops until the owner calls setSigner.

## Evidence

- [register](https://etherscan.io/address/0x2f4b939e0a2afa130e75ec53c7cfdd12ce9c091f#code) checks the signature with OpenZeppelin 4.8's SignatureChecker, which tries ECDSA before ERC-1271.
- The [owner](https://etherscan.io/address/0xe42e4f21a750c1cc1ba839e5b1e4efc3ed1fe454) can replace the signer with setSigner or upgrade the proxy.

## Reviewer notes

### Mechanism

The proxy runs ThreeGateSubdomainsV2 (UUPS). register (lines 200-213) requires msg.value of 0.003 ETH, decodes a label and signature, and calls recover (139-146): SignatureChecker.isValidSignatureNow(signer, hash, signature). OpenZeppelin 4.8.0's isValidSignatureNow (lines 30-40) first tries ECDSA and accepts a match with signer; otherwise it calls isValidSignature on the signer and accepts the ERC-1271 magic value. Under EIP-8151 a signer with real code recovers nothing, so registration works only if that code answers ERC-1271 for the hash. _register carries the live modifier (96-99): the ENS registry must list this proxy as owner of 3gate.eth, which it does at the block; available(id) needs the name unregistered. setSigner (171-173) and the UUPS upgrade (_authorizeUpgrade, 69-73) are onlyOwner; the owner can also take the node back with reclaimBaseNode or move it with setBaseNode, which would close registration.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 asked first: no, OpenZeppelin 4.8.0's SignatureChecker tries ECDSA first and asks ERC-1271 only after a mismatch, so a signer whose new code lacks ERC-1271 loses the path.
- Ruled out: A registration without the signature: register is the only function that mints, and _register is internal (lines 200-240).
- Ruled out: A closed path: the ENS registry lists the proxy as owner of the 3gate.eth node at the block, and no pause, cap or window guards register.
- Ruled out: Key state: the signer 0xc5b0 has no code and nonce 0 at the block; it has never sent a transaction, so it is presumed live.
- Ruled out: The implementation 0x2f4b939e alone: its constructor disables initializers; this card is about the proxy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
