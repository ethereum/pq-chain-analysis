---
id: claimissuer-baf94865-rotate-signer-before-migrating
format: 2
title: Claims stop validating if the issuer's management key takes real code
status: confirmed
severity: INFORMATIONAL
justification: A 7702 delegation keeps working; an account taking real code breaks the claims it signs, and a key
  can be added first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  name: ClaimIssuer
  code: verified
  code_url: https://etherscan.io/address/0xbaf948657daf4315098644c9b7c880146174ff4e#code
  copies: 38
  family: 31b465e6b1976ebb496d5b6a7d7d3c50
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a separate claim key with addKey from the management account before it takes real code, and re-sign
  the claims it issued.
evidence_level: source
checks:
- id: name
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  line: 7
  has: contract ClaimIssuer is IClaimIssuer, Identity {
  says: the verified contract is ClaimIssuer
  for:
  - name
- id: claim-hash
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  lines:
  - 53
  - 55
  has: bytes32 dataHash = keccak256(abi.encode(_identity, claimTopic, data));
  says: the claim hash covers the identity, the topic and the data
  for:
  - what
- id: claim-prefix
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  line: 55
  has: Ethereum Signed Message
  says: the hash is prefixed as an Ethereum signed message before recovery
  for:
  - what
- id: claim-recover
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  line: 58
  has: address recovered = getRecoveredAddress(sig, prefixedHash);
  says: isClaimValid recovers the signer from the signature
  for:
  - evidence-1
  - what
- id: claim-hashaddr
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  line: 61
  has: bytes32 hashedAddr = keccak256(abi.encode(recovered));
  says: the recovered address is hashed and looked up as a key
  for:
  - evidence-1
  - what
- id: claim-check
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  line: 65
  has: if (keyHasPurpose(hashedAddr, 3) && (isClaimRevoked(sig) == false)) {
  says: a claim passes only for a claim-purpose key and an unrevoked signature
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  line: 563
  has: address recoveredAddress = ecrecover(dataHash, va, ra, sa);
  says: the signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - what
- id: purpose
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 477
  - 493
  has: if (purpose == 1 || purpose == _purpose) return true;
  says: a management key passes the claim-purpose test
  for:
  - evidence-1
  - what
- id: onlymgr
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 28
  - 32
  has: require(msg.sender == address(this) || keyHasPurpose(keccak256(abi.encode(msg.sender)), 1)
  says: addKey admits the identity itself or a caller whose address holds a management key
  for:
  - action
  - evidence-2
  - what
- id: addkey
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 181
  - 187
  has: function addKey(bytes32 _key, uint256 _purpose, uint256 _type)
  says: addKey stores a key with a purpose
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/ClaimIssuer.sol'
  lines:
  - 16
  - 22
  has: function revokeClaimBySignature(bytes calldata signature) external override delegatedOnly onlyManager {
  says: a management key can revoke a claim signature
  for:
  - notes
- id: keys1
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 1
  is:
  - '0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5'
  says: the issuer holds one management key
  for:
  - evidence-2
  - what
- id: keys2
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 2
  is: []
  says: no action key is held
  for:
  - what
- id: keys3
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 3
  is: []
  says: no claim-signing key is held
  for:
  - what
- id: keys4
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: getKeysByPurpose(uint256)(bytes32[])
  args:
  - 4
  is: []
  says: no encryption key is held
  for:
  - what
- id: mgmt-claim
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: keyHasPurpose(bytes32,uint256)(bool)
  args:
  - '0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5'
  - 3
  is: true
  says: the management key passes the claim-purpose test
  for:
  - evidence-2
  - what
- id: zero-claim
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: keyHasPurpose(bytes32,uint256)(bool)
  args:
  - '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563'
  - 3
  is: false
  says: the hash of the zero address holds no purpose, so a failed recovery matches nothing
  for:
  - what
- id: mgmt-adds
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: addKey(bytes32,uint256,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 3
  - 1
  from: '0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea'
  is: true
  says: the account 0x5979d0e5... is accepted as a management key by addKey
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mgmt-only
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: addKey(bytes32,uint256,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 3
  - 1
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Permissions: Sender does not have management key'
  says: no other sender can add a key
  for:
  - notes
- id: execute
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 79
  - 102
  has: if (keyHasPurpose(keccak256(abi.encode(msg.sender)), 1)) {
  says: the identity acts through execute only for a management or action key
  for:
  - notes
- id: approve
  source: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  file: '@onchain-id/solidity/contracts/Identity.sol'
  lines:
  - 220
  - 234
  has: require(keyHasPurpose(keccak256(abi.encode(msg.sender)), 1), "Sender does not have management key");
  says: approve needs a management key for a call to the identity itself
  for:
  - notes
- id: key-code
  code: '0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea'
  is: delegation
  target: '0xdab6351800f3b48ebb518259950303dbffc2ad18'
  says: the key's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
  - what
- id: key-nonce
  nonce: '0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea'
  is: 22
  says: the key's account has sent 22 transactions, so it is live
  for:
  - evidence-2
- id: slot6
  storage: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  slot: 6
  is: 257
  says: the issuer is initialized and open to interaction
  for:
  - notes
- id: version
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: version()(string)
  is: 2.2.1
  says: the runtime code reports ONCHAINID version 2.2.1
  for:
  - notes
- id: code-bytes
  code: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  is: contract
  bytes: 11687
  says: the address runs its own 11,687-byte code
  for:
  - notes
- id: no-1271
  bytecode: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent, so a signer contract is never asked
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent
  for:
  - notes
- id: ec-all-gas
  bytecode: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the STATICCALL to precompile 1 is given all remaining gas
  for:
  - notes
- id: init-reverts
  call: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  fn: initialize(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Initial key was already setup.
  says: the issuer cannot be re-initialized with another key
  for:
  - notes
- id: ref-eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbaf948657daf4315098644c9b7c880146174ff4e'
  is: 0
  says: the issuer holds no ETH
  for:
  - notes
- id: keyadded
  logs: '0xbaf948657daf4315098644c9b7c880146174ff4e'
  topic: '0x480000bb1edad8ca1470381cc334b1917fbd51c6531f3a623ea8e0ec7e38a6e9'
  topics:
  - '0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: 25536435
  to: 25536435
  count: 1
  has: '0x0c083f4842fdbf3d8c253cb7a10d5dc9eee0b77b54ddef51dc2863485454c8a5'
  says: the constructor added the one key with purpose 1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-baf94865-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClaimIssuer (verified on Blockscout; source-based) validates a claim by recovering the signature
    with ecrecover and requiring a key with claim purpose (ClaimIssuer.sol 53-65, Identity.sol 489); the only key''s
    account 0x5979 is an EIP-7702 delegation, and addKey from that account works today, so a claim key can be added
    before the account takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). The card was sent
    back once: the refuter showed the code is verified and the card had to carry the name ClaimIssuer and source
    checks; the fresh author did that. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isClaimValid recovers with ecrecover (ClaimIssuer.sol 53-65) and requires keyHasPurpose(_,3); the only key's account 0x5979 is a 7702 delegation and addKey from it works; name ClaimIssuer matches the source"
  claims: "443ec63f39a33e5618cb491e6a4caf6c5314495fb898bdca5a31a2ea52081357"
related: []
---

## What happens

A claim is valid only when its signature recovers to a key this issuer holds for signing claims. Its one key is a management key whose account holds an EIP-7702 delegation. If that account takes real code, the claims it signs stop validating; a new key can be added first.

## Evidence

- [isClaimValid](https://eth.blockscout.com/address/0xbaf948657daf4315098644c9b7c880146174ff4e?tab=contract) recovers the signer with ecrecover, requires claim purpose 3 and an unrevoked signature.
- [The account of its one key](https://etherscan.io/address/0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea) holds an EIP-7702 delegation, so its claims still validate, and it can add a replacement key.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

isClaimValid (ClaimIssuer.sol, lines 46-70) hashes keccak256(abi.encode(identity, topic, data)), prefixes it as an Ethereum signed message, recovers the signer with getRecoveredAddress (Identity.sol, lines 537-566; ecrecover at line 563), hashes the recovered address and returns true when keyHasPurpose(hash, 3) and the signature is not revoked (ClaimIssuer.sol, line 65). keyHasPurpose (lines 477-493) also returns true for purpose 1, so a management key counts as a claim key. addKey (lines 181-210) is onlyManager (lines 28-32): the caller must be the identity itself or a purpose-1 key holder, and the identity's own call goes through execute or approve (lines 79-102, 220-269), which need a management or action key. So 0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea is the only account that can add one. At the block getKeysByPurpose(1) is [keccak256(abi.encode(0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea))], purposes 2, 3 and 4 are empty, and keyHasPurpose(that hash, 3) is true. That account holds a 7702 delegation to 0xdab6351800f3b48ebb518259950303dbffc2ad18, has nonce 22 and added the one key at creation (KeyAdded, purpose 1). Not a proxy; version 2.2.1.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: No ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code; getRecoveredAddress is a plain ecrecover.
- Ruled out: Not a fixed-gas recovery: Solidity's ecrecover forwards all remaining gas, and the runtime code's STATICCALL to precompile 1 is preceded by GAS.
- Ruled out: Live: the key's account holds a 7702 delegation, not real code, and has sent 22 transactions; slot 6 is 0x0101 and isClaimValid has no pause.
- Ruled out: Cannot be re-initialized: initialize reverts 'Initial key was already setup.'
- Ruled out: The key can be replaced: addKey from 0x5979d0e5a7e6ab00dfa857daea1349a58f8668ea returns true; from another sender it reverts 'Permissions: Sender does not have management key'.
- Ruled out: Not stated: whether that account could still call addKey after it takes real code (EIP-3607 stops an account with code sending a transaction, EIP-8141 lets a migrated one send a frame transaction); the card says only that a key can be added first.
- Ruled out: Not a rated finding for issued claims: the issuer can revoke a signature with revokeClaimBySignature without migrating, so this is a notice.
- Ruled out: Not a replay: 0x3d70bbd1... runs at 0xa7089168..., whose code hash 0x32fc280a... differs from this address's 0x47284d29..., so it is not cited; the delegation fact rests on the EIP.
- Ruled out: This address holds no ETH or priced tokens and the 90-day read counts no calls to it; the notice rests on the key.
- Ruled out: 38 addresses run this code; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
