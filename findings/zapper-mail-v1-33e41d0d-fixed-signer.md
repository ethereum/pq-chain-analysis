---
id: zapper-mail-v1-33e41d0d-fixed-signer
format: 2
title: Zapper Mail sign-up refuses its fixed signer if that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: if the key takes real code, users who bring its signatures cannot make it vouch, and nothing
  replaces it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  name: Zapper_Mail_V1
  project: zapper
  code: verified
  code_url: https://etherscan.io/address/0x33e41d0d1c37f0836a7af8161280a051912fd2c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae45eab1fab28490747a2ad8d515316f6b0321f6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep sign-up through this contract closed, or deploy one whose signer can be replaced before reopening it.
evidence_level: source
checks:
- id: recover
  source: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  file: contracts/Mail/Signature_Verifier.sol
  line: 42
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  file: contracts/Mail/Signature_Verifier.sol
  line: 73
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: set-once
  source: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  file: contracts/Mail/Signature_Verifier.sol
  line: 31
  has: _signer = signer;
  says: the signer is written in the constructor, the only write in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  file: contracts/Mail/Zapper_Mail_V1.sol
  line: 147
  has: verify(_account, _publicKey, _signature),
  says: registerUser requires the signer's signature over the account and its public key, brought in the call
  for:
  - evidence-3
  - justification
  - what
- id: subnode
  source: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  file: contracts/Mail/Zapper_Mail_V1.sol
  line: 166
  has: registry.setSubnodeOwner(BASE_NODE, usernameHash, address(this));
  says: a sign-up takes a subdomain of zappermail.eth in the registry
  for:
  - notes
