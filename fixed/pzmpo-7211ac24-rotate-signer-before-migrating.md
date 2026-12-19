---
id: pzmpo-7211ac24-rotate-signer-before-migrating
format: 2
title: PZMPO's pre-order signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  name: PZMPO
  code: verified
  code_url: https://etherscan.io/address/0x7211ac24f71ccecbce71d87956f523a0234978c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer with setSignerAddress before the signer's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: contract-code
  code: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  is: contract
  bytes: 6661
  says: this address is a deployed contract with 6,661 bytes of code at the block
  for:
  - notes
- id: price
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: preOrderPrice()(uint256)
  is: 1000000000000000000
  says: the pre-order price is one ether at the block
  for:
  - notes
- id: price-guard
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: PZMPO.sol
  line: 45
  has: require(msg.value == preOrderPrice
  says: a purchase must send exactly the pre-order price
  for:
  - notes
- id: live
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: preOrderLive()(bool)
  is: false
  says: the pre-order path is not active at the block
  for:
  - evidence-3
  - what
- id: signed-call
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: PZMPO.sol
  lines:
  - 94
  - 99
  has: external payable checkSigned(msg.sender, _nonce, _tokenId, _msgHash, _signature)
  says: a buyer registers through a signature-checked call
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: PZMPO.sol
  lines:
  - 51
  - 54
  has: signerAddress == ECDSA.recover(_messageHash, _signature)
  says: the recovered address must equal the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-init
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: PZMPO.sol
  line: 12
  has: address private signerAddress = 0x7f16518Cb6ffC503014e2192BcEFa2abAa5C7359;
  says: the stored signer is set at deployment
  for:
  - what
- id: signer-slot
  storage: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  slot: '0x2'
  is: '0x0000000000000000000000007f16518cb6ffc503014e2192bcefa2abaa5c7359'
  says: the signer address is in storage slot 2 at the block
  for:
  - what
- id: signer-code
  code: '0x7f16518cb6ffc503014e2192bcefa2abaa5c7359'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: ecdsa-zero
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that yields no address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the library reverts when the signature recovers to no address
  for:
  - what
- id: ecdsa-call
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover builtin with all remaining gas
  for:
  - notes
- id: setter
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: PZMPO.sol
  lines:
  - 116
  - 121
  has: function setSignerAddress(address _newSigner) external onlyOwner
  says: setSignerAddress replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: owner()(address)
  is: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  says: the owner that can call setSignerAddress at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-guard
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: setSignerAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to setSignerAddress is refused
  for:
  - evidence-2
- id: rotate-ok
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: setSignerAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  reverts: false
  says: the owner can replace the stored signer
  is: null
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-admin
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  is: true
  says: the owner holds the default admin role at the block
  for:
  - evidence-3
  - what
- id: role-admin
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is administered by the default admin role
  for:
  - evidence-3
  - what
- id: grant-ok
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: grantRole(bytes32,address)()
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  from: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  reverts: false
  says: the owner can grant the operator role
  is: null
  for:
  - evidence-3
  - what
- id: toggle
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: PZMPO.sol
  lines:
  - 58
  - 61
  has: function togglePreOrder() external onlyRole(OPERATOR_ROLE)
  says: togglePreOrder turns the pre-order path on and needs the operator role
  for:
  - evidence-3
  - what
- id: toggle-owner
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  fn: togglePreOrder()()
  from: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  override:
    '0x7211ac24f71ccecbce71d87956f523a0234978c7':
      stateDiff:
        '0x21466fcaddf73a97b06c6f540b2956d6bf2d6abb820f15d8a52a99a1eef372d0': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: false
  says: with the operator role granted, the owner's togglePreOrder call passes
  is: null
  for:
  - evidence-3
  - what
- id: preorder-gate
  source: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  file: PZMPO.sol
  line: 100
  has: require(preOrderLive, "Preorder period not started");
  says: a purchase reverts while the pre-order switch is off
  for:
  - notes
- id: probe
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  data: '0xe25b249f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000790d73023aa83664f57e13b41cad6ac194a0ffc56fd618f62251c267b740bac6100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f428c80cf1c4210891a281936996e46c51307a169bafbc014c3951bb51a1e21a6cc9afa89d7fb23f8f0f1ad152e146b3f720da709b76596ca63a09e4dfb937581c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x7211ac24f71ccecbce71d87956f523a0234978c7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Preorder period not started
  says: with the signer slot at a test key and the price at zero, that key's signature passes the signer check
  for:
  - what
- id: probe-ok
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  data: '0xe25b249f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000790d73023aa83664f57e13b41cad6ac194a0ffc56fd618f62251c267b740bac6100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f428c80cf1c4210891a281936996e46c51307a169bafbc014c3951bb51a1e21a6cc9afa89d7fb23f8f0f1ad152e146b3f720da709b76596ca63a09e4dfb937581c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x7211ac24f71ccecbce71d87956f523a0234978c7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000001cc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  reverts: false
  is: 0x
  says: with the signer slot at a test key and the pre-order on, the signed purchase succeeds
  for:
  - what
- id: mismatch
  call: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  data: '0xe25b249f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000790d73023aa83664f57e13b41cad6ac194a0ffc56fd618f62251c267b740bac6100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f428c80cf1c4210891a281936996e46c51307a169bafbc014c3951bb51a1e21a6cc9afa89d7fb23f8f0f1ad152e146b3f720da709b76596ca63a09e4dfb937581c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x7211ac24f71ccecbce71d87956f523a0234978c7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the same signature fails the signer compare while the real signer is stored
  for:
  - what
- id: erc1271
  bytecode: '0x7211ac24f71ccecbce71d87956f523a0234978c7'
  has: 1626ba7e
  absent: true
  says: the runtime bytecode has no ERC-1271 signature entry
  for:
  - notes
- id: safe-version
  call: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Gnosis Safe proxy running version 1.3.0
  for:
  - notes
- id: safe-threshold
  call: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe requires 2 of its owners to sign
  for:
  - notes
- id: safe-owners
  call: '0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c'
  fn: getOwners()(address[])
  is:
  - '0x2e0e10ea1ee4f224dba59a834085b13453b4d395'
  - '0x77504651f8c557dc2bdec392bd12264353b5ff59'
  - '0xee94119fce6806b09bfa9ee23ce5cee2436d5849'
  says: the owner Safe has three owners at the block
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
- who: r-7211ac24, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: PZMPO 0x7211ac24f71ccecbce71d87956f523a0234978c7 checks pre-order signatures
    with ECDSA against the stored signer in slot 2 (0x7f16...7359, an account with no code at the block); setSignerAddress
    is onlyOwner and the owner is a 2-of-3 Gnosis Safe holding DEFAULT_ADMIN_ROLE. The pre-order path is not active
    at the block (preOrderLive is false); the owner can grant OPERATOR_ROLE and call togglePreOrder to reopen it.
    The contract holds no ETH and had 0 calls in 90 days. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice settled: ECDSA.recover is compared with a stored signer (slot 2) that setSignerAddress (onlyOwner) replaces; owner holds DEFAULT_ADMIN_ROLE; preOrderLive false; signer has no code."
  claims: "5dbe45c110b3fec77d481eb19c29ce849227c9396989c589cc4de999c001c947"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 notice settled: ECDSA.recover is compared with a stored signer (slot 2) that setSignerAddress (onlyOwner) replaces; owner holds DEFAULT_ADMIN_ROLE; preOrderLive false; signer has no code."
  claims: "5dbe45c110b3fec77d481eb19c29ce849227c9396989c589cc4de999c001c947"
related: []
---

## What happens

PZMPO sells token pre-orders; buyers register with the stored signer's signature. The pre-order path is not active at the block; the owner can grant the operator role togglePreOrder needs. If the signer's account takes real code, purchases revert until the owner replaces it; a 7702 delegation works.

## Evidence

- [PZMPO](https://etherscan.io/address/0x7211ac24f71ccecbce71d87956f523a0234978c7#code) recovers each pre-order signature with ECDSA and requires it to equal the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x7211ac24f71ccecbce71d87956f523a0234978c7#code) replaces the stored signer; the owner's call succeeds and a non-owner call is refused.
- [preOrderLive](https://etherscan.io/address/0x7211ac24f71ccecbce71d87956f523a0234978c7#code) is false at the block; the owner holds the default admin role and can grant the operator role that togglePreOrder requires.

## Reviewer notes

### Mechanism

PZMPO is a pre-order contract. setRegisterPreOrder (PZMPO.sol lines 94-107) runs checkSigned (lines 36-56): token id in 1..1987, unclaimed, msg.value equal to preOrderPrice (1 ether at the block), the hash equal to ECDSA.toEthSignedMessageHash(hashPacked(msg.sender, nonce, tokenId)), and signerAddress == ECDSA.recover(_messageHash, _signature) (line 52). signerAddress is storage slot 2 (line 12); setSignerAddress (lines 116-121) writes it and is onlyOwner. owner() is 0xcc9b5d0f... (a 2-of-3 Gnosis Safe 1.3.0). ECDSA.recover (OZ 4.7.3) reverts 'ECDSA: invalid signature' when ecrecover returns address(0), which EIP-8151 makes the precompile return for a recovered account with real code; an EIP-7702 delegation still recovers. The path is not active at the block: preOrderLive is false (slot 3, byte 20). togglePreOrder (lines 58-61) is onlyRole(OPERATOR_ROLE); the owner holds DEFAULT_ADMIN_ROLE and getRoleAdmin(OPERATOR_ROLE) is DEFAULT_ADMIN_ROLE, so the owner can grant the role and toggle it on. Probes with a test key: slot 2 pointed at it and preOrderPrice zero, its signature passes the modifier and reverts 'Preorder period not started'; with preOrderLive also true the purchase succeeds; with the stored signer in slot 2 the same signature reverts 'Invalid signature'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the signed call has one ECDSA recovery and one compare (PZMPO.sol line 52); the runtime bytecode has no ERC-1271 selector.
- Ruled out: A fixed gas amount: the contract passes none; ECDSA.recover calls the ecrecover builtin with all remaining gas (ECDSA.sol line 157); no replay of this contract is in the dossier.
- Ruled out: A signature re-checked later after another party relied on it: the check runs in the same call that registers the buyer; no party acts on the signature first.
- Ruled out: A direct call by the buyer: setRegisterPreOrderDirect is onlyOwner (lines 77-84); the owner can register an address directly.
- Ruled out: A path closed for good: preOrderLive is false, but the owner holds DEFAULT_ADMIN_ROLE, OPERATOR_ROLE is administered by DEFAULT_ADMIN_ROLE, and the owner's grantRole and togglePreOrder calls pass, so it can be reopened.
- Ruled out: An implementation not used on its own: this is a standalone contract (6,661 bytes, no proxy); its constructor set the owner, admin role and signer, and owner() and slot 2 are set at the block.
- Ruled out: Copies: the dossier lists no other address running this code.
- Ruled out: The signer account 0x7f16518c... holds no code at the block, so its signature recovers today; the hazard starts only if that account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
