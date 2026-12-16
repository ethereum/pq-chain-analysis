---
id: kannasale-91d5ef7a-signed-shortcut-lost
format: 2
title: KannaSale claim managers lose signed claims if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A claim manager loses the signed claim only if its account takes real code; it can still release
  tokens directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  name: KannaSale
  code: verified
  code_url: https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code
  copies: 2
  family: c7fd35dc65f2505c69c17328ab97bb2b
  upgradeable: 'no'
  admin: '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a claim manager moving to real code with removeClaimManager and addClaimManager, or tell it to call
  unlockSupply and claim.
evidence_level: source
checks:
- id: recover
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  line: 190
  has: address signer = ECDSA.recover(signedMessage, signature);
  says: claimLocked recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  line: 192
  has: _checkRole(CLAIM_MANAGER_ROLE, signer);
  says: the recovered signer must hold the claim manager role
  for:
  - evidence-1
  - justification
  - what
- id: lockcheck
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  line: 184
  has: require(knnLocked >= amountInKNN, "Insufficient locked amount");
  says: claimLocked releases only tokens in the locked supply
  for:
  - what
- id: claimpay
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  lines:
  - 251
  - 259
  has: knnToken.transfer(recipient, amountInKNN);
  says: the claim transfers the claimed KNN to the recipient
  for:
  - evidence-2
  - what
