---
id: bondedecdsakeep-051e873b-signature-rechecked
format: 2
title: Keep fraud proofs and signatures fail if the keep key takes real code
status: confirmed
severity: MEDIUM
justification: 'No update path: if the key takes real code, signatures cannot be recorded and fraud proofs revert;
  nothing is locked.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  name: BondedECDSAKeep
  code: verified
  code_url: https://etherscan.io/address/0x76493884cd23510d77e7f1391071197f9dbd040f#code
  proxy_of: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  copies: 42
  family: 83ef46e97a4c756c9679cb1e2bf967b7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a new keep whose check accepts a key with real code before the keep key's address takes code; close
  this one.
evidence_level: source
checks:
- id: clone-code
  code: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  is: contract
  bytes: 45
  says: this address is a 45-byte EIP-1167 clone
  for:
  - what
- id: clone-impl
  bytecode: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  has: 76493884cd23510d77e7f1391071197f9dbd040f
  says: the clone's code fixes implementation 0x7649...040f
  for:
  - justification
  - what
- id: impl-code
  code: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  is: contract
  bytes: 17601
  says: the implementation holds the verified keep code
  for:
  - notes
- id: publickey
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: getPublicKey()(bytes)
  is: '0xe589c634014df9521a58c6331308ada11ed6507aec2a713f3b32c506fa9e85de6371fabadd574a1c80a43be68d96ac00cd0062150d3cfde3a85c02a47142fdf5'
  says: the keep's public key is set to 64 bytes
  for:
  - evidence-3
  - what
- id: derive
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  line: 710
  has: return address(uint160(uint256(keccak256(_publicKey))));
  says: the key's address is the last 20 bytes of keccak256 of the public key
  for:
  - evidence-1
  - what
- id: key-code
  code: '0x1c36f244631c36a14da310ec1392923dea4f65c2'
  is: empty
  says: the address derived from the keep's public key has no code
  for:
  - justification
- id: key-nonce
  nonce: '0x1c36f244631c36a14da310ec1392923dea4f65c2'
  is: 0
  says: the key's address has sent no transaction
  for:
  - justification
- id: submit-ecrecover
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 282
  - 285
  has: publicKeyToAddress(publicKey) == ecrecover(digest, _v, _r, _s)
  says: submitSignature accepts a signature only when ecrecover returns the stored key's address
  for:
  - evidence-1
  - justification
  - what
- id: submit-member
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 259
  - 261
  has: function submitSignature(bytes32 _r, bytes32 _s, uint8 _recoveryID) external onlyMember
  says: a keep member submits the keep's signature
  for:
  - notes
- id: fraud-check
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 611
  - 612
  has: publicKeyToAddress(publicKey) == ecrecover(_signedDigest, _v, _r, _s)
  says: checkSignatureFraud compares ecrecover with the stored key's address
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: fraud-submit
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 367
  - 382
  has: require(isFraud, "Signature is not fraudulent");
  says: submitSignatureFraud reverts unless the signature checks as fraud
  for:
  - evidence-2
  - justification
  - what
- id: fraud-return
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 614
  - 615
  has: return isSignatureValid && digests[_signedDigest] == 0;
  says: the fraud proof requires the digest was never requested
  for:
  - evidence-2
- id: fraud-slash
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 385
  - 391
  has: slash(uint256,address[])
  says: a proven fraud slashes each member's staked tokens
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: active
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: isActive()(bool)
  is: true
  says: the keep is active at the block
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: getOwner()(address)
  is: '0x6C2358f58ADaCfDCA57d1B1BBD3b930791dE15F7'
  says: the owner is 0x6C23...15F7
  for:
  - action
- id: members
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: getMembers()(address[])
  is:
  - '0x93a30cc97cEBC14576EaC6e14E1A5343a5c6022a'
  - '0x8C63B12BabefF8758C5AA18629ba2d19Ed6A0a58'
  - '0xF6F4E1E6127F369d74ECcE6523c59C75D24CE45C'
  says: the keep has three member addresses
  for:
  - notes