- id: update-registry
  source: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  file: contracts/Mail/Zapper_Mail_V1.sol
  line: 115
  has: function updateRegistry(EnsRegistry _registry) external onlyOwner {
  says: the owner can point the contract at another registry
  for:
  - action
- id: author
  source: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  file: contracts/Mail/Zapper_Mail_V1.sol
  line: 20
  has: ///@author Zapper
  says: the verified source names Zapper as its author
  for:
  - project
  - what
- id: no-1271
  bytecode: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  fn: _signer()(address)
  is: '0x2dddd8efc6b053f3b5dc327fb812d180f18878f6'
  says: the signer at the block
  for:
  - evidence-2
- id: signer-code
  code: '0x2dddd8efc6b053f3b5dc327fb812d180f18878f6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
- id: paused
  call: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
- id: registry
  call: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  fn: registry()(address)
  is: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  says: the contract uses ENS's registry
  for:
  - notes
- id: base-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x7d86dd4ef78e0b07d1796bb5c6fcdbdb0b4308455271a273703b4c86f3f9d4e6'
  is: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  says: zappermail.eth belongs to the contract 0xda02…b7f6 in the registry
  for:
  - what
- id: not-approved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  - '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  is: 'false'
  says: this contract is not an approved operator of the name's owner
  for:
  - what
- id: subnode-reverts
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: setSubnodeOwner(bytes32,bytes32,address)(bytes32)
  args:
  - '0x7d86dd4ef78e0b07d1796bb5c6fcdbdb0b4308455271a273703b4c86f3f9d4e6'
  - '0x9c22ff5f21f0b81b113e63f7db6da94fedef11b2119b4088b89664fb9a3cb658'
  - '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  from: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  reverts: true
  says: the step a sign-up needs reverts when this contract makes it at the block
  for:
  - justification
  - what
- id: token-owner
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: ownerOf(uint256)(address)
  args:
  - '0xca423201154e56c2db81b237fda5749720d37e0c5c1ab8f443a6cfa85238bd02'
  is: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  says: the same contract holds the zappermail.eth token
  for:
  - what
- id: grave-no-transfer
  selector: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  fn: transferFrom(address,address,uint256)
  absent: true
  says: the code of 0xda02…b7f6 has no transferFrom
  for:
  - what
- id: grave-no-safe
  selector: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  fn: safeTransferFrom(address,address,uint256)
  absent: true
  says: the code of 0xda02…b7f6 has no safeTransferFrom
  for:
  - what
- id: grave-no-approve
  selector: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  fn: setApprovalForAll(address,bool)
  absent: true
  says: the code of 0xda02…b7f6 never approves an operator
  for:
  - what
- id: grave-no-reclaim
  selector: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  fn: reclaim(uint256,address)
  absent: true
  says: the code of 0xda02…b7f6 never reclaims the name for another owner
  for:
  - what
- id: grave-no-setowner
  selector: '0xda021a2c1c2f99574d861ef8c6fa745851beb7f6'
  fn: setOwner(bytes32,address)
  absent: true
  says: the code of 0xda02…b7f6 never hands a node to another owner
  for:
  - what
- id: owner
  call: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  fn: owner()(address)
  is: '0xae45eab1fab28490747a2ad8d515316f6b0321f6'
  says: the owner who can call updateRegistry
  for:
  - action
- id: owner-code
  code: '0xae45eab1fab28490747a2ad8d515316f6b0321f6'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0xae45eab1fab28490747a2ad8d515316f6b0321f6'
  is: 53
  says: the owner has sent 53 transactions
  for:
  - action
- id: user-tx
  tx: '0x1560a704d31ffdecccea00225f9e574248b06f81ec60fbce703274602714001c'
  to: '0x33e41d0d1c37f0836a7af8161280a051912fd2c7'
  ok: true
  says: a registerUser call by a user (0xe321…6474), not the signer, succeeded
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33e41d0d, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Author and refuter agree: dormant sign-up with a signer fixed in the constructor.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares the ECDSA signer with _signer, written only in the constructor; a user sent the signature in tx 0x1560a704; the card says sign-up is dormant and why"
  claims: "6ca3ff63812a84c75cb0a396aab626648727724eb6b61e863ee82b61ee8fb472"
related: []
---

## What happens

Zapper Mail gives a user a zappermail.eth name for a signature, checked with ECDSA, from one signer set at deployment. If that account takes real code, sign-up is refused. An EIP-7702 delegation still works. Sign-up fails at the block: zappermail.eth belongs to a contract that cannot hand it back.

## Evidence

- [verify](https://etherscan.io/address/0x33e41d0d1c37f0836a7af8161280a051912fd2c7#code) recovers the signature with ECDSA and compares it with the stored signer; the code never asks that account.
- The signer is written only [in the constructor](https://etherscan.io/address/0x33e41d0d1c37f0836a7af8161280a051912fd2c7#code); it is [0x2ddd…78f6](https://etherscan.io/address/0x2dddd8efc6b053f3b5dc327fb812d180f18878f6), an account without code.
- A user [signed up](https://etherscan.io/tx/0x1560a704d31ffdecccea00225f9e574248b06f81ec60fbce703274602714001c) by sending the signature themselves.

## Reviewer notes

### Mechanism

registerUser (Zapper_Mail_V1.sol, line 138) is open to anyone and is not paused. It requires verify(_account, _publicKey, _signature) (line 147): Signature_Verifier.sol hashes account and public key, recovers the signer with ecrecover (line 73) and compares it with _signer (line 42). _signer is written only in the constructor (line 31); no function writes it. On a match the contract takes the subdomain with setSubnodeOwner on zappermail.eth (line 166) and points it at the user. A user sent such a call in block 12,794,909. Under EIP-8151 a signer with real code recovers nothing, so every sign-up is refused; the user sends the call and the contract never calls the signer, so those who lose cannot make it vouch: third-party. At the block zappermail.eth and its .eth token belong to 0xda02…b7f6 (verified as Graveyard, from ENS's migration code), which has no function to transfer either or to approve an operator, so setSubnodeOwner from this contract reverts and sign-up is dormant. The owner, a live account without code, can point the contract at another registry with updateRegistry (line 115), which is the only way to restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a setter for _signer: the only write is the constructor (Signature_Verifier.sol line 31).
- Ruled out: a closed path for good: the owner 0xae45…21f6 has sent 53 transactions and can call updateRegistry; on ENS itself the path is closed, as the Graveyard holds zappermail.eth with no transfer, approval or reclaim selector in its code.
- Ruled out: a signature someone relies on later (PQ-15): the signature is used in the same call that checks it.
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all remaining gas (line 73).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
