---
id: opalondovault-c9acf406-signed-shortcut-lost
format: 2
title: Dormant OpalOndo vault's token offers permit beside approve
status: confirmed
severity: INFORMATIONAL
justification: Dormant but seedable vault; permit stops only for holders whose accounts take real code, and approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  name: OpalOndoVault
  code: verified
  code_url: https://etherscan.io/address/0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8#code
  copies: 5
  family: e4a8e019e85b2a47a0ad281df67fef43
  upgradeable: 'no'
  admin: '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before seeding this vault, know that permit refuses holders whose accounts take real code; approve works.
evidence_level: onchain
checks:
- id: code-here
  code: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  is: contract
  bytes: 24451
  says: this address holds the 24,451-byte OpalOndoVault runtime code
  for:
  - notes
- id: permit-entry
  selector: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the standard ERC-2612 permit entry point is in this code
  for:
  - what
- id: approve-entry
  selector: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: approve(address,uint256)
  says: the direct approve entry point is in this code, beside the signed permit
  for:
  - action
  - justification
  - what
- id: permit-signer
  source: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  file: ERC20Permit.sol
  lines:
  - 64
  - 65
  has: require(signer == owner
  says: permit recovers the signer and requires it to equal the owner the caller names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply-here
  call: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault's share supply is zero at the pinned block
  for:
  - evidence-2
  - justification
  - what
- id: cap-here
  call: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: maxTotalSupply()(uint256)
  is: 0
  says: the vault's share cap is zero at the pinned block
  for:
  - what
- id: supply-birth
  call: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: totalSupply()(uint256)
  is: 0
  at: 25628572
  says: the share supply was already zero at the first block after the vault's creation
  for:
  - notes
- id: cap-birth
  call: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: maxTotalSupply()(uint256)
  is: 0
  at: 25628572
  says: the share cap was zero at the first block after the vault's creation
  for:
  - notes
- id: supply-mid
  call: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: totalSupply()(uint256)
  is: 0
  at: 26300000
  says: the share supply was still zero at a mid-life check
  for:
  - notes
- id: join-cap
  source: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  file: OrigamiTokenizedBalanceSheetVault.sol
  lines:
  - 316
  - 319
  has: revert ExceededMaxJoinWithShares
  says: a join asking more shares than the capacity reverts
  for:
  - notes
- id: capacity
  source: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  file: OrigamiTBSLib.sol
  lines:
  - 75
  - 80
  has: maxTotalSupply_ - totalSupply_
  says: the join capacity is the cap minus the supply, so zero while the cap is zero
  for:
  - notes
- id: copy-code-253
  code: '0x5b9aa24e45fc0eedbbe364cad76b0b404be8396b'
  is: contract
  bytes: 24451
  says: the same 24,451-byte runtime code sits at 0x5b9aa24e45fc0eedbbe364cad76b0b404be8396b
  for:
  - notes
- id: copy-code-256
  code: '0x79907434f1720273a77516de0c5105d81b4a4058'
  is: contract
  bytes: 24451
  says: the same 24,451-byte runtime code sits at 0x79907434f1720273a77516de0c5105d81b4a4058
  for:
  - notes
- id: copy-code-275
  code: '0x818d64cdbaa0544eab3f3e18c35accbfb0f11696'
  is: contract
  bytes: 24451
  says: the same 24,451-byte runtime code sits at 0x818d64cdbaa0544eab3f3e18c35accbfb0f11696
  for:
  - notes
- id: copy-code-276
  code: '0x74a93f3fc6177cf223c2258a817e56c90ed68802'
  is: contract
  bytes: 24451
  says: the same 24,451-byte runtime code sits at 0x74a93f3fc6177cf223c2258a817e56c90ed68802
  for:
  - notes
- id: copy-same-253
  bytecode: '0x5b9aa24e45fc0eedbbe364cad76b0b404be8396b'
  has: 01611031565b6001600160a01b038216612b795760405162461bcd60e51b815260206004820152602260248201527f45524332303a20617070726f766520746f20746865207a65726f20616464726560448201527f73730000000000000000000000000000000000000000000000000000000000006064820152608401611031565b6001600160a01b038381165f8181526001602090815260408083209487168084529482529182902085905590518481527f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7
  says: a 200-byte stretch of the vault body sits at the same offset in 0x5b9aa24e45fc0eedbbe364cad76b0b404be8396b's
    code
  for:
  - notes
- id: copy-same-256
  bytecode: '0x79907434f1720273a77516de0c5105d81b4a4058'
  has: 01611031565b6001600160a01b038216612b795760405162461bcd60e51b815260206004820152602260248201527f45524332303a20617070726f766520746f20746865207a65726f20616464726560448201527f73730000000000000000000000000000000000000000000000000000000000006064820152608401611031565b6001600160a01b038381165f8181526001602090815260408083209487168084529482529182902085905590518481527f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7
  says: a 200-byte stretch of the vault body sits at the same offset in 0x79907434f1720273a77516de0c5105d81b4a4058's
    code
  for:
  - notes
- id: copy-same-275
  bytecode: '0x818d64cdbaa0544eab3f3e18c35accbfb0f11696'
  has: 01611031565b6001600160a01b038216612b795760405162461bcd60e51b815260206004820152602260248201527f45524332303a20617070726f766520746f20746865207a65726f20616464726560448201527f73730000000000000000000000000000000000000000000000000000000000006064820152608401611031565b6001600160a01b038381165f8181526001602090815260408083209487168084529482529182902085905590518481527f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7
  says: a 200-byte stretch of the vault body sits at the same offset in 0x818d64cdbaa0544eab3f3e18c35accbfb0f11696's
    code
  for:
  - notes
- id: copy-same-276
  bytecode: '0x74a93f3fc6177cf223c2258a817e56c90ed68802'
  has: 01611031565b6001600160a01b038216612b795760405162461bcd60e51b815260206004820152602260248201527f45524332303a20617070726f766520746f20746865207a65726f20616464726560448201527f73730000000000000000000000000000000000000000000000000000000000006064820152608401611031565b6001600160a01b038381165f8181526001602090815260408083209487168084529482529182902085905590518481527f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7
  says: a 200-byte stretch of the vault body sits at the same offset in 0x74a93f3fc6177cf223c2258a817e56c90ed68802's
    code
  for:
  - notes
- id: dormant-253
  call: '0x5b9aa24e45fc0eedbbe364cad76b0b404be8396b'
  fn: totalSupply()(uint256)
  is: 0
  says: 0x5b9aa24e45fc0eedbbe364cad76b0b404be8396b holds no shares at the pinned block
  for:
  - notes
- id: dormant-256
  call: '0x79907434f1720273a77516de0c5105d81b4a4058'
  fn: totalSupply()(uint256)
  is: 0
  says: 0x79907434f1720273a77516de0c5105d81b4a4058 holds no shares at the pinned block
  for:
  - notes
- id: dormant-275
  call: '0x818d64cdbaa0544eab3f3e18c35accbfb0f11696'
  fn: totalSupply()(uint256)
  is: 0
  says: 0x818d64cdbaa0544eab3f3e18c35accbfb0f11696 holds no shares at the pinned block
  for:
  - notes
- id: inuse-supply
  call: '0x74a93f3fc6177cf223c2258a817e56c90ed68802'
  fn: totalSupply()(uint256)
  is: 1000000000000000000
  says: the copy at 0x74a93f3fc6177cf223c2258a817e56c90ed68802 has 1,000,000,000,000,000,000 shares outstanding
    at the pinned block
  for:
  - notes
- id: inuse-cap
  call: '0x74a93f3fc6177cf223c2258a817e56c90ed68802'
  fn: maxTotalSupply()(uint256)
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: that copy is seeded with an open cap, so joins can mint shares there
  for:
  - notes
- id: inuse-moved
  call: '0x74a93f3fc6177cf223c2258a817e56c90ed68802'
  fn: totalSupply()(uint256)
  is: 172700477112407578481
  at: 26300000
  says: that copy's supply differed at a block inside the window, so shares moved there within the 90 days
  for:
  - notes
- id: seed-guard
  source: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  file: contracts/common/OrigamiTokenizedBalanceSheetVault.sol
  lines:
  - 90
  - 92
  has: onlyElevatedAccess nonReentrant { // Only to be used for the first deposit if (totalSupply() != 0) revert
  says: seed() may run only while the share supply is zero, and only elevated access may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: seed-join
  source: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  file: contracts/common/OrigamiTokenizedBalanceSheetVault.sol
  lines:
  - 115
  - 122
  has: _maxTotalSupply = newMaxTotalSupply; emit MaxTotalSupplySet(newMaxTotalSupply); _join($, msg.sender, receiver
  says: seed sets the share cap to any value and mints sharesToMint to any receiver
  for:
  - evidence-2
  - what
- id: seed-access
  source: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  file: contracts/common/access/OrigamiElevatedAccessBase.sol
  lines:
  - 74
  - 75
  has: return (caller == owner || explicitFunctionAccess[caller][fnSelector]);
  says: elevated access is the owner or a caller the owner explicitly allowed
  for:
  - what
- id: owner-here
  call: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  fn: owner()(address)
  is: '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
  says: the vault's owner, who can call seed(), is 0xfb0c51cd
  for:
  - what
- id: owner-eoa
  code: '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
  is: empty
  says: 'the owner has no code: nothing keeps the key from calling seed()'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452'
  is: 346
  says: 'the owner is a live key: 346 transactions by the block'
  for:
  - what
- id: no-1271
  bytecode: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  has: 1626ba7e
  absent: true
  says: the code holds no final isValidSignature (ERC-1271) selector
  for:
  - evidence-1
  - what
- id: exit-reset
  source: '0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8'
  file: contracts/common/OrigamiTokenizedBalanceSheetVault.sol
  lines:
  - 715
  - 716
  has: If the vault has been fully exited, then reset the maxTotalSupply to zero, as if it were newly created. if
    ($.totalSupply == 0) _maxTotalSupply = 0;
  says: zero cap and supply is also a fully exited vault's state, so the reads cannot show it was never seeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c9acf406, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the zero cap is the vault''s designed unseeded state, not a closed one - seed() (OrigamiTokenizedBalanceSheetVault.sol
    lines 90-92 and 119-122) is callable by elevated access whenever totalSupply() is zero, which it is, and it
    mints shares to any receiver and sets any cap; the elevated-access owner 0xfb0c51cd7725c3b5d6a57ce17c9591d9cd1b9452
    is a live EOA (no code, nonce 346 at the block), so this vault can gain holders at any time; per the refuter
    rules a dormant contract that a live ow (the card was edited after this answer)'
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-19 INFORMATIONAL migration notice, impact liveness (the reader corrected the draft after
    the refuter answered; no second refuter). Objection 1 resolved by adopting it: the disproof''s ''no holders
    can ever exist'' was wrong - seed() (OrigamiTokenizedBalanceSheetVault.sol 83-92) is onlyElevatedAccess, callable
    by the owner or an explicitly allowed caller whenever totalSupply() is zero, which it is, and it mints shares
    to any receiver and sets any cap (lines 115-121); the owner 0xfb0c51cd is a live EOA (no code, 346 transactions
    at the block, read by owner() and nonce). Objection 2 resolved by adopting it: zero cap and supply is also a
    fully exited vault''s state (line 716), so the card no longer claims it was never seeded - the card is a dormancy
    notice, not a never-used claim. The card now keeps the row as the PQ-19 notice (permit beside approve, no ERC-1271,
    dormant but seedable); the refuter''s deployer-link backing (nonce 243-244 across creation) and the re-run of
    every author read (20 checks) stand; the in-use copy 0x74a93f3f gets its own row.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "9130c66bcdd3b12e30e6abc3dde9aada74652b3c9650e70ed21f35e9547d70b8"
related: []
---

## What happens

The dormant vault's token offers permit beside approve. permit recovers a signer with ecrecover and never asks ERC-1271. It can gain holders: seed() mints shares and sets the cap while supply is zero, and its owner is a live key. A holder whose account takes code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8#code) recovers a signer with ecrecover; the code holds no ERC-1271 selector.
- [seed](https://etherscan.io/address/0xc9acf406f8e50a7087ba4cc9e0bb63c2cd4866a8#code) mints shares and sets the cap while supply is zero; its owner is a live key.

## Reviewer notes

### Mechanism

The vault inherits Origami's ERC20 with permit (ERC20Permit.sol 64-65): the signed path recovers the signer with ecrecover, requires it to equal the owner field and writes the allowance; approve writes the allowance with no signature, and the code holds no ERC-1271 selector. The vault is dormant: share supply and cap are zero at the pinned block, at the first block after creation and mid-window, and a join above the cap-minus-supply capacity reverts. It can gain holders: seed() (OrigamiTokenizedBalanceSheetVault.sol 83-92) is onlyElevatedAccess - the owner 0xfb0c51cd (a live EOA, 346 transactions by the block) or an explicitly allowed caller (OrigamiElevatedAccessBase.sol 73-75) - and while totalSupply() is zero, which it is, it mints sharesToMint to any receiver and sets _maxTotalSupply to any value (lines 115-121). Zero cap and supply is also a fully exited vault's state (line 716 resets the cap), so the reads cannot show it was never seeded. When holders exist, a holder whose account takes real code loses permit (an EIP-7702 delegation keeps working) and must call approve. The same code runs at four more addresses: three dormant, and 0x74a93f3f in use with 1e18 shares outstanding, which gets its own row.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a join that creates holders without seed: with cap 0 a join above the capacity reverts (join-cap, capacity).
- Ruled out: an ERC-1271 path for owners with code: the isValidSignature selector is absent from the code (no-1271).
- Ruled out: a fixed-gas recovery: the recovery at ERC20Permit.sol 64-65 is a plain ecrecover call with no gas amount (permit-signer).
- Ruled out: holders today: supply and cap are zero at the pinned block, at birth and mid-window (supply-here, cap-here, supply-birth, cap-birth, supply-mid).
- Ruled out: the other copies as holders here: three are dormant (dormant-253, dormant-256, dormant-275); the fourth is in use and gets its own row (copy-code-276, copy-same-276, inuse-supply).
- Ruled out: zero supply proving it was never seeded: a fully exited vault resets its cap to zero (exit-reset), so the reads cannot show that.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
