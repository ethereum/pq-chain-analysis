---
id: coinbasesmartwallet-1ce2a3a4-wallet-owner-keys
format: 2
title: "Coinbase Smart Wallet lets one ECDSA owner key move its funds alone"
status: candidate
severity: MEDIUM
justification: "One ECDSA owner signs alone for everything; MEDIUM as an owner can add a post-quantum signer and remove the key."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x1ce2a3a44f8fa806343f47f56ca690e1533c39d4"
  name: "CoinbaseSmartWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1ce2a3a44f8fa806343f47f56ca690e1533c39d4#code
  proxy_of: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1568335
  whose:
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
  call: "0x1ce2a3a44f8fa806343f47f56ca690e1533c39d4"
  fn: nextOwnerIndex()(uint256)
  is: 1
  says: 1 owners were ever added
  for: [evidence-2]
- id: removed
  call: "0x1ce2a3a44f8fa806343f47f56ca690e1533c39d4"
  fn: removedOwnersCount()(uint256)
  is: 0
  says: none was removed
  for: [evidence-2]
- id: owner-0
  call: "0x1ce2a3a44f8fa806343f47f56ca690e1533c39d4"
  fn: ownerAtIndex(uint256)(bytes)
  args: [0]
  is: "0x000000000000000000000000a3dd876a04d6ab3e6efec4db1c5d3824de5693c3"
  says: an address owner
  for: [what, evidence-2]
- id: key-a3dd876a
  code: "0xa3dd876a04d6ab3e6efec4db1c5d3824de5693c3"
  is: empty
  says: the address owner is a key with no code
  for: [what, evidence-2]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Coinbase Smart Wallet runs any user operation or signature that one owner signs. Its owners are one ECDSA key. A quantum attacker who recovers the ECDSA key signs as that owner alone and moves the funds or upgrades the wallet.

## Evidence

- The [verified logic](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) checks an address owner with ecrecover (ERC-1271 if it has code); one owner's signature authorises a user operation.
- The [wallet](https://etherscan.io/address/0x1ce2a3a44f8fa806343f47f56ca690e1533c39d4) has 1 owners: one ECDSA key; the ECDSA owner has no code.

## Reviewer notes

### Mechanism

validateUserOp (CoinbaseSmartWallet.sol line 191) and isValidSignature call _isValidSignature, which loads the owner the signature names; a 32-byte owner goes to SignatureCheckerLib.isValidSignatureNow (line 334): ecrecover for an address without code, ERC-1271 for one with code. One owner's signature is enough for any call, owner change or upgrade. Any owner can add a contract owner (addOwnerAddress, MultiOwnable.sol line 101) and remove the key (removeOwnerAtIndex, line 121), so the fix is the owner migrating: MEDIUM. Rated as one wallet.

### Checks

- eth_getCode at block 26,649,000: 61 bytes
- EIP-1967 implementation slot at block 26,649,000: 0x00000110dcdedc9581cb5ecb8467282f2926534d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,649,000: no answer
- the verified source of 0x00000110dcdedc9581cb5ecb8467282f2926534d can upgrade: _authorizeUpgrade in CoinbaseSmartWallet does not always revert
- Sourcify/Blockscout/Routescan for 0x1ce2a3a44f8fa806343f47f56ca690e1533c39d4: not verified
- Sourcify/Blockscout/Routescan for 0x00000110dcdedc9581cb5ecb8467282f2926534d: verified, name CoinbaseSmartWallet
- value at block 26,649,000: 0.00 ETH + 2 priced tokens = $1,568,335

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
