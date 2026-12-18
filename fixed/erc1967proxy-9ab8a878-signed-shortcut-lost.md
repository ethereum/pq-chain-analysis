---
id: erc1967proxy-9ab8a878-signed-shortcut-lost
format: 2
title: Keeper and owner lose signed Seaport listings if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the keeper's and owner's signed orders stop if their accounts take real code; both can still
  list directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  name: ERC1967Proxy
  code: bytecode
  code_url: https://etherscan.io/address/0x9ab8a878bf661be1184dd65998d709ee00e0be0b#code
  proxy_of: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x27b375173c0b0163c80354825b87fb1251da00fc'
value:
  usd: 196
  basis: held
activity: {}
impact: liveness
action: Have the keeper or owner list orders through the contract's direct order call once its account takes real
  code.
evidence_level: bytecode
checks:
- id: proxy-name
  source: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/proxy/ERC1967/ERC1967Proxy.sol
  line: 15
  has: contract ERC1967Proxy is Proxy {
  says: the address's verified source is OpenZeppelin's ERC1967Proxy
  for:
  - name
- id: impl-slot
  storage: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000089d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  says: the proxy runs implementation 0x89d6432b
  for:
  - notes
- id: isvalid-sel
  selector: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  has: 82805260015afa156103d2575f516001600160a01b03168015611920
  says: isValidSignature calls the ecrecover precompile with all gas and reverts when it returns zero
  for:
  - evidence-1
  - justification
  - what
- id: keeper-cmp
  bytecode: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  has: 5f546001600160a01b031681141590816118fe575b506118ef57604051630b135d3f60e11b8152602090f35b
  says: the recovered address is compared with storage slot 0 and, on a match, the ERC-1271 magic value is returned
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  has: 5b5f80516020611f88833981519152546001600160a01b031614159050816118d856
  says: failing slot 0, the recovered address is compared with the owner slot loaded from the code constant
  for:
  - evidence-1
  - justification
  - what
- id: owner-slot
  bytecode: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  has: 9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
  says: that constant is OpenZeppelin's ERC-7201 Ownable storage slot
  for:
  - evidence-1
  - what
- id: keeper
  storage: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  slot: '0x0'
  is: '0x0000000000000000000000001932a0000643b79ee998da129daf73c2d999c944'
  says: slot 0 holds the keeper 0x1932a000
  for:
  - what
- id: keeper-call
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  fn: keeper()(address)
  is: '0x1932A0000643B79ee998DA129daF73c2d999C944'
  says: keeper() returns the same address
  for:
  - notes
- id: owner
  storage: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0x00000000000000000000000027b375173c0b0163c80354825b87fb1251da00fc'
  says: the Ownable slot holds the owner 0x27b37517
  for:
  - what
- id: keeper-eoa
  code: '0x1932a0000643b79ee998da129daf73c2d999c944'
  is: empty
  says: the keeper account has no code at the block
  for:
  - action
- id: keeper-nonce
  nonce: '0x1932a0000643b79ee998da129daf73c2d999c944'
  is: 463
  says: the keeper has sent 463 transactions
  for:
  - notes
- id: owner-eoa
  code: '0x27b375173c0b0163c80354825b87fb1251da00fc'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: stranger-sig
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0101010101010101010101010101010101010101010101010101010101010101'
  - '0xd696c1a1fb0c34935ec876ff6e7c04bc515cdaf7b22cc8d80ad1219b5d65fa9f30c2880688e68be0c22dddd9fbfa7f7650bb98c966c8a53b02cd8edc66fe2c7a1b'
  reverts_with: '0x815e1d64'
  says: a valid signature by another key is refused
  for:
  - evidence-1
- id: direct-auth
  bytecode: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  has: 5f546001600160a01b031633141580610caa575b
  says: the order call first compares the caller with the keeper in slot 0 (then the owner)
  for:
  - evidence-2
- id: seaport-call
  bytecode: '0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0'
  has: 5f6cadc04c56bf30ac9d3c0aaf14dc5af1
  says: the order call calls Seaport 0x...adc04c56bf30ac9d3c0aaf14dc with all gas
  for:
  - evidence-2
  - what
- id: direct-keeper
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  from: '0x1932A0000643B79ee998DA129daF73c2d999C944'
  data: '0x8491125200000000000000000000000000000000000000000000000000000000000000200000000000000000000000009ab8a878bf661be1184dd65998d709ee00e0be0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afcea80000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b75089cb3e01b33cf37ece18a77d8d399faef5990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000009ab8a878bf661be1184dd65998d709ee00e0be0b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the keeper's direct call with an order for this contract and no signature is validated by Seaport
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-owner
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  from: '0x27b375173c0B0163c80354825B87Fb1251Da00fC'
  data: '0x8491125200000000000000000000000000000000000000000000000000000000000000200000000000000000000000009ab8a878bf661be1184dd65998d709ee00e0be0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afcea80000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b75089cb3e01b33cf37ece18a77d8d399faef5990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000009ab8a878bf661be1184dd65998d709ee00e0be0b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner's direct call with the same order is validated too
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-stranger
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x8491125200000000000000000000000000000000000000000000000000000000000000200000000000000000000000009ab8a878bf661be1184dd65998d709ee00e0be0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afcea80000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b75089cb3e01b33cf37ece18a77d8d399faef5990000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000009ab8a878bf661be1184dd65998d709ee00e0be0b'
  reverts_with: '0x82b42900'
  says: the same call from any other address is refused
  for:
  - evidence-2
- id: setkeeper-owner
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  from: '0x27b375173c0B0163c80354825B87Fb1251Da00fC'
  data: '0x748747e60000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: the owner can replace the keeper with setKeeper
  for:
  - notes
- id: setkeeper-other
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  from: '0x1932A0000643B79ee998DA129daF73c2d999C944'
  data: '0x748747e60000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001932a0000643b79ee998da129daf73c2d999c944'
  says: anyone else, the keeper included, is refused by the owner check
  for:
  - notes
- id: not-paused
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: conduit
  call: '0xb75089cb3e01b33cf37ece18a77d8d399faef599'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  - '0x1E0049783F008A0085193E00003D00cd54003c71'
  is: true
  says: the OpenSea conduit may move the contract's NFTs of its collection
  for:
  - notes
- id: nft
  call: '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  fn: nftCollection()(address)
  is: '0xB75089Cb3e01B33CF37ECE18A77d8d399FaeF599'
  says: the contract's collection is 0xb75089cb (Sweeps Pool Fund)
  for:
  - what
- id: nft-bal
  call: '0xb75089cb3e01b33cf37ece18a77d8d399faef599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  is: 0
  says: the contract holds none of the collection's NFTs
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ab8a878bf661be1184dd65998d709ee00e0be0b'
  is: 108500717611885674
  says: the proxy holds about 0.1085 ETH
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
- who: r-9ab8a878, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost: this proxy (implementation 0x89d6432b, unverified) answers ERC-1271
    for Seaport orders signed with ECDSA by its keeper or owner, both EOAs; either can list the same order directly
    through Seaport 1.5 validate with no signature. INFORMATIONAL PQ-19; candidate; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only ecrecover of keeper (slot 0) or owner, stranger refused; direct order call 0x84911252 from keeper and owner returns true from Seaport validate"
  claims: "93fba44c4767f33053c3eb58ae6b80ed61afbae4c445fa89bd2c51c6e53edf10"
related: []
---

## What happens

This fund contract accepts Seaport orders signed with ECDSA by its keeper or owner, or listed by them in a direct call. If either account takes real code (not an EIP-7702 delegation), its signatures stop counting; direct listing still works. It holds none of its collection's NFTs at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0#code) recovers a 65-byte signature with ecrecover and answers yes only when it is the keeper or the owner.
- [Order call 0x84911252](https://etherscan.io/address/0x89d6432b0d6af90f14ebbcaffdb4ae2a439c2fb0#code) lets the keeper or owner hand this contract's order to Seaport's validate with no signature.

## Reviewer notes

### Mechanism

The address is a verified OpenZeppelin ERC1967Proxy whose implementation slot holds the unverified UUPS implementation 0x89d6432b (read from bytecode). isValidSignature(bytes32,bytes) requires a 65-byte signature (else InvalidSignature 0x8baa579f), calls the ecrecover precompile with all remaining gas on the raw hash, reverts on a zero result, and returns the ERC-1271 magic 0x1626ba7e only when the recovered address equals storage slot 0 (keeper(), set by the owner-only setKeeper) or the owner in the OpenZeppelin ERC-7201 Ownable slot 0x9016d09d...; otherwise it reverts 0x815e1d64. No code-size branch or ERC-1271 call to the keeper sits between the recovery and the comparison. Selector 0x84911252 takes Seaport OrderParameters, requires msg.sender to be the keeper or the owner (else 0x82b42900) and the offerer to be this contract (else 0x78a3d2c8), then calls Seaport 1.5 (0x00000000000000adc04c56bf30ac9d3c0aaf14dc) validate with an empty signature, which Seaport accepts because the offerer is the caller. State at the block: keeper 0x1932a000 and owner 0x27b37517 are accounts with no code (nonces 463 and 57); paused() is false and isValidSignature does not read it; the OpenSea conduit is approved for the Sweeps Pool Fund collection; the contract holds none of that collection's NFTs and 0.1085 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a keeper with real code: the bytecode goes from the recovery straight to the slot comparisons.
- Ruled out: a fixed gas amount on the recovery: the only call to precompile 1 passes GAS, all remaining gas.
- Ruled out: a closed path: keeper and owner are set, have no code and the keeper has sent 463 transactions; isValidSignature has no pause check.
- Ruled out: an unused implementation: this row is the proxy itself, initialized with its own owner and keeper; the implementation 0x89d6432b is not this card.
- Ruled out: a stored-key notice (rotate before migrating): the same listing stays open to the keeper and owner by the direct order call, and the owner can also replace the keeper with setKeeper.
- Ruled out: other protocols asking this contract through ERC-1271 (for example Permit2): it holds no priced tokens at the block; not checked further.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
