---
id: coinbasesmartwallet-1332c693-wallet-owner-keys
format: 2
title: "Coinbase Smart Wallet lets one ECDSA owner key move its funds alone"
status: confirmed
severity: MEDIUM
justification: "One ECDSA owner signs alone for everything; MEDIUM as an owner can add a post-quantum signer and remove the key."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
  name: "CoinbaseSmartWallet"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1332c69378ad9243a41b20e39aa80d17663a7096#code
  proxy_of: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 208492
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a post-quantum or contract owner and remove the ECDSA address owners, or move the funds out."
evidence_level: source
checks:
- id: validate
  source: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  file: "src/CoinbaseSmartWallet.sol"
  line: 191
  has: "if (_isValidSignature(userOpHash, userOp.signature)) {"
  says: a user operation runs when one owner signature passes
  for: [what]
- id: ecdsa
  source: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  file: "src/CoinbaseSmartWallet.sol"
  line: 334
  has: "return SignatureCheckerLib.isValidSignatureNow(owner, hash, sigWrapper.signatureData);"
  says: an address owner is checked with ecrecover, or ERC-1271 if it has code
  for: [what, evidence-1, justification]
- id: add
  source: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  file: "src/MultiOwnable.sol"
  line: 101
  has: "function addOwnerAddress(address owner) external virtual onlyOwner {"
  says: an owner can add another address owner, a contract included
  for: [justification, action]
- id: remove
  source: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  file: "src/MultiOwnable.sol"
  line: 121
  has: "function removeOwnerAtIndex(uint256 index, bytes calldata owner) external virtual onlyOwner {"
  says: an owner can remove an owner
  for: [justification, action]
- id: next
  call: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
  fn: nextOwnerIndex()(uint256)
  is: 4
  says: 4 owners were ever added
  for: [evidence-2]
- id: removed
  call: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
  fn: removedOwnersCount()(uint256)
  is: 0
  says: none was removed
  for: [evidence-2]
- id: owner-0
  call: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
  fn: ownerAtIndex(uint256)(bytes)
  args: [0]
  is: "0x3f18c038ad496a3de54ae1431904040345fc2df3da0111838dbca87d56ff051321f0c635f643f01212431ffa9845198169523e9e5bbfd0c80ca19e73c7c3fed9"
  says: a passkey owner (P-256 public key)
  for: [what, evidence-2]
- id: owner-1
  call: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
  fn: ownerAtIndex(uint256)(bytes)
  args: [1]
  is: "0x000000000000000000000000f42524d26d775fcc444e50f60c1b8c5eea5829c6"
  says: an address owner
  for: [what, evidence-2]
- id: key-f42524d2
  code: "0xf42524d26d775fcc444e50f60c1b8c5eea5829c6"
  is: empty
  says: the address owner is a key with no code
  for: [what, evidence-2]
- id: owner-2
  call: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
  fn: ownerAtIndex(uint256)(bytes)
  args: [2]
  is: "0x000000000000000000000000f85210b21cc50302f477ba56686d2019dc9b67ad"
  says: an address owner
  for: [what, evidence-2]
- id: con-f85210b2
  code: "0xf85210b21cc50302f477ba56686d2019dc9b67ad"
  is: contract
  says: this address owner is a contract
  for: [notes]
- id: owner-3
  call: "0x1332c69378ad9243a41b20e39aa80d17663a7096"
  fn: ownerAtIndex(uint256)(bytes)
  args: [3]
  is: "0x4865fe8907408d56f4f18215ed8c717bbc502557cb8658f3dea0b898e01e8c36f7e0cc2967509e7d7de5f73ab039300b7ae9f60a670a78f84353390957209b6c"
  says: a passkey owner (P-256 public key)
  for: [what, evidence-2]
- id: team
  source: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  file: "src/CoinbaseSmartWallet.sol"
  line: 20
  has: "/// @author Coinbase (https://github.com/coinbase/smart-wallet)"
  says: the verified source names Coinbase as the wallet's author, with its repository
  for: [project]
- id: whose
  source: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  file: "src/CoinbaseSmartWallet.sol"
  line: 304
  has: "(bool success, bytes memory result) = target.call{value: value}(data);"
  says: the wallet sends its held ETH and tokens where the call its owners approved directs, so its funds are the owners'
  for: [whose]
