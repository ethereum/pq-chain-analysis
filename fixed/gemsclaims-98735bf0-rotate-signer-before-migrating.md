---
id: gemsclaims-98735bf0-rotate-signer-before-migrating
format: 2
title: GemsClaims claims fail once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop until the owner replaces the signer; the owner can rotate it before the signer's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  name: GemsClaims
  code: verified
  code_url: https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code
  copies: 2
  family: 90b45ddb446812dd9b2dbcfc617d2926
  upgradeable: 'no'
  admin: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call changeSigner to replace the signer before its account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: claim-sign
  source: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  file: contracts/GemsClaim/GemsClaims.sol
  line: 160
  has: _verifySign(amountToClaim, ids, quantity, v, r, s);
  says: claimGems verifies the claim signature before paying
  for:
  - evidence-1
  - justification
  - what
- id: verify-sign
  source: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  file: contracts/GemsClaim/GemsClaims.sol
  lines:
  - 257
  - 261
  has: bytes32 encodedMessageHash = keccak256(abi.encodePacked(msg.sender, gemsTokenAmount, ids, quantity)); if
    (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s)) { revert
    InvalidSignature(); }
  says: the claim hash is recovered with ECDSA and must equal the stored signer wallet
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: the recovery calls the ecrecover precompile and treats an empty recovery as invalid
  for:
  - evidence-1
  - justification
  - what
- id: claim-pay
  source: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  file: contracts/GemsClaim/GemsClaims.sol
  line: 178
  has: GEMS.safeTransferFrom(gemsWallet, msg.sender, amountToClaim);
  says: claimGems pays the caller's GEMS claim from the gems wallet
  for:
  - evidence-3
  - what
- id: set-signer
  source: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  file: contracts/GemsClaim/GemsClaims.sol
  lines:
  - 203
  - 213
  has: 'function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner { address oldSigner
    = signerWallet; if (oldSigner == newSigner) { revert IdenticalValue(); } emit SignerUpdated({ oldSigner: oldSigner,
    newSigner: newSigner }); signerWallet = newSigner; }'
  says: changeSigner is restricted to the owner and replaces the stored signer wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 67
  has: function _checkOwner() internal view virtual { if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender());
    } }
  says: onlyOwner rejects any caller other than owner()
  for:
  - action
  - evidence-2
