---
id: contract-9ac7d14d-signer-upgrade-only
format: 2
title: Signing keys fixed in this contract's code need an upgrade before they migrate
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a fixed signing key moves its account to real code; the owner can upgrade the code
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  code: bytecode
  code_url: https://etherscan.io/address/0x9ac7d14d57b444d3d5a7890f519a6864901be8ce#code
  proxy_of: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  copies: 2
  family: f4c5b0bd0cf6388d1f32edc2c4fa2737
  upgradeable: 'yes'
  admin: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade to code with new signing keys before key 0x1320f040… or 0x2b204655… moves its account to real code.
evidence_level: bytecode
checks:
- id: ivs-sel
  selector: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 isValidSignature
  for:
  - what
- id: ivs-len
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b600060828214610a1757
  says: isValidSignature first requires a signature of exactly 130 bytes
  for:
  - evidence-1
  - what
- id: ivs-a
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 7f0000000000000000000000001320f0401fd200940f03ca82950a3aaa3abb6aa36001600160a01b03161480610b245750610b0f611165565b
  says: the first signer is compared with constant 0x1320f040, or else with owner()
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ivs-b
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b8015610b6157507f0000000000000000000000002b2046550a409fd1a8bf732b3281ca60c23ee6486001600160a01b0316816001600160a01b0316145b
  says: and the second signer must equal constant 0x2b204655
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ivs-pair
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 6000610a3c866041818a613d97565b
  says: the second 65-byte half is sliced off for its own recovery
  for:
  - evidence-1
  - justification
  - what
- id: ivs-magic
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 610b7257636f56e06f60e11b610b7b565b630b135d3f60e11b5b
  says: it returns 0x1626ba7e only when both match, else 0xdeadc0de
  for:
  - evidence-1
  - what
- id: owner-load
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930090565b
  says: owner() reads the OpenZeppelin v5 Ownable storage slot
  for:
  - what
- id: ivs-short
  call: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  is: '0xdeadc0de'
  says: an empty signature is refused with 0xdeadc0de
  for:
  - evidence-1
  - what
- id: ivs-other
  call: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x6673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c6673ffad2147741f04772b6f921f0ba6af0c1e77fc439e65c36dedf4092e88984c1a971652e0ada880120ef8025e709fff2080c4a39aae068d12eed009b68c891c'
  is: '0xdeadc0de'
  says: a valid 130-byte pair from another key is refused
  for:
  - evidence-1
  - what
- id: upg-sel
  selector: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  fn: upgradeToAndCall(address,bytes)
  says: the code has the UUPS upgrade function
  for:
  - action
- id: upg-owner
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b6118c0611999565b816001600160a01b03166352d1902d
  says: the upgrade path runs the owner check before proxiableUUID
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b336119a2611165565b6001600160a01b031614610914573360405163118cdaa760e01b
  says: the owner check compares the caller with owner(), else OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: owner
  call: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  fn: owner()(address)
  is: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  says: the owner is 0xd8d8e155
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-n-before
  nonce: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  is: 204
  at: 23818295
  says: the owner's count before block 23,818,296
  for:
  - evidence-2
- id: owner-n-now
  nonce: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  is: 205
  says: one transaction since, none after it up to the block
  for:
  - evidence-2
- id: owner-last
  tx: '0x6e7afbaaace0e26d51488def0744a722092f6d4b8a6344e769fdde9e9296645c'
  to: '0x3b69cb059e0a7cdeed8bb90230dcd38b8ec79a56'
  ok: true
  says: the owner's last transaction, in block 23,818,296 (2025-11-17)
  for:
  - evidence-2
- id: last-tx
  tx: '0x1475dce24e7d27a09a58a483584b18f2cc154af74bf282fc410590b04135b3d5'
  to: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  ok: true
  says: a call to the proxy succeeded in block 23,795,665 (2025-11-14)
  for:
  - evidence-3
  - what
- id: bot-n-before
  nonce: '0x7d603af89173d016b822c0e5d5b9afee559468cf'
  is: 7776
  at: 23812001
  says: that sender's count before block 23,812,002
  for:
  - evidence-3
  - what
- id: bot-n-now
  nonce: '0x7d603af89173d016b822c0e5d5b9afee559468cf'
  is: 7777
  says: one transaction since, none after it up to the block
  for:
  - evidence-3
  - what
- id: bot-last
  tx: '0xf4396ed04559434497671c4268ca1bbed588f8f86edd99de5e7e60c0f5716d47'
  to: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  ok: true
  says: the sender's last transaction, to the owner, in block 23,812,002 (2025-11-16)
  for:
  - evidence-3
