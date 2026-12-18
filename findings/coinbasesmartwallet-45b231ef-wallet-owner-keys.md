---
id: coinbasesmartwallet-45b231ef-wallet-owner-keys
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
  address: "0x45b231ef41d87019ce5e5e063f3da35b87024567"
  name: "CoinbaseSmartWallet"
  project: coinbase
  label:
  code: verified
  code_url: https://etherscan.io/address/0x45b231ef41d87019ce5e5e063f3da35b87024567#code
  proxy_of: "0x00000110dcdedc9581cb5ecb8467282f2926534d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1848672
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
  call: "0x45b231ef41d87019ce5e5e063f3da35b87024567"
  fn: nextOwnerIndex()(uint256)
  is: 2
  says: 2 owners were ever added
  for: [evidence-2]
- id: removed
  call: "0x45b231ef41d87019ce5e5e063f3da35b87024567"
  fn: removedOwnersCount()(uint256)
  is: 0
  says: none was removed
  for: [evidence-2]
- id: owner-0
  call: "0x45b231ef41d87019ce5e5e063f3da35b87024567"
  fn: ownerAtIndex(uint256)(bytes)
  args: [0]
  is: "0x2df9b17b4ce83b5196b439161f06e77eb570f7317ba0b35d378f84ca57ed85e565c75fc51d75ef5c7f0cbc436f230beb3b80da4ca087515caf9b16d7cf2aec5b"
  says: a passkey owner (P-256 public key)
  for: [what, evidence-2]
- id: owner-1
  call: "0x45b231ef41d87019ce5e5e063f3da35b87024567"
  fn: ownerAtIndex(uint256)(bytes)
  args: [1]
  is: "0x0000000000000000000000007b2a8c5c147d419176252e3309d1fe81aad9a904"
  says: an address owner
  for: [what, evidence-2]
- id: key-7b2a8c5c
  code: "0x7b2a8c5c147d419176252e3309d1fe81aad9a904"
  is: empty
  says: the address owner is a key with no code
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
- id: key-nonce
  nonce: "0x7b2a8c5c147d419176252e3309d1fe81aad9a904"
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
  note: "tools/verify_card.py, another model, from --prepare: Owner 1 is ECDSA key 0x7b2a8c5c (not yet signed, presumed live); one owner signature runs any call or upgrade, and an owner can add a contract owner: MEDIUM."
  claims: "56a0549abb333ce6354c2716b5a5b13d90982cc5d47e6916f1e54f091fcc2487"
related: [coinbasesmartwallet-45b231ef-smart-wallet-passkey]
---

## What happens

This Coinbase Smart Wallet runs any user operation or signature that one owner signs. Its owners are one ECDSA key and one passkey. A quantum attacker who recovers the ECDSA key signs as that owner alone and moves the funds or upgrades the wallet.

## Evidence

- The [verified logic](https://etherscan.io/address/0x00000110dcdedc9581cb5ecb8467282f2926534d#code) checks an address owner with ecrecover (ERC-1271 if it has code); one owner's signature authorises a user operation.
- The [wallet](https://etherscan.io/address/0x45b231ef41d87019ce5e5e063f3da35b87024567) has 2 owners: one ECDSA key and one passkey; the ECDSA owner has no code.

## Reviewer notes

### Mechanism

validateUserOp (CoinbaseSmartWallet.sol line 191) and isValidSignature call _isValidSignature, which loads the owner the signature names; a 32-byte owner goes to SignatureCheckerLib.isValidSignatureNow (line 334): ecrecover for an address without code, ERC-1271 for one with code. One owner's signature is enough for any call, owner change or upgrade. Any owner can add a contract owner (addOwnerAddress, MultiOwnable.sol line 101) and remove the key (removeOwnerAtIndex, line 121), so the fix is the owner migrating: MEDIUM. Rated as one wallet. The ECDSA owner has not signed on chain at the block; it is presumed live and exposed on its first signature.

### Checks

- eth_getCode at block 26,649,000: 61 bytes
- EIP-1967 implementation slot at block 26,649,000: 0x00000110dcdedc9581cb5ecb8467282f2926534d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,649,000: no answer
- the verified source of 0x00000110dcdedc9581cb5ecb8467282f2926534d can upgrade: _authorizeUpgrade in CoinbaseSmartWallet does not always revert
- Sourcify/Blockscout/Routescan for 0x45b231ef41d87019ce5e5e063f3da35b87024567: not verified
- Sourcify/Blockscout/Routescan for 0x00000110dcdedc9581cb5ecb8467282f2926534d: verified, name CoinbaseSmartWallet
- value at block 26,649,000: 1,312.94 ETH + 1 priced token = $1,848,672
- The passkey owners are covered by the related passkey card; this card is the ECDSA address owner, a separate path that signs alone.
- The ECDSA owner 0x7b2a8c5c has sent no transaction and both user operations at the block were signed by the passkey owner (owner index 0), so its public key is not yet on chain.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