- id: con-exec
  source: "0xf85210b21cc50302f477ba56686d2019dc9b67ad"
  file: "src/SpendPermissionManager.sol"
  line: 765
  has: "CoinbaseSmartWallet(payable(account)).execute({target: target, value: value, data: data});"
  says: the contract owner 0xf85210b2 is Coinbase's SpendPermissionManager, whose _execute calls the wallet's execute
  for: [notes]
- id: con-spend
  source: "0xf85210b21cc50302f477ba56686d2019dc9b67ad"
  file: "src/SpendPermissionManager.sol"
  line: 424
  has: "_useSpendPermission(spendPermission, value);"
  says: spend requires a valid approved spend permission before it calls _transferFrom, which calls the wallet's execute
  for: [notes]
- id: con-no1271
  selector: "0xf85210b21cc50302f477ba56686d2019dc9b67ad"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract owner has no ERC-1271 isValidSignature, so it cannot validate a user operation or signature as an owner
  for: [notes]
- id: key-nonce
  nonce: "0xf42524d26d775fcc444e50f60c1b8c5eea5829c6"
  is: 0
  says: the ECDSA owner has sent no transaction at the block, so its public key is not yet on chain
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner 1 is ECDSA key 0xf42524d2 (not yet signed, presumed live); one owner signature runs any call or upgrade, and the contract owner is SpendPermissionManager only: MEDIUM."
  claims: "6b171e1d380f8426347fc986176da44051a79522bc614c6986823cd3c5d20fac"
related: [coinbasesmartwallet-1332c693-smart-wallet-passkey]
---

## What happens

This Coinbase Smart Wallet runs any user operation or signature that one owner signs. Its owners are one ECDSA key, two passkeys and one contract. A quantum attacker who recovers the ECDSA key signs as that owner alone and moves the funds or upgrades the wallet.

## Evidence

- The [verified logic](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) checks an address owner with ecrecover (ERC-1271 if it has code); one owner's signature authorises a user operation.
- The [wallet](https://etherscan.io/address/0x1332c69378ad9243a41b20e39aa80d17663a7096) has 4 owners: one ECDSA key, two passkeys and one contract; the ECDSA owner has no code.

## Reviewer notes

### Mechanism

validateUserOp (CoinbaseSmartWallet.sol line 191) and isValidSignature call _isValidSignature, which loads the owner the signature names; a 32-byte owner goes to SignatureCheckerLib.isValidSignatureNow (line 334): ecrecover for an address without code, ERC-1271 for one with code. One owner's signature is enough for any call, owner change or upgrade. Any owner can add a contract owner (addOwnerAddress, MultiOwnable.sol line 101) and remove the key (removeOwnerAtIndex, line 121), so the fix is the owner migrating: MEDIUM. Rated as one wallet. The contract owner 0xf85210b2 is Coinbase's SpendPermissionManager: it can call the wallet's execute as an owner, but its _execute is reached only from spend and spendWithWithdraw after _useSpendPermission accepts an approved spend permission, and it has no ERC-1271 isValidSignature, so it cannot sign as an owner, add owners or upgrade. The ECDSA owner has not signed on chain at the block; it is presumed live and exposed on its first signature.

### Checks

- eth_getCode at block 26,649,000: 61 bytes
- EIP-1967 implementation slot at block 26,649,000: 0x00000110dcdedc9581cb5ecb8467282f2926534d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,649,000: no answer
- the verified source of 0x00000110dcdedc9581cb5ecb8467282f2926534d can upgrade: _authorizeUpgrade in CoinbaseSmartWallet does not always revert
- Sourcify/Blockscout/Routescan for 0x1332c69378ad9243a41b20e39aa80d17663a7096: not verified
- Sourcify/Blockscout/Routescan for 0x00000110dcdedc9581cb5ecb8467282f2926534d: verified, name CoinbaseSmartWallet
- value at block 26,649,000: 0.10 ETH + 4 priced tokens = $208,492
- The passkey owners are covered by the related passkey card; this card is the ECDSA address owner, a separate path that signs alone.
- One address owner, 0xf85210b2, is Coinbase's SpendPermissionManager: it has no isValidSignature, so it cannot validate a signature as an owner, and its execute calls happen only inside an approved spend permission.
- The ECDSA owner 0xf42524d2 has sent no transaction and every user operation at the block was signed by a passkey owner, so its public key is not yet on chain.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