- id: ivs-pair-b
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b8015610b6157507f0000000000000000000000002b2046550a409fd1a8bf732b3281ca60c23ee6486001600160a01b0316816001600160a01b0316145b
  says: isValidSignature requires the second half to recover constant 0x2b204655
  for:
  - what
- id: keys-1320-or-owner
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b7f0000000000000000000000001320f0401fd200940f03ca82950a3aaa3abb6aa36001600160a01b0316816001600160a01b031614158015611f16
  says: the shared first-signer check compares with constant 0x1320f040, else owner()
  for:
  - what
- id: own-cosign-gate
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 321561240457612371610cb0
  says: routine 0x2326 recovers the first half and sends it to the 0x1320f040-or-owner check (skipped only when
    tx.origin is zero)
  for:
  - what
- id: own-cosign-b
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 7f0000000000000000000000002b2046550a409fd1a8bf732b3281ca60c23ee6486001600160a01b03166123dd
  says: routine 0x2326 then compares the second recovery with constant 0x2b204655
  for:
  - what
- id: own-cosign-revert
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 6001600160a01b031614612404576040516304130a2160e01b
  says: a mismatch reverts with 0x04130a21
  for:
  - what
- id: e23-entry
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b6117b8610f108b8b8b8b611b5c56
  says: e23e3d3a's body first hashes and jumps to 0x0f10
  for:
  - what
- id: cosign-entry
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b8585858561232656
  says: 0x0f10 calls the co-signature routine 0x2326
  for:
  - what
- id: d5e-entry
  bytecode: '0xaad591720ad78927af82c43cf75e88ba3b100187'
  has: 5b610f19610f108c8c8c8a8a6122f156
  says: 7d5ebaac's body also goes through 0x0f10
  for:
  - what
- id: diamond-facet
  call: '0x5b7bee906b83a1bd76526beae9b1061e505743fd'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xbd55f6bc'
  is: '0x03d055B4e26F6A6d0748814580a9E540ae3E80C1'
  says: the order diamond routes receiveOrderAssetManualNative to the facet that asks the toActor
  for:
  - what
- id: facet-caller
  source: '0x03d055b4e26f6a6d0748814580a9e540ae3e80c1'
  file: contracts/order/OrderReceiverManualNativeFacet.sol
  line: 20
  has: if (msg.sender != order_.fromActor) revert ReceiveCallerMismatch();
  says: only the user named as fromActor can send the call
  for:
  - what
- id: facet-sig
  source: '0x03d055b4e26f6a6d0748814580a9e540ae3e80c1'
  file: contracts/order/OrderReceiverManualNativeFacet.sol
  line: 28
  has: SignatureLib.validateSignature(orderHash, toSignature_, order_.toActor);
  says: the resolver's (toActor's) signature is checked in that call
  for:
  - what