- id: unlockfn
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  lines:
  - 139
  - 142
  has: function unlockSupply(
  says: unlockSupply is callable only by a holder of the claim manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unlockdec
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  line: 145
  has: knnLocked -= amountInKNN;
  says: unlockSupply lowers the locked supply
  for:
  - evidence-2
  - what
- id: claimfn
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  lines:
  - 153
  - 157
  has: function claim(address recipient, uint256 amountInKNN, uint256 ref) external onlyRole(CLAIM_MANAGER_ROLE)
    {
  says: claim is a direct call open only to a claim manager
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addfn
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  lines:
  - 84
  - 86
  has: function addClaimManager(address claimManager) external onlyOwner {
  says: the owner can grant the claim manager role
  for:
  - action
- id: remfn
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  lines:
  - 99
  - 101
  has: function removeClaimManager(address claimManager) external onlyOwner {
  says: the owner can revoke the claim manager role
  for:
  - action
- id: endfn
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  lines:
  - 204
  - 207
  has: uint256 leftover = availableSupply();
  says: end transfers only the available supply, leaving locked tokens
  for:
  - notes
- id: availfn
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: contracts/KannaSale.sol
  lines:
  - 116
  - 118
  has: return knnToken.balanceOf(address(this)) - knnLocked;
  says: available supply is the token balance minus the locked supply
  for:
  - notes
- id: ecdsa-gas
  source: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover built-in with no gas limit
  for:
  - notes
- id: no1271
  bytecode: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: owner()(address)
  is: '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
  says: the owner at the block is 0x51f9298d8c9dad2105c99cee8429430a15381c3e
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
  is: contract
  bytes: 171
  says: the owner is a contract account
  for:
  - evidence-3
- id: safesingleton
  storage: '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
  slot: '0x0'
  is: '0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552'
  says: the owner proxy runs the Safe 1.3.0 singleton
  for:
  - notes
- id: safenonce
  call: '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
  fn: nonce()(uint256)
  is: 98
  says: the owner Safe has made 98 transactions
  for:
  - notes
- id: ownerrole
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec'
  - '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
  is: false
  says: the owner does not hold the claim manager role
  for:
  - notes
- id: addowner
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: addClaimManager(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
  is: 0x
  says: the owner can add a claim manager at the block
  for:
  - evidence-3
- id: removeowner
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: removeClaimManager(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x51f9298d8c9dad2105c99cee8429430a15381c3e'
  is: 0x
  says: the owner can remove a claim manager at the block
  for:
  - evidence-3
- id: addother
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: addClaimManager(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot add a claim manager
  for:
  - notes
- id: claimother
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: claim(address,uint256,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 1
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: is missing role
  says: a caller without the role cannot claim directly
  for:
  - notes
- id: unlock-direct
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: unlockSupply(uint256,uint256)()
  args:
  - 1
  - 1
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  override:
    '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52':
      stateDiff:
        '0xaad5a00c04085d51e68bff5dc525cd7ecff6bd8874601d2afcd7ce10864a0c31': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the role set in override, unlockSupply succeeds directly
  for:
  - evidence-2
  - what
- id: claim-direct
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: claim(address,uint256,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 1
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  override:
    '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52':
      stateDiff:
        '0xaad5a00c04085d51e68bff5dc525cd7ecff6bd8874601d2afcd7ce10864a0c31': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000003c46d16275f5bf186'
  says: with the role set and one wei unlocked, claim succeeds directly
  for:
  - evidence-2
  - what
- id: claimlock-ok
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: claimLocked(address,uint256,uint256,bytes,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 1
  - '0x96a7eeba8f4dc2338c993284055072b065713f841deeaa29f2162bb96c72dc465f2fe28f43c024befde88e5b82caeab8a2886d382a87072f03456f852828e5e81c'
  - 0
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  override:
    '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52':
      stateDiff:
        '0x43b9db2cf8d8b2be634401f623b0c3b81ad37b5706ae1ea19c63a4a7ca5b9582': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the signer's role set in override, claimLocked accepts its ECDSA signature
  for:
  - notes
- id: balance
  call: '0x19b67be378a5a66c641d15aeb46f2e94974a8a61'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  is: 69494225783383388551
  says: the contract holds 69.49 KNN at the block
  for:
  - evidence-3
  - what
- id: locked
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: knnLocked()(uint256)
  is: 69494225783383388551
  says: the locked supply equals the whole KNN balance
  for:
  - evidence-3
  - what
- id: avail
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: availableSupply()(uint256)
  is: 0
  says: no unlocked supply is available to the sale
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: role-grants
  logs: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec'
  from: 16829296
  to: 26438999
  count: 2
  says: the claim manager role was granted twice in the log up to the block, both at block 16829802
  for:
  - notes
- id: role-revokes
  logs: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec'
  from: 16829296
  to: 26438999
  count: 0
  says: no RoleRevoked log for the claim manager role exists up to the block
  for:
  - notes
- id: holder1
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec'
  - '0xe3e4f1d53f7bae0665abab8d7833bab388a2029b'
  is: true
  says: 0xe3e4f1d53f7bae0665abab8d7833bab388a2029b holds the claim manager role at the block
  for:
  - notes
- id: holder2
  call: '0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xeca77a5bbbcf8baa6d8f93054311a3e6672f982247f67ba40cb896ecf1992aec'
  - '0xf6561f1417408742dcb703d5e93881a5284fd4bc'
  is: true
  says: 0xf6561f1417408742dcb703d5e93881a5284fd4bc holds the claim manager role at the block
  for:
  - notes
- id: holder1-code
  code: '0xe3e4f1d53f7bae0665abab8d7833bab388a2029b'
  is: empty
  says: the first claim manager account has no code at the block
  for:
  - notes
- id: holder2-code
  code: '0xf6561f1417408742dcb703d5e93881a5284fd4bc'
  is: empty
  says: the second claim manager account has no code at the block
  for:
  - notes
- id: holder1-nonce
  nonce: '0xe3e4f1d53f7bae0665abab8d7833bab388a2029b'
  is: 0
  says: the first claim manager account has never sent a transaction (presumed live)
  for:
  - notes
- id: holder2-nonce
  nonce: '0xf6561f1417408742dcb703d5e93881a5284fd4bc'
  is: 73
  says: the second claim manager account has sent 73 transactions (live)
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
- who: r-91d5ef7a-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KannaSale 0x91d5ef7a: claimLocked (KannaSale.sol 177-198) recovers the signer with ECDSA (190) and
    requires CLAIM_MANAGER_ROLE (192); no ERC-1271 selector. A claim manager keeps the same act by direct unlockSupply
    (139-148) and claim (153-157), both onlyRole(CLAIM_MANAGER_ROLE) (simulated with state override), so the row
    moves from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19, INFORMATIONAL). Reader answered the
    open question from the logs: CLAIM_MANAGER_ROLE was granted twice, both at block 16829802, to 0xe3e4f1d53f7bae0665abab8d7833bab388a2029b
    (no code, nonce 0) and 0xf6561f1417408742dcb703d5e93881a5284fd4bc (no code, nonce 73), and no RoleRevoked log
    exists up to block 26,438,999; hasRole is true for both at the block. The contract holds 69.49 KNN, all locked
    (availableSupply 0); owner is a Safe proxy (nonce 98) that can add or remove claim managers. Refuter agreed;
    card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: claimLocked (KannaSale.sol 177-198) recovers with ECDSA (190) and requires the signer to hold CLAIM_MANAGER_ROLE (192); no ERC-1271 selector exists. The holder can do the same act by direct unlockSupply (139-148) and claim (153-157), both onlyRole(CLAIM_MANAGER_ROLE), shown by override simulations. The role holders from the logs are 0xe3e4f1d5... (no code, nonce 0) and 0xf6561f14... (no code, nonce 73), two RoleGranted logs at block 16829802 and no RoleRevoked log, hasRole true for both. The contract holds 69.49 KNN all locked; owner is a live Safe proxy. Pattern PQ-19 signed-shortcut-lost INFORMATIONAL fits (the old PQ-17 root issue was wrong); no other finding for this address."
  claims: "cc0a9942667a1f2e2b60228d37c47c4bb748f36fa41a0109c5095fd4175e7fc0"
related: []
---

## What happens

KannaSale pays locked KNN to a recipient on a claim manager's ECDSA signature. If the claim manager's account takes real code, its signature is refused; an EIP-7702 delegation keeps working. The holder can still release tokens with direct unlockSupply and claim calls. It holds 69.49 KNN, all locked.

## Evidence

- [claimLocked](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) recovers the signer with ECDSA and requires an account holding the claim manager role; no ERC-1271 path exists.
- [claim](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) and [unlockSupply](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) are role-gated direct calls that release the same locked tokens.
- The [contract](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) holds 69.49 KNN, all locked, and its sale has no available supply; its owner is a contract that can add or remove claim managers.

## Reviewer notes

### Mechanism

claimLocked (contracts/KannaSale.sol lines 177-198) requires knnLocked >= amountInKNN, builds the signed claim hash, recovers the signer with ECDSA (line 190) and calls _checkRole(CLAIM_MANAGER_ROLE, signer) (line 192). _claim (lines 251-260) transfers amountInKNN KNN to recipient and marks claims[ref]; knnLocked then decreases and the recipient's nonce rises. No function calls isValidSignature, so a signer with real code is not asked another way. unlockSupply (lines 139-148) and claim (lines 153-157) are both onlyRole(CLAIM_MANAGER_ROLE) and have the same effect when called in turn: unlockSupply lowers knnLocked, making the amount available, and claim pays the recipient and marks claims[ref]. addClaimManager and removeClaimManager (lines 84-101) are onlyOwner; owner() is 0x51f9298d8c9dad2105c99cee8429430a15381c3e, a 171-byte Safe proxy (singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552) with nonce 98, and hasRole(CLAIM_MANAGER_ROLE, owner) is false. At the block the contract holds 69,494,225,783,383,388,551 KNN base units, equal to knnLocked, and availableSupply() is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a claim manager with code: the source has no isValidSignature call and neither selector 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: The row's old rotation issue: a claim manager keeps the same act through the direct unlockSupply and claim calls (onlyRole CLAIM_MANAGER_ROLE); with the role set in a state override both succeed from a test address, and claimLocked accepts a test signer's ECDSA signature.
- Ruled out: A closed path: the owner is a live contract (Safe proxy, nonce 98) and addClaimManager and removeClaimManager succeed from it; 69.49 KNN is locked and claimLocked releases locked supply, while end moves only the available supply.
- Ruled out: An unused implementation or proxy: no proxy slot, no delegatecall and no upgrade function; this address holds the locked KNN and has an owner.
- Ruled out: A fixed gas amount: ECDSA.recover uses the ecrecover built-in with no gas limit; the code caps no gas.
- Ruled out: Copies: the row records 2 addresses running this code; only this address was read here, and it holds 69.49 KNN locked.
- Ruled out: The owner as the signer: hasRole(CLAIM_MANAGER_ROLE, owner) is false. The role holders are 0xe3e4f1d53f7bae0665abab8d7833bab388a2029b (no code, nonce 0) and 0xf6561f1417408742dcb703d5e93881a5284fd4bc (no code, nonce 73): two RoleGranted logs at block 16829802 and no RoleRevoked log, hasRole true for both at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