- id: member-stake
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: memberStake()(uint256)
  is: '100000000000000000000000'
  says: the member stake is 1e23 base units, nonzero
  for:
  - notes
- id: opened
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: getOpenedTimestamp()(uint256)
  is: '1589722541'
  says: the keep was opened in May 2020, before the key generation timeout
  for:
  - notes
- id: sign-open
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: sign(bytes32)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6C2358f58ADaCfDCA57d1B1BBD3b930791dE15F7'
  is: 0x
  says: the owner can request a signature at the block
  for:
  - justification
- id: close-open
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: closeKeep()()
  from: '0x6C2358f58ADaCfDCA57d1B1BBD3b930791dE15F7'
  is: 0x
  says: the owner can close the keep at the block
  for:
  - action
  - justification
- id: close-src
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 297
  - 300
  has: function closeKeep() external onlyOwner onlyWhenActive
  says: closeKeep is the owner's path to close the keep
  for:
  - action
- id: unlock-src
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  lines:
  - 686
  - 697
  has: tokenStaking.unlockStake(members[i]);
  says: closing the keep unlocks member stakes and frees bonds
  for:
  - justification
- id: keygen-timeout
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: hasKeyGenerationTimedOut()(bool)
  is: true
  says: key generation has timed out at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: keygen-src
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  line: 186
  has: require(!hasKeyGenerationTimedOut(), "Key generation timeout elapsed");
  says: submitPublicKey reverts once key generation times out
  for:
  - notes
- id: submitpubkey-closed
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: submitPublicKey(bytes)
  args:
  - '0xe589c634014df9521a58c6331308ada11ed6507aec2a713f3b32c506fa9e85de6371fabadd574a1c80a43be68d96ac00cd0062150d3cfde3a85c02a47142fdf5'
  from: '0x93a30cc97cEBC14576EaC6e14E1A5343a5c6022a'
  reverts_with: Key generation timeout elapsed
  says: no member can set or replace the public key now
  for:
  - action
  - evidence-3
  - justification
  - what
