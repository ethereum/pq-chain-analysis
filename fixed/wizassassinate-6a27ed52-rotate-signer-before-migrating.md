---
id: wizassassinate-6a27ed52-rotate-signer-before-migrating
format: 2
title: WizAssassinate stops if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: It works until the signer account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  name: WizAssassinate
  code: verified
  code_url: https://etherscan.io/address/0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666#code
  copies: 2
  family: ab1e36a7686dbd2b518e7db7fdd2c1cd
  upgradeable: 'no'
  admin: '0xcb7a92f2e8dca5376195f7287b9724da83aa693f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setAssassin to replace the signer before moving the owner account to real code.
evidence_level: source
checks:
- id: sig
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: contracts/WizAssassinate.sol
  line: 50
  has: return _dompiAddress == data.toEthSignedMessageHash().recover(signature);
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: contracts/WizAssassinate.sol
  line: 49
  has: bytes32 data = keccak256(abi.encodePacked(tokenId, shroomToBurn, currentOwner, timeLimit, nonce));
  says: the signed message binds the token, shroom amount, current owner, time limit and nonce
  for:
  - evidence-1
  - what
- id: assassinate-sig
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: contracts/WizAssassinate.sol
  line: 39
  has: require(_isValidSignature(signature, tokenId, shroomToBurn, currentOwner, timeLimit, nonce), 'Invalid signature');
  says: assassinate rejects the call unless the signature check passes
  for:
  - what
- id: burn
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: contracts/WizAssassinate.sol
  line: 41
  has: _wizNFTContract.burnFromAltar(tokenId);
  says: a valid call burns the WizNFT through burnFromAltar
  for:
  - what
- id: setter
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: contracts/WizAssassinate.sol
  lines:
  - 53
  - 55
  has: function setAssassin(address assassin) public onlyOwner { _dompiAddress = assassin; }
  says: setAssassin, restricted to the owner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the onlyOwner check
  for:
  - evidence-2
  - what
- id: owner
  call: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  fn: owner()(address)
  is: '0xcb7a92f2e8dca5376195f7287b9724da83aa693f'
  says: the owner is 0xcb7a92f2e8dca5376195f7287b9724da83aa693f
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xcb7a92f2e8dca5376195f7287b9724da83aa693f'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xcb7a92f2e8dca5376195f7287b9724da83aa693f'
  is: 2785
  says: the owner account has sent 2,785 transactions, so its key is live
  for:
  - notes
- id: signer-slot
  storage: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  slot: 5
  is: '0x000000000000000000000000cb7a92f2e8dca5376195f7287b9724da83aa693f'
  says: storage slot 5, the signer slot, holds the owner's address
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: signer-proof
  call: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  fn: assassinate(bytes,uint256,uint256,address,uint256,uint256)()
  args:
  - '0x259668c3c7bb3f8da3cac3f3a6183d7e01a780c8dd40f6ce3ee2485576aa8040701edfc465016efbf9c8afc4da971bea8ed45751ca2931516f3465393c9413eb1c'
  - 10
  - 0
  - '0x9abe564c083a80334e2f44b412e85603a179417f'
  - 2000000000
  - 0
  from: '0xcb7a92f2e8dca5376195f7287b9724da83aa693f'
  override:
    '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: null
  says: with slot 5 set to a test address, that address's signature passes the check
  for:
  - what
- id: sig-rejected
  call: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  fn: assassinate(bytes,uint256,uint256,address,uint256,uint256)()
  args:
  - '0x259668c3c7bb3f8da3cac3f3a6183d7e01a780c8dd40f6ce3ee2485576aa8040701edfc465016efbf9c8afc4da971bea8ed45751ca2931516f3465393c9413eb1c'
  - 10
  - 0
  - '0x9abe564c083a80334e2f44b412e85603a179417f'
  - 2000000000
  - 0
  from: '0xcb7a92f2e8dca5376195f7287b9724da83aa693f'
  reverts_with: Invalid signature
  says: without the override, the same signature is rejected as invalid
  for:
  - notes
- id: ecrecover
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature check calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 174
  - 176
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery result becomes address(0) with InvalidSignature
  for:
  - what
- id: revert
  source: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on that error'
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns empty output when the recovered account has real code, but not for a 7702 delegation
  for:
  - justification
  - what
- id: paused
  call: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: wiz-altar
  call: '0xe5e771bc685c5a89710131919c616c361ff001c6'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  is: true
  says: WizNFT lists this contract as an altar
  for:
  - evidence-3
- id: skull-altar
  call: '0x1a7598c6cb6f63fda0ddf4f7129fca3c9a779c84'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  is: true
  says: Skull lists this contract as an altar
  for:
  - evidence-3
- id: shroom-bank
  call: '0x7aa46b190eef75e1249690fa7a1d9e7e6786dd71'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  is: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  says: Shroom treats this contract as a bank
  for:
  - evidence-3
- id: skull-paused
  call: '0x1a7598c6cb6f63fda0ddf4f7129fca3c9a779c84'
  fn: paused()(bool)
  is: false
  says: Skull is not paused at the block
  for:
  - notes