- id: setter-reverts
  call: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  fn: changeSigner(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001'
  says: a caller other than the owner cannot replace the signer
  for:
  - evidence-2
- id: owner
  call: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  fn: owner()(address)
  is: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  says: owner() is the Safe that can call changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  is: contract
  bytes: 171
  says: the owner is a contract, a Safe proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-safe
  call: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe requires 2 of its owners to execute a transaction
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-owners
  call: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  fn: getOwners()(address[])
  is:
  - '0x5262237152d21afe443a50CE636d276140Ea3a42'
  - '0x3418FAc29e53876a6018f278977b4Cd95B6dF092'
  - '0xC608e7BE099103C7c807fCAC7561817661ed6511'
  - '0xB298b6793AE1959BbF6F3bCf5c7d1ED061E98718'
  - '0x92b47dcEeD44ee13B2A9A824b04103cb9fA2063d'
  - '0x05F1d4d998c3905b7A70B6c36D161Bfc3d2183ea'
  - '0x9cFe78bba6D25EC1ca62650ee99dafd91696AF08'
  says: the owner Safe has 7 owners at this block
  for:
  - notes
- id: owner-nonce
  call: '0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae'
  fn: nonce()(uint256)
  is: 11
  says: the owner Safe has executed 11 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-set
  call: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  fn: signerWallet()(address)
  is: '0xfd90FD4D1199fBb6f9F0fFf72E63EAD9F7de67eD'
  says: the stored signer wallet is set at this block
  for:
  - evidence-1
  - what
- id: signer-empty
  code: '0xfd90fd4d1199fbb6f9f0fff72e63ead9f7de67ed'
  is: empty
  says: the signer account holds no code at this block
  for:
  - evidence-2
  - what
- id: root
  call: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  fn: root()(bytes32)
  is: '0x689157beee173a26bcd5ae1005d01b28c3581532c08acf37ca06dde4ddc5fa60'
  says: the claim merkle root is set
  for:
  - notes
- id: gems-wallet
  call: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  fn: gemsWallet()(address)
  is: '0xF260948d66e6be1E685335E2ff7490EC79145eAb'
  says: the gems wallet that pays claims is set
  for:
  - evidence-3
  - what
- id: gems-balance
  call: '0x3010ccb5419f1ef26d40a7cd3f0d707a0fa127dc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xF260948d66e6be1E685335E2ff7490EC79145eAb'
  is: 2347734498312992297774000
  says: the gems wallet holds GEMS tokens at this block
  for:
  - evidence-3
  - what
- id: gems-allowance
  call: '0x3010ccb5419f1ef26d40a7cd3f0d707a0fa127dc'
  fn: allowance(address,address)(uint256)
  args:
  - '0xF260948d66e6be1E685335E2ff7490EC79145eAb'
  - '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  is: 2347734498312992297774000
  says: the gems wallet has approved this contract to transfer its GEMS
  for:
  - evidence-3
  - what
- id: code-here
  code: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  is: contract
  bytes: 5515
  says: this address runs the deployed contract code itself
  for:
  - notes
- id: no-1271
  bytecode: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x98735bf026b014b3004a36e7f2b322a9dfa602c9'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent from the runtime code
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
- who: r-98735bf0-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GemsClaims 0x98735bf0: claimGems (GemsClaims.sol 146-185) calls _verifySign (249-262) before the
    merkle proof; _verifySign hashes keccak256(abi.encodePacked(msg.sender, gemsTokenAmount, ids, quantity)) with
    the eth_sign prefix and requires ECDSA.recover(...) == signerWallet (OpenZeppelin ECDSA.sol 139-147, ecrecover
    precompile, empty result reverts), then pays from gemsWallet 0xF260948d66e6be1E685335E2ff7490EC79145eAb (holds
    2,347,734.498 GEMS and has approved this contract for the same). signerWallet 0xfd90FD4D1199fBb6f9F0fFf72E63EAD9F7de67eD
    holds no code (nonce 0); changeSigner (203-213) is onlyOwner; owner() is Safe 0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae
    (threshold 2, 7 owners, nonce 11); a non-owner changeSigner simulation reverts OwnableUnauthorizedAccount. No
    ERC-1271 selector. Claim path open (root set, wallet funded and approved); PQ-17 migration notice INFORMATIONAL
    fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: claimGems (GemsClaims.sol 146-185) calls _verifySign (249-262) before the merkle proof; _verifySign hashes keccak256(abi.encodePacked(msg.sender, gemsTokenAmount, ids, quantity)) with the eth_sign prefix and requires ECDSA.recover(...) == signerWallet (OpenZeppelin ECDSA.sol 139-147, ecrecover precompile, empty result reverts), then claimGems pays from gemsWallet 0xF260948d66e6be1E685335E2ff7490EC79145eAb, which holds GEMS and has approved this contract (claim-pay, gems-balance, gems-allowance). signerWallet 0xfd90...67eD holds no code; changeSigner (onlyOwner) replaces it; owner() is Safe 0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae (171 bytes, threshold 2, 7 owners, nonce 11), setter simulation from a non-owner reverts. No ERC-1271 path. PQ-17 migration notice INFORMATIONAL fits (claim path open, nothing fails without migration); no other finding for this address."
  claims: "99c4f2e1c7866e644af2a402cb355793aa867f586fab22f7f3fea208a6939e91"
related: []
---

## What happens

GemsClaims pays GEMS claims from the gems wallet to callers whose claim the stored signer signed with ECDSA. If the signer's account takes real code, recovery returns nothing and claims revert until the owner replaces the signer with changeSigner; an EIP-7702 delegation keeps working.

## Evidence

- [GemsClaims](https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code) recovers each claim signature with ECDSA and requires it to equal the stored signer.
- [changeSigner](https://etherscan.io/address/0x98735bf026b014b3004a36e7f2b322a9dfa602c9#code) lets the owner replace the signer; the owner is a live Safe and the signer account holds no code.
- [The gems wallet](https://etherscan.io/address/0xF260948d66e6be1E685335E2ff7490EC79145eAb) holds GEMS and has approved this contract to pay claims.

## Reviewer notes

### Mechanism

claimGems (GemsClaims.sol lines 146-185) calls _verifySign (lines 249-262) before checking the merkle proof. _verifySign hashes keccak256(abi.encodePacked(msg.sender, gemsTokenAmount, ids, quantity)) with the eth_sign prefix and requires the recovered address to equal signerWallet through OpenZeppelin ECDSA.recover (ECDSA.sol lines 139-147), which calls the ecrecover precompile and treats an empty result as an error. Under EIP-8151 ecrecover returns empty output once the recovered account has real code, so recovery fails and claimGems reverts until signerWallet is changed. At this block signerWallet is 0xfd90FD4D1199fBb6f9F0fFf72E63EAD9F7de67eD, an EOA with no code and nonce 0; root is set, and gemsWallet 0xF260948d66e6be1E685335E2ff7490EC79145eAb holds GEMS and has approved this contract for them, so the claim path is open. changeSigner (lines 203-213) is onlyOwner and writes signerWallet; owner() is 0x574197bdf0f7c3b68732a2c07a9b653f0bf21bae, a Safe proxy with threshold 2, 7 owners and nonce 11, so the owner can rotate the signer. No ERC-1271 path exists and no other function calls _verifySign.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySign compares ECDSA.recover directly with signerWallet, and the runtime code contains neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: the key unset or already a contract: signerWallet() is 0xfd90FD4D1199fBb6f9F0fFf72E63EAD9F7de67eD at the block and the account has no code (nonce 0).
- Ruled out: a setter nobody can call: changeSigner is onlyOwner, owner() is a Safe with threshold 2, 7 owners and nonce 11, and a random caller reverts OwnableUnauthorizedAccount.
- Ruled out: a closed path: root is nonzero, signerWallet is set, gemsWallet holds GEMS and has approved this contract to transfer them, and the source has no pause or disable function.
- Ruled out: a direct call without a signature: claimGems always calls _verifySign (line 160), and no other function pays claims or uses _verifySign.
- Ruled out: a signature rechecked after another party relied on it (PQ-15): the signature is checked in the same call that pays the claim.
- Ruled out: a fixed gas amount: the recovery is a direct Solidity call to ecrecover with all gas, not a gas-capped call.
- Ruled out: an unused implementation: this is a standalone contract (5,515 bytes, no proxy) with owner, signer, root and gems wallet set at the block; one other address runs this code, not reviewed here.
- Ruled out: a break under EIP-8151 with nobody migrating: no signature is recovered until a claim is submitted, and the change stops recovery only once the signer's account has real code; the dossier records no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
