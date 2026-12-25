---
id: contract-5757d6ac-7702-own-key-only
format: 2
title: This account's signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account's key holder gives it real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2'
  code: bytecode
  code_url: https://etherscan.io/address/0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2#code
  copies: 2
  family: '0x9e026fbef2226d4025812048b5ac673529bc63794230c088fc85b82f7053a04f'
  admin: '0x341336d43a85760585c5c295df34f47a675bcdf9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2'
  is: delegation
  target: '0x086f15a2cdcc8c91acd9bc09f7db50466b17fa59'
  says: the account's code is an EIP-7702 delegation to 0x086f15a2cdcc8c91acd9bc09f7db50466b17fa59
  for:
  - action
  - evidence-3
  - justification
  - what
- id: fwd-beacon
  bytecode: '0x086f15a2cdcc8c91acd9bc09f7db50466b17fa59'
  has: 7f00000000000000000000000048374668e2c8664eb000d78abb9640c0c53475e9
  says: the delegate's code embeds the beacon address 0x48374668e2c8664eb000d78abb9640c0c53475e9
  for:
  - evidence-2
  - what
- id: fwd-impl
  bytecode: '0x086f15a2cdcc8c91acd9bc09f7db50466b17fa59'
  has: 6001600160a01b0316635c60da1b
  says: the delegate's code calls implementation() (selector 0x5c60da1b) on that beacon
  for:
  - evidence-2
  - what
- id: fwd-delegate
  bytecode: '0x086f15a2cdcc8c91acd9bc09f7db50466b17fa59'
  has: 365f80375f80365f845af4
  says: the delegate's code forwards the calldata to that implementation by DELEGATECALL
  for:
  - evidence-2
  - what
- id: impl
  call: '0x48374668e2c8664eb000d78abb9640c0c53475e9'
  fn: implementation()(address)
  is: '0x44a9169faffd661720adf820ef74848a618fe8c4'
  says: the beacon returns 0x44a9169faffd661720adf820ef74848a618fe8c4 as the implementation
  for:
  - evidence-1
  - evidence-2
  - what
- id: version-src
  source: '0x44a9169faffd661720adf820ef74848a618fe8c4'
  file: src/SmartWalletImplementation.sol
  lines:
  - 87
  - 89
  has: keccak256("reah.smart-wallet.eip7702.v5")
  says: the verified implementation's smartWalletVersion returns a fixed hash of its version string
  for:
  - what
- id: version
  call: '0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2'
  fn: smartWalletVersion()(bytes32)
  is: '0x7fc4d83a6ef4a3f84a84d27602404cd81d77d37269c7fb84f26c0f9765a1365f'
  says: the account's delegated code answers smartWalletVersion() with the implementation's version hash
  for:
  - what
- id: recover
  source: '0x44a9169faffd661720adf820ef74848a618fe8c4'
  file: src/SmartWalletImplementation.sol
  lines:
  - 70
  - 73
  has: 'recovered == address(this) ? IERC1271.isValidSignature.selector : bytes4(0xffffffff)'
  says: isValidSignature recovers with ECDSA and returns the ERC-1271 magic value only when the recovered address
    is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refuse
  call: '0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  is: '0xffffffff'
  says: the account's isValidSignature returns 0xffffffff for a valid signature from another key
  for:
  - evidence-1
  - what
- id: deposit-guard
  source: '0x44a9169faffd661720adf820ef74848a618fe8c4'
  file: src/SmartWalletImplementation.sol
  lines:
  - 78
  - 85
  has: if (!config.isSweeper(msg.sender)) revert Unauthorized();
  says: deposit, the only other state-changing function, takes no signature and only a configured sweeper can call
    it
  for:
  - what
- id: gas-all
  source: '0x44a9169faffd661720adf820ef74848a618fe8c4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin, which gets all remaining gas; no fixed amount
  for:
  - notes
- id: nonce
  nonce: '0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2'
  is: 1
  says: the account's transaction nonce is 1 at the block
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2'
  is: 0
  says: the account holds 0 ETH at the block
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: beacon-owner
  call: '0x48374668e2c8664eb000d78abb9640c0c53475e9'
  fn: owner()(address)
  is: '0x341336d43a85760585c5c295df34f47a675bcdf9'
  says: the beacon's owner, who can point it at other logic, is 0x341336d43a85760585c5c295df34f47a675bcdf9
  for:
  - action
- id: owner-nonce
  nonce: '0x341336d43a85760585c5c295df34f47a675bcdf9'
  is: 18
  says: the beacon owner is an active account that has sent transactions
  for:
  - action