- id: facet-lock
  source: '0x03d055b4e26f6a6d0748814580a9e540ae3e80c1'
  file: contracts/order/OrderReceiverManualNativeFacet.sol
  line: 31
  has: commitLock(order_.toActor
  says: and it commits the resolver's collateral lock
  for:
  - what
- id: sigchecker-staticcall
  source: '0x03d055b4e26f6a6d0748814580a9e540ae3e80c1'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 41
  has: (bool success, bytes memory result) = signer.staticcall(
  says: the ERC-1271 call forwards all gas, no fixed amount
  for:
  - notes
- id: key-a-code
  code: '0x1320f0401fd200940f03ca82950a3aaa3abb6aa3'
  is: empty
  says: the first fixed key has no code
  for:
  - notes
- id: key-b-code
  code: '0x2b2046550a409fd1a8bf732b3281ca60c23ee648'
  is: empty
  says: the second fixed key has no code
  for:
  - notes
- id: owner-eoa
  code: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  is: 205
  says: the owner has sent transactions; live
  for:
  - notes
- id: impl-slot
  storage: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aad591720ad78927af82c43cf75e88ba3b100187'
  says: the proxy runs 0xaad59172
  for:
  - notes
- id: susde-bal
  call: '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  is: '707301647567938847'
  says: the proxy holds 0.7073 sUSDe
  for:
  - notes
- id: owner-withdraw
  call: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  fn: withdrawERC20(address,address,uint256)()
  args:
  - '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  - '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  - '707301647567938847'
  from: '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  is: ''
  says: the owner withdraws the sUSDe without a signature
  for:
  - notes
- id: plain-withdraw
  call: '0x9ac7d14d57b444d3d5a7890f519a6864901be8ce'
  fn: withdrawERC20(address,address,uint256)()
  args:
  - '0x9d39a5de30e57443bff2a8307a4256c8797a3497'
  - '0xd8d8e155cd910be56e50d82cec73cb4dde149908'
  - '707301647567938847'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other caller is refused (OwnableUnauthorizedAccount)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ac7d14d, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''nothing passes'' names no act, and the card misses the second use of the same keys.
    Replace What happens with: "The order diamond 0x5b7bee90… asks this resolver (ERC-1271) before a user opens
    a native-ETH order with it; it accepts only a fixed key or the owner plus a second fixed key. The same pair
    co-signs its own order calls. If the second key takes code, both stop until the owner upgrades." Keep the dormancy
    in Evidence (the last call found, 2025-11-14, is an own order call that carri (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Resolver proxy (unverified impl 0xaad59172): its ERC-1271 answer, asked by order diamond 0x5b7bee90
    before a user opens a native-ETH order with it, and its own order calls need a pair of ECDSA signatures (fixed
    key or owner, plus a second fixed key); a user''s act, so not the automation ruling; only an owner upgrade replaces
    the keys; dormant since 2025-11-14. signer-upgrade-only INFORMATIONAL PQ-17, liveness, candidate (was signed-shortcut-lost).
    Refuter''s what-happens rewrite applied by the reader with its checks; whose kept not established (an owner
    sweep shows control, not ownership).'
related: []
---

## What happens

Order diamond 0x5b7bee90… asks this resolver (ERC-1271) before a user opens a native-ETH order with it; it accepts a fixed key or the owner plus a second fixed key. The pair also co-signs its own order calls; if the second key takes code, both stop until an owner upgrade. Last call found 2025-11-14.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xaad591720ad78927af82c43cf75e88ba3b100187#code) takes a 130-byte pair: the first must recover 0x1320f040… or the owner, the second 0x2b204655…, both constants.
- Only the owner [0xd8d8e155…](https://etherscan.io/address/0xd8d8e155cd910be56e50d82cec73cb4dde149908) can upgrade the code; its last transaction found is from 2025-11-17.
- The last call found ran on [2025-11-14](https://etherscan.io/tx/0x1475dce24e7d27a09a58a483584b18f2cc154af74bf282fc410590b04135b3d5); two days later its sender sent its ETH to the owner.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of unverified code 0xaad591720ad78927af82c43cf75e88ba3b100187 (UUPS). isValidSignature (selector 0x1626ba7e, body at 0x09ff) returns 0xdeadc0de unless the signature is exactly 130 bytes; it splits it into two 65-byte signatures and recovers each with OpenZeppelin ECDSA.recover (0x1a95: tryRecover, no code check, no fixed gas). It returns 0x1626ba7e only when the first recovers the immutable 0x1320f0401fd200940f03ca82950a3aaa3abb6aa3 or owner() (the OpenZeppelin v5 Ownable slot 0x9016d09d…9300), and the second recovers the immutable 0x2b2046550a409fd1a8bf732b3281ca60c23ee648. The same second key is checked again (routine 0x2326) on three internal paths when tx.origin is not zero. Both immutables are accounts with no code and nonce 0. If the first key migrates, the owner can still sign first; if the second migrates, nothing passes until an upgrade. upgradeToAndCall goes through _authorizeUpgrade (0x1d27), which calls the owner check (0x1999: CALLER == owner, else OwnableUnauthorizedAccount 0x118cdaa7). Use: the sender 0x7d603af89173d016b822c0e5d5b9afee559468cf called the proxy last in block 23,795,665 (2025-11-14), sent its ETH to the owner in block 23,812,002 and nothing since; the owner's last transaction is in block 23,818,296 (2025-11-17). The study found no transaction calling the proxy in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the keys: isValidSignature recovers both signatures with ECDSA and asks no account; a 130-byte pair from another key returns 0xdeadc0de.
- Ruled out: a setter for the keys: both are PUSH32 constants in the code; only the owner's upgrade replaces them (the owner itself is replaceable by transferOwnership, but only as the first signer).
- Ruled out: a lost shortcut with the same act open by a direct call: not shown from the bytecode, so the card treats the keys as trusted signers.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas, and no replay is listed.
- Ruled out: a path closed for good: the contract has been idle since 2025-11-14, but the owner key has sent transactions and nothing shows it cannot act, so it could restart it.
- Ruled out: the implementation 0xaad59172 as its own row: it is this proxy's code; the family's other address.

### Questions

- Which contract asks this ERC-1271 check (likely 0x5b7bee906b83a1bd76526beae9b1061e505743fd), what it authorises, and whether the owner can do the same act by a direct call?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
