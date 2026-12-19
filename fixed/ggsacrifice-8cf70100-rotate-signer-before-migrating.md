---
id: ggsacrifice-8cf70100-rotate-signer-before-migrating
format: 2
title: Sacrifice claim stops accepting signatures if the signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key moves its account to real code, and the owner can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  name: GGSacrifice
  code: verified
  code_url: https://etherscan.io/address/0x8cf70100ee87a3105a4db1b5a941e3e43b004a94#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a02bef07e96b9a89cdd5870b550f158835cdfe5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSigner before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: contracts/GGSacrifice.sol
  lines:
  - 69
  - 75
  has: return keccak256(message).toEthSignedMessageHash().recover(signature) == account;
  says: _verify recovers the signature with ECDSA and compares the recovered address with the account it is given
  for:
  - evidence-1
  - justification
  - what
- id: usesigner
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: contracts/GGSacrifice.sol
  line: 96
  has: require(_verify(encoded, token, signer), "invalid token");
  says: sacrifice requires the signature to recover to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: contracts/GGSacrifice.sol
  lines:
  - 51
  - 53
  has: function setSigner(address _signer) external onlyOwner { signer = _signer; }
  says: the owner can replace the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: contracts/GGSacrifice.sol
  lines:
  - 57
  - 60
  has: function setOpen() external onlyOwner { state = State.Open;
  says: the owner can reopen the claim with setOpen
  for:
  - evidence-2
  - what
- id: open-require
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: contracts/GGSacrifice.sol
  line: 85
  has: require(state == State.Open, "sacrifice not open");
  says: sacrifice only runs while the claim is open
  for:
  - what
- id: burn
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: contracts/GGSacrifice.sol
  lines:
  - 100
  - 102
  has: seekers.safeTransferFrom(msg.sender, deadAddress, tokenIds[i]);
  says: sacrifice transfers the caller's Seekers tokens to the dead address
  for:
  - what
- id: seekers
  call: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  fn: seekers()(address)
  is: '0xaaf03a65cbd8f01b512cd8d530a675b3963de255'
  says: the Seekers NFT contract is 0xaaf03a65cbd8f01b512cd8d530a675b3963de255
  for:
  - what
- id: seekers-name
  call: '0xaaf03a65cbd8f01b512cd8d530a675b3963de255'
  fn: name()(string)
  is: Seekers
  says: the NFT contract is named Seekers
  for:
  - what
- id: dead
  call: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  fn: deadAddress()(address)
  is: '0x000000000000000000000000000000000000dead'
  says: deadAddress is 0x000000000000000000000000000000000000dEaD
  for:
  - what
- id: state
  call: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  fn: state()(uint8)
  is: 0
  says: the claim is closed at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  fn: owner()(address)
  is: '0x8a02bef07e96b9a89cdd5870b550f158835cdfe5'
  says: the owner is 0x8a02bef07e96b9a89cdd5870b550f158835cdfe5
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x8a02bef07e96b9a89cdd5870b550f158835cdfe5'
  is: empty
  says: the owner is an ordinary account, not a contract
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x8a02bef07e96b9a89cdd5870b550f158835cdfe5'
  is: 6
  says: the owner has sent 6 transactions by the block, so it is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  slot: '0x3'
  is: '0xbead558c7ed28278b2113e3bfb7811029647ccaa'
  says: the signer stored in slot 3 is 0xbead558c7ed28278b2113e3bfb7811029647ccaa
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xbead558c7ed28278b2113e3bfb7811029647ccaa'
  is: empty
  says: the stored signer's account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xbead558c7ed28278b2113e3bfb7811029647ccaa'
  is: 0
  says: the stored signer has sent no transaction by the block
  for:
  - notes
- id: no-1271
  bytecode: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: empty
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 174
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: an empty recovery from ecrecover is treated as an invalid signature
  for:
  - what
- id: revert
  source: '0x8cf70100ee87a3105a4db1b5a941e3e43b004a94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on an empty recovery'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8cf70100, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GGSacrifice 0x8cf70100: sacrifice (GGSacrifice.sol lines 84-104) requires state == State.Open (line
    85) and _verify(encoded, token, signer) (line 96), where _verify recovers with ECDSA and compares with the stored
    signer (lines 69-75). The claim is closed at the block (state 0) and the owner 0x8a02bef0 is a live codeless
    EOA (nonce 6) that can reopen with setOpen (lines 57-60) and replace the signer with setSigner (lines 51-53);
    the stored signer 0xbead558c has no code. PQ-17 INFORMATIONAL migration notice (candidate, source); no ERC-1271
    path. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: sacrifice recovers with ECDSA and requires the stored signer; the claim is closed at the block (state 0) and the owner can reopen it with setOpen; setSigner is onlyOwner and the owner is a live codeless EOA; the stored signer has no code; no ERC-1271 selectors; checks all re-ran green at block 26,438,999. PQ-17 INFORMATIONAL migration notice."
  claims: "7bccd94c2710d75c93ce4468e6ce74b85829f18d68dc1403ab0b722ec3807ae3"
related: []
---

## What happens

The claim is closed at the block; the owner can reopen it. Seekers holders then send their NFTs to a dead address with a signature from the stored signer. If that signer takes real code, sacrifice reverts for every signature until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x8cf70100ee87a3105a4db1b5a941e3e43b004a94#code) recovers the signature with ECDSA and requires it to match the stored signer in sacrifice.
- The [owner](https://etherscan.io/address/0x8a02bef07e96b9a89cdd5870b550f158835cdfe5) can replace the signer with setSigner and reopen the closed claim with setOpen.
- The stored [signer](https://etherscan.io/address/0xbead558c7ed28278b2113e3bfb7811029647ccaa) is an account without code at the block.

## Reviewer notes

### Mechanism

sacrifice (contracts/GGSacrifice.sol lines 84-104) requires state == State.Open (line 85), decodes (wallet, contractAddress, tokenIds), requires wallet == msg.sender and contractAddress == address(this), then requires _verify(encoded, token, signer) (line 96) and transfers each tokenId of seekers (0xaaf03a65cbd8f01b512cd8d530a675b3963de255, name Seekers) from msg.sender to deadAddress (0x000000000000000000000000000000000000dEaD) (lines 100-102). _verify (lines 69-75) computes keccak256(message).toEthSignedMessageHash() and calls OpenZeppelin ECDSA.recover, comparing the recovered address with the stored signer. The signer is set in the constructor (lines 28-31) and replaced only by setSigner (lines 51-53, onlyOwner). At block 26,438,999 owner() is 0x8a02bef07e96b9a89cdd5870b550f158835cdfe5 (no code, nonce 6) and storage slot 3 (signer) is 0xbead558c7ed28278b2113e3bfb7811029647ccaa (no code, nonce 0). state() is 0 (Closed), and the owner can reopen with setOpen (lines 57-60, onlyOwner). Under EIP-8151 ecrecover returns nothing when the recovered account has real code; ECDSA.recover then returns InvalidSignature and _throwError reverts with 'ECDSA: invalid signature' (ECDSA.sol lines 171-174 and 27), so sacrifice reverts until setSigner installs another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a fixed-gas finding: the recovery is a plain high-level ecrecover call inside OpenZeppelin ECDSA, no gas amount is fixed in the code, and the dossier holds no replays.
- Ruled out: Not a signature another party holds and acted on: the signer's signature is submitted in the same sacrifice call that uses it.
- Ruled out: Not fixed-signer or signer-upgrade-only: setSigner (onlyOwner) replaces the signer, and owner() 0x8a02bef07e96b9a89cdd5870b550f158835cdfe5 is an EOA with nonce 6 at the block, so a live key can rotate it.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the runtime code and _verify only calls ECDSA.recover.
- Ruled out: The msg.sender == tx.origin gate (noContract, lines 35-38) is not a signature check; the recovered address is compared only with the stored signer, not with the caller.
- Ruled out: One copy only: the dossier lists no other address running this code, and this address is not a proxy (dossier facts).
- Ruled out: Claim is closed at the block (state() = 0) but the owner can reopen it with setOpen; the finding stands as dormant.
- Ruled out: The stored signer has no code and nonce 0 at the block; a key that has never sent a transaction is presumed live, and it signs today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