- id: upgrade-src
  source: '0x48374668e2c8664eb000d78abb9640c0c53475e9'
  file: lib/openzeppelin-contracts/contracts/proxy/beacon/UpgradeableBeacon.sol
  line: 52
  has: function upgradeTo(address newImplementation) public virtual onlyOwner {
  says: the beacon's upgradeTo can be called only by its owner
  for:
  - notes
- id: upgrade-ok
  call: '0x48374668e2c8664eb000d78abb9640c0c53475e9'
  data: '0x3659cfe600000000000000000000000044a9169faffd661720adf820ef74848a618fe8c4'
  from: '0x341336d43a85760585c5c295df34f47a675bcdf9'
  reverts: false
  says: the beacon's owner can point the beacon at another implementation
  for:
  - action
- id: upgrade-guard
  call: '0x48374668e2c8664eb000d78abb9640c0c53475e9'
  data: '0x3659cfe600000000000000000000000044a9169faffd661720adf820ef74848a618fe8c4'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: upgradeTo reverts OwnableUnauthorizedAccount for a caller that is not the beacon's owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-5757d6ac, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-207, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA 0x5757d6ac delegating by EIP-7702 to unverified forwarder 0x086f15a2, which reads implementation()
    from verified UpgradeableBeacon 0x48374668 and delegate-calls 0x44a9169f (verified SmartWalletImplementation):
    isValidSignature recovers with ECDSA and returns the ERC-1271 magic value only when the recovered address equals
    the account itself (lines 70-73), with no stored key or other signer path; deposit is the only other state-changing
    function, sweeper-only and signature-free. INFORMATIONAL PQ-20 migration notice, impact liveness: at block 26,438,999
    it holds 0 ETH and no priced tokens and has nonce 1; it breaks only if the key holder gives the account real
    code, since an EIP-7702 delegation still recovers. Action: keep the delegation or move to logic that accepts
    another key before giving it real code; beacon owner 0x3413...cdf9 (EOA, nonce 18) can upgradeTo another implementation.
    Refuter agreed with no objection; no corrections by the reader.'
- who: "reader-207"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegation to 0x086f\u2026fa59; beacon returns verified 0x44a9\u2026e8c4 whose isValidSignature accepts only recovered == address(this), no stored key; 0 ETH, nonce 1"
  claims: "17490ad551dc52ff669512152e421b09c543435146b41986a7a57679b75b02c9"
- who: "skylenet:T-01a2a4f5-3e17-705f-a245-c297615d5a4d, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegation to 0x086f\u2026fa59; beacon returns verified 0x44a9\u2026e8c4 whose isValidSignature accepts only recovered == address(this), no stored key; 0 ETH, nonce 1"
  claims: "17490ad551dc52ff669512152e421b09c543435146b41986a7a57679b75b02c9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 2) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "11998cb4658d54ddbb9e92750364a9059fe832fc56491149a1cab08dd83c224a"
related: []
---

## What happens

This account delegates to logic whose ERC-1271 check accepts only a signature that recovers to the account itself and reads no stored key. The delegation keeps working; if the account takes this logic as real code, its signatures stop counting and it cannot send transactions.

## Evidence

- [The wallet logic](https://etherscan.io/address/0x44a9169faffd661720adf820ef74848a618fe8c4#code) returns the ERC-1271 magic value only when the recovered address equals the account's own address.
- [The forwarder](https://etherscan.io/address/0x086f15a2cdcc8c91acd9bc09f7db50466b17fa59#code) the account delegates to asks beacon 0x48374668e2c8664eb000d78abb9640c0c53475e9 for implementation() and delegate-calls it.
- [The account](https://etherscan.io/address/0x5757d6ac0a07c197339ce38f91630a4beb1a6ec2#code) delegates to the forwarder, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0x086f15a2cdcc8c91acd9bc09f7db50466b17fa59 (unverified, 379 bytes). That code embeds the beacon 0x48374668e2c8664eb000d78abb9640c0c53475e9 as a constant, calls its implementation() and DELEGATECALLs the result; at the block implementation() returns the verified SmartWalletImplementation 0x44a9169faffd661720adf820ef74848a618fe8c4, and smartWalletVersion() called on the account returns that implementation's version hash. In the implementation, isValidSignature(bytes32,bytes) recovers the signer with OpenZeppelin ECDSA.tryRecover and returns 0x1626ba7e only when the recovered address equals address(this), else 0xffffffff. The only other state-changing function, deposit, takes no signature and reverts unless config.isSweeper(msg.sender); no stored signer exists and the path reads no storage. Under EIP-8151 a recovery of an address with real code returns nothing (an EIP-7702 delegation still recovers), and EIP-3607 stops transactions from an account with real code; as real code this logic would refuse every signature and the account could not act. The beacon is an UpgradeableBeacon whose owner 0x341336d43a85760585c5c295df34f47a675bcdf9 can call upgradeTo, the path to logic that accepts another key. The account holds 0 ETH and has nonce 1 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: the logic itself is the ERC-1271 answer and asks no other signer; its only other state-changing function, deposit, takes no signature and is restricted to a configured sweeper.
- Ruled out: Unused implementation: the row is the account, not the implementation; its code is an EIP-7702 delegation, it has nonce 1 and its delegated code answers smartWalletVersion().
- Ruled out: Key state: the recovered address is the account itself, not a stored key; the implementation holds no stored signer and isValidSignature reads no storage.
- Ruled out: Setter: the implementation has no setter; the beacon owner 0x3413…cdf9 can call upgradeTo to point the account at another implementation, which is the path named in the action.
- Ruled out: Path closed: nothing is closed; the account is an EOA with an active delegation at the block.
- Ruled out: Direct path: the account acts by its own transactions, which EIP-3607 stops once it has real code; deposit is sweeper-only and takes no signature.
- Ruled out: Breaks by itself: the recovery calls the ecrecover builtin, which gets all remaining gas, so the higher price does not break it; the dossier lists no replays and no recoveries for this row.
- Ruled out: Copies: the dossier lists no other address on this delegation; this card is about this account alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 2, every account on the delegate at block 26,438,999 (#3670).