- id: init-closed
  call: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  fn: initialize(address,address[],uint256,uint256,uint256,address,address,address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  - 1
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000004'
  reverts_with: Contract already initialized
  says: the initializer cannot run again
  for:
  - action
  - what
- id: init-src
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  line: 531
  has: require(!isInitialized, "Contract already initialized");
  says: initialize is guarded by isInitialized
  for:
  - notes
- id: pubkey-write
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: solidity/contracts/BondedECDSAKeep.sol
  line: 222
  has: publicKey = _publicKey;
  says: publicKey is written only in submitPublicKey
  for:
  - action
- id: no-upgrade
  selector: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - action
  - justification
  - what
- id: no-upgrade2
  selector: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall function
  for:
  - action
  - justification
  - what
- id: eip1967
  storage: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation slot is set
  for:
  - justification
- id: slot-signing
  storage: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no signing is in progress at the block
  for:
  - notes
- id: balance-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  is: '0'
  says: the keep holds no ETH at the block
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a delegation still recovers
  for:
  - justification
  - what
- id: slash-reverts
  call: '0x6d1140a8c8e6fac242652f0a5a8171b898c67600'
  fn: slash(uint256,address[])(bool)
  args:
  - '100000000000000000000000'
  - - '0x93a30cc97cEBC14576EaC6e14E1A5343a5c6022a'
    - '0x8C63B12BabefF8758C5AA18629ba2d19Ed6A0a58'
    - '0xF6F4E1E6127F369d74ECcE6523c59C75D24CE45C'
  from: '0x051e873b29d9e1051ad6ef37fedd93459b642ac6'
  reverts_with: Stake is released
  says: 'the keep''s slash call on the three members reverts at the block: their stake is released'
  for:
  - evidence-2
  - justification
- id: slash-released-src
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: '@keep-network/keep-core/contracts/TokenStaking.sol'
  lines:
  - 403
  - 406
  has: '!_isStakeReleased(operator, operatorParams, msg.sender), "Stake is released"'
  says: slash reverts with Stake is released when the operator's stake is released
  for:
  - evidence-2
- id: stake-released-src
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: '@keep-network/keep-core/contracts/TokenStaking.sol'
  lines:
  - 658
  - 670
  has: return block.timestamp >= locks.getLockTime(_operatorContract);
  says: a finished undelegation releases the stake once the operator contract's lock has expired
  for:
  - evidence-2
  - justification
- id: undelegation-src
  source: '0x76493884cd23510d77e7f1391071197f9dbd040f'
  file: '@keep-network/keep-core/contracts/TokenStaking.sol'
  lines:
  - 646
  - 651
  has: uint256 finishedAt = undelegatedAt.add(undelegationPeriod);
  says: undelegation finishes undelegationPeriod after undelegatedAt
  for:
  - evidence-2
- id: undelegation-period
  call: '0x6d1140a8c8e6fac242652f0a5a8171b898c67600'
  fn: undelegationPeriod()(uint256)
  is: '5184000'
  says: the undelegation period is 5184000 seconds
  for:
  - evidence-2
- id: delegation-1
  call: '0x6d1140a8c8e6fac242652f0a5a8171b898c67600'
  fn: getDelegationInfo(address)(uint256,uint256,uint256)
  args:
  - '0x93a30cc97cEBC14576EaC6e14E1A5343a5c6022a'
  is:
  - '101000000000000000000000'
  - '1589430284'
  - '1600535197'
  says: member 0x93a3... undelegated at timestamp 1600535197 (Sept 2020)
  for:
  - evidence-2
- id: delegation-2
  call: '0x6d1140a8c8e6fac242652f0a5a8171b898c67600'
  fn: getDelegationInfo(address)(uint256,uint256,uint256)
  args:
  - '0x8C63B12BabefF8758C5AA18629ba2d19Ed6A0a58'
  is:
  - '101000000000000000000000'
  - '1589467483'
  - '1600534954'
  says: member 0x8C63... undelegated at timestamp 1600534954 (Sept 2020)
  for:
  - evidence-2
- id: delegation-3
  call: '0x6d1140a8c8e6fac242652f0a5a8171b898c67600'
  fn: getDelegationInfo(address)(uint256,uint256,uint256)
  args:
  - '0xF6F4E1E6127F369d74ECcE6523c59C75D24CE45C'
  is:
  - '101000000000000000000000'
  - '1589430744'
  - '1600535498'
  says: member 0xF6F4... undelegated at timestamp 1600535498 (Sept 2020)
  for:
  - evidence-2
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-051e873b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''then slashes the members'' staked tokens'' is false at the block: all three members
    undelegated in Sept 2020 and the keep''s lock expired in Nov 2020, so tokenStaking.slash(memberStake, members)
    called by the keep reverts ''Stake is released'' (TokenStaking.sol 403-406, 658-670); submitSignatureFraud emits
    SlashingFailed and slashes nothing (BondedECDSAKeep.sol 385-399). The bullet should say the slash already fails
    at the block and no tokens are slashed.; justification: ''fraud proofs di (the card was edited after this answer)'
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: Moved to signature-rechecked (PQ-15, MEDIUM): this BondedECDSAKeep clone checks its own threshold
    ECDSA signature against the address derived from its stored public key (submitSignature lines 282-285, checkSignatureFraud
    lines 611-612) with no ERC-1271 path, and neither the key nor the clone can be changed (key generation timed
    out, no upgrade path). Under EIP-8151 a key address with real code makes ecrecover return nothing, so submitSignature
    reverts and fraud proofs revert; the keep holds 0 ETH and the owner can close it. MEDIUM per the rubric (no
    update path, the affected function dies, nothing locked). Objections resolved: evidence-2 corrected to say submitSignatureFraud
    reverts unless the signature is fraud and the slash already fails at the block because the members'' stakes
    are released and the keep''s lock expired, so it slashes nothing (added slash-reverts, slash-released-src, stake-released-src,
    undelegation checks); justification corrected to say signatures cannot be recorded and fraud proofs revert,
    nothing locked. Refuter disagreed on the earlier text; reader resolved.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; the keep compares ecrecover with its fixed key address with no ERC-1271 path, key and clone are fixed, and the corrected slash wording and MEDIUM rating hold; no duplicate."
  claims: "c8fb4c8df55c69e77856f80227b505fd8baec9818ea6756c8c9d00f237e8828d"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submit-ecrecover and fraud-check compare ecrecover with the key's address, no ERC-1271; the challenger cannot make the key vouch; key-nonce, active, close-open and slash-reverts read"
  claims: "5aa6da963a0415b5a404bb7b03c12b76cf624c005567d136cbae825f493850a3"
related: []
---

## What happens

The keep checks ECDSA signatures against its stored key's address. If that address takes real code, signature submission and fraud proofs fail; a delegation still recovers. Neither amended rule helps: only the key's own code can vouch, not a challenger's; warming it only lowers the price.

## Evidence

- [submitSignature and checkSignatureFraud](https://etherscan.io/address/0x76493884cd23510d77e7f1391071197f9dbd040f#code) require ecrecover to equal the address of the keep's stored public key, with no ERC-1271 path.
- [submitSignatureFraud](https://etherscan.io/address/0x76493884cd23510d77e7f1391071197f9dbd040f#code) reverts unless the signature is fraud; the members' stakes are released, so it slashes nothing.
- [The keep](https://etherscan.io/address/0x051e873b29d9e1051ad6ef37fedd93459b642ac6#readContract) is active with its public key set, and key generation has timed out so no member can replace the key.

## Reviewer notes

### Mechanism

Clone 0x051e...ac6 delegates to BondedECDSAKeep 0x7649...040f (EIP-1167). submitSignature (lines 259-290, onlyMember) requires publicKeyToAddress(publicKey) == ecrecover(digest, 27+recoveryID, r, s) (line 283) and reverts 'Invalid signature' otherwise. checkSignatureFraud (596-616) requires _signedDigest == sha256(_preimage) and compares publicKeyToAddress(publicKey) == ecrecover(_signedDigest, v, r, s) (611-612); submitSignatureFraud (367-400, onlyWhenActive) requires it true (382) and calls tokenStaking.slash(memberStake, members) (385-391). publicKeyToAddress is address(uint160(uint256(keccak256(_publicKey)))) (710). publicKey is set only in submitPublicKey (185-224, line 222), which reverts once key generation times out (186), true at the block. initialize is guarded by isInitialized (531). At the block publicKey is 64 bytes, its address 0x1c36...f65c2 has no code and nonce 0, status is Active, signingStartTimestamp is 0, and owner 0x6C23...15F7 can call sign and closeKeep. Under EIP-8151 ecrecover returns empty when the recovered address has real code, so both comparisons fail: submitSignature reverts and checkSignatureFraud returns false, so submitSignatureFraud reverts and members are not slashed.

### Checks

- Header facts: this address alone, at block 26,438,999; 42 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: neither isValidSignature selector is in the implementation, and both checks only compare ecrecover with publicKeyToAddress(publicKey) (lines 282-285, 611-612).
- Ruled out: a fixed or capped gas amount: the implementation calls precompile 1 with GAS at both sites, so nothing fails with nobody migrating.
- Ruled out: a setter that replaces the key: publicKey is written only in submitPublicKey (line 222), which reverts 'Key generation timeout elapsed' at the block (line 186); initialize cannot run again (line 531).
- Ruled out: an upgrade path: the clone's 45-byte EIP-1167 code fixes implementation 0x7649...040f, the implementation has no upgradeTo or upgradeToAndCall selector, and the EIP-1967 slot is empty.
- Ruled out: funds locked: the keep holds 0 ETH; closeKeep succeeds for the owner at the block and unlocks member stakes and frees bonds, so the owner can close the keep and deploy a new one.
- Ruled out: the old row's shape: the checks verify the keep's own key, not a user's signature beside a direct call.
- Ruled out: a live fraud proof in the last transactions: no transaction is cited; the path is open while the keep is active, and submitSignatureFraud is permissionless (onlyWhenActive).
- Ruled out: the key's address taking code: the finding assumes the keep's signers could give it real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