- id: erc1271-absent
  bytecode: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: status
  storage: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  slot: 1
  is: 1
  says: storage slot 1, the reentrancy status, holds 1 (not entered)
  for:
  - notes
- id: rotate
  call: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  fn: setAssassin(address)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0xcb7a92f2e8dca5376195f7287b9724da83aa693f'
  is: null
  says: the owner can call setAssassin to replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666'
  fn: setAssassin(address)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is rejected by onlyOwner
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6a27ed52, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WizAssassinate 0x6a27ed52: assassinate burns a WizNFT on an ECDSA signature from the stored signer
    (the owner 0xcb7a...693f, slot 5, no code, nonce 2,785); setAssassin is onlyOwner and replaces it. The path
    is open at the block (unpaused, WizNFT/Skull altars and Shroom bank set). INFORMATIONAL PQ-17 migration notice.
    Refuter agreed; no corrections.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: assassinate requires ECDSA signature from stored _dompiAddress (line 50), setAssassin (onlyOwner) replaces it (lines 53-55), owner is EOA 0xcb7a92f2e8dca5376195f7287b9724da83aa693f (nonce 2785, no code), signer slot 5 holds that address, contract unpaused, altars and bank configured; PQ-17 fits."
  claims: "fbe5ba210c35c49ac1fe61b13eca3288b4dbcb00ce7501a755517b90cddd103a"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: assassinate requires ECDSA signature from stored _dompiAddress (line 50), setAssassin (onlyOwner) replaces it (lines 53-55), owner is EOA 0xcb7a92f2e8dca5376195f7287b9724da83aa693f (nonce 2785, no code), signer slot 5 holds that address, contract unpaused, altars and bank configured; PQ-17 fits."
  claims: "fbe5ba210c35c49ac1fe61b13eca3288b4dbcb00ce7501a755517b90cddd103a"
related: []
---

## What happens

assassinate burns a WizNFT when the caller presents an ECDSA signature from the stored signer. The owner can replace that signer with setAssassin. If the signer account takes real code, its signature stops recovering and calls fail until a new signer is set; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x6a27ed5248d0557d016c0aa2d5ffa59fe273e666#code) recovers the signature with ECDSA and compares it with the stored signer.
- setAssassin replaces that signer, and only the [owner](https://etherscan.io/address/0xcb7a92f2e8dca5376195f7287b9724da83aa693f) can call it; the owner account is an EOA and the current signer.
- The contract is unpaused, and [WizNFT](https://etherscan.io/address/0xe5e771bc685c5a89710131919c616c361ff001c6#code) and [Skull](https://etherscan.io/address/0x1a7598c6cb6f63fda0ddf4f7129fca3c9a779c84#code) list it as an altar and Shroom as a bank.

## Reviewer notes

### Mechanism

assassinate (WizAssassinate.sol lines 36-46) is nonReentrant and whenNotPaused. It checks timeLimit and that currentOwner owns the WizNFT, then calls _isValidSignature (lines 48-51): keccak256(abi.encodePacked(tokenId, shroomToBurn, currentOwner, timeLimit, nonce)), toEthSignedMessageHash and OpenZeppelin ECDSA.recover 4.4.1, compared with _dompiAddress. It then burns the WizNFT, moves Shroom from the caller to _shroomBank and mints Skull to caller and victim. _dompiAddress is set to the deployer in the constructor (line 32) and replaced by setAssassin (lines 53-55, onlyOwner). At block 26,438,999: owner() and storage slot 5 (the signer slot; slot 6 also holds it) are 0xcb7a92f2e8dca5376195f7287b9724da83aa693f, an EOA with nonce 2,785; paused() is false; WizNFT and Skull list the contract as an altar and Shroom as a bank; Skull is unpaused. With slot 5 overridden to a test address, that address's signature passes; without the override the call reverts Invalid signature. Under EIP-8151 ecrecover returns empty output when the recovered account has real code (a 7702 delegation still returns it), so ECDSA.recover sees address(0) and reverts 'ECDSA: invalid signature'.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 path: _isValidSignature calls OpenZeppelin ECDSA.recover only; the ERC-1271 selector 0x1626ba7e is absent from the 4,301-byte runtime code.
- Ruled out: No fixed gas amount on the recovery: OpenZeppelin ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 173), which forwards all gas, and the dossier holds no replay showing a sender gas-limit failure.
- Ruled out: The signed path is open at the block: paused() is false, the owner/signer account is an EOA with nonce 2,785, WizNFT and Skull list this contract as an altar, Shroom treats it as a bank, and Skull is not paused.
- Ruled out: Not a proxy or an unused implementation: the address has its own owner, signer and game-contract state, and no delegatecall or upgrade path is in the runtime code.
- Ruled out: The dossier holds no scan, use or replay data for this address (a row added in review), so no replay or sender gas-limit finding is cited.
- Ruled out: The header's copies count (2) is the row's study data; this card covers this address's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
