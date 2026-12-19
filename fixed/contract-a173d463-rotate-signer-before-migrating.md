---
id: contract-a173d463-rotate-signer-before-migrating
format: 2
title: Voucher signing key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers fail once the owner account takes real code; the owner can hand the key to a new account
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  code: bytecode
  code_url: https://etherscan.io/address/0xa173d4637aa2e317d29bda26dc170b64890cbaa6#code
  proxy_of: '0x33b35920da6e4706985652f8d3e6a122ec7fdc0b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x41a5ffcbbb399c0e1fde3de7e3fe0ed25078e6b7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before the owner account moves to real code.
evidence_level: executed
checks:
- id: ecr
  bytecode: '0x33b35920da6e4706985652f8d3e6a122ec7fdc0b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x33b35920da6e4706985652f8d3e6a122ec7fdc0b'
  has: 7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b0316816001600160a01b03161462001286576040517f118cdaa7
  says: the voucher check compares the recovered address with the owner slot and reverts OwnableUnauthorizedAccount
    on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x33b35920da6e4706985652f8d3e6a122ec7fdc0b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: mintsel
  bytecode: '0x33b35920da6e4706985652f8d3e6a122ec7fdc0b'
  has: 6340c10f198760000151838960600151
  says: the voucher mint path calls mint(address,uint256) for the voucher's beneficiary
  for:
  - what
- id: impl
  storage: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000033b35920da6e4706985652f8d3e6a122ec7fdc0b'
  says: the proxy runs implementation 0x33b35920
  for:
  - evidence-1
- id: owner
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  fn: owner()(address)
  is: '0x41a5ffcbbb399c0e1fde3de7e3fe0ed25078e6b7'
  says: the owner, which is also the voucher signer
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x41a5ffcbbb399c0e1fde3de7e3fe0ed25078e6b7'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x41a5ffcbbb399c0e1fde3de7e3fe0ed25078e6b7'
  is: 224
  says: the owner key has sent 224 transactions
  for:
  - notes
- id: paused
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  fn: paused()(bool)
  is: false
  says: the proxy is not paused
  for:
  - what
- id: proxy-nonce
  nonce: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  is: 1
  says: the proxy has created no contract, so it has deployed no token
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: view-ok
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0x5cd7ec3800000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004148b57723aec652a77e703694d7affc6ec5bd0e29e5a2474927662c1dcf6677426d117fcf3af90efaf61b156eb060091e9c2119464abe655ccb2358b6dca5f90d1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa173d4637aa2e317d29bda26dc170b64890cbaa6':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a test key as owner, the voucher view accepts an EIP-712 voucher signed by that key
  for:
  - notes
- id: view-wrong
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0x5cd7ec3800000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004148b57723aec652a77e703694d7affc6ec5bd0e29e5a2474927662c1dcf6677426d117fcf3af90efaf61b156eb060091e9c2119464abe655ccb2358b6dca5f90d1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the real owner in place, the same voucher is refused
  for:
  - notes
- id: mint-ok
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0x91f8e36400000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004148b57723aec652a77e703694d7affc6ec5bd0e29e5a2474927662c1dcf6677426d117fcf3af90efaf61b156eb060091e9c2119464abe655ccb2358b6dca5f90d1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002414200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024142000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b2'
  override:
    '0xa173d4637aa2e317d29bda26dc170b64890cbaa6':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with a test key as owner, a voucher signed by that key passes the redemption-recording function (0x91f8e364)
  for:
  - evidence-1
  - what
- id: mint-wrong
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0x91f8e36400000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004148b57723aec652a77e703694d7affc6ec5bd0e29e5a2474927662c1dcf6677426d117fcf3af90efaf61b156eb060091e9c2119464abe655ccb2358b6dca5f90d1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002414200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024142000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b2'
  reverts_with: '0x118cdaa7000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: 'with the real owner in place, the same voucher reverts OwnableUnauthorizedAccount: the signature must recover
    the owner'
  for:
  - evidence-1
  - what
- id: sync-ok
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0xcb7ec65700000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004148b57723aec652a77e703694d7affc6ec5bd0e29e5a2474927662c1dcf6677426d117fcf3af90efaf61b156eb060091e9c2119464abe655ccb2358b6dca5f90d1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b2'
  override:
    '0xa173d4637aa2e317d29bda26dc170b64890cbaa6':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with a test key as owner, the same voucher also passes the minting function (0xcb7ec657)
  for:
  - what
- id: sync-wrong
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0xcb7ec65700000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004148b57723aec652a77e703694d7affc6ec5bd0e29e5a2474927662c1dcf6677426d117fcf3af90efaf61b156eb060091e9c2119464abe655ccb2358b6dca5f90d1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000b2'
  reverts_with: '0x118cdaa7000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with the real owner in place, the minting function refuses it
  for:
  - what
- id: rotate-owner
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x41a5ffcbbb399c0e1fde3de7e3fe0ed25078e6b7'
  is: 0x
  says: transferOwnership called by the owner succeeds, replacing the voucher key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: transferOwnership called by anyone else reverts
  for:
  - evidence-2
- id: upgrade-owner
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0x4f1ef28600000000000000000000000033b35920da6e4706985652f8d3e6a122ec7fdc0b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x41a5ffcbbb399c0e1fde3de7e3fe0ed25078e6b7'
  is: 0x
  says: the owner can upgrade the proxy (upgradeToAndCall)
  for:
  - notes
- id: upgrade-other
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0x4f1ef28600000000000000000000000033b35920da6e4706985652f8d3e6a122ec7fdc0b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: nobody else can upgrade it
  for:
  - notes
- id: pause-owner
  call: '0xa173d4637aa2e317d29bda26dc170b64890cbaa6'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x41a5ffcbbb399c0e1fde3de7e3fe0ed25078e6b7'
  is: 0x
  says: the owner can pause the proxy, which stops every voucher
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
- who: r-a173d463, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: checks: mint-ok/mint-wrong label 0x91f8e364 as the minting function and sync-ok 0xcb7ec657 as
    the second; reversed, 0xcb7ec657 deploys the token and mints, 0x91f8e364 only records the voucher. The card
    text holds; the checks'' says should be swapped. (the card was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SatoshiSync voucher EIP-1967 proxy (added for removed implementation 0x33b35920, unverified):
    two voucher functions (minting 0xcb7ec657, redemption record 0x91f8e364) need the owner key''s ECDSA signature
    (no ERC-1271 path); the live owner rotates by transferOwnership and can pause or upgrade. Live. Re-rated LOW
    to INFORMATIONAL (migration notice). Refuter''s only objection: two check descriptions had the two functions
    swapped; corrected in the checks and notes (card text unchanged); resubmitted and accepted.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: vouchers need the owner key's ECDSA, no 1271, not paused, transferOwnership rotates. PQ-17 INFORMATIONAL fits."
  claims: "ae50e02f9b6d8b1b18abb3601ff8b18ca66af885e2f551e19d113a76da30a56d"
related: []
---

## What happens

This proxy mints tokens to a beneficiary, or records a redemption, when its owner key signs a voucher with ECDSA. It is not paused and has deployed no token so far. If the owner account takes real code, vouchers fail until a new owner is set; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation](https://etherscan.io/address/0x33b35920da6e4706985652f8d3e6a122ec7fdc0b#code) recovers the voucher signature with ECDSA and reverts unless it is the owner, with no ERC-1271 path.
- [transferOwnership](https://etherscan.io/address/0xa173d4637aa2e317d29bda26dc170b64890cbaa6#code) replaces the owner and so the voucher key; only the owner, an account without code, can call it.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs unverified UUPS implementation 0x33b35920 (EIP-712 domain SatoshiSync, version 1). Two voucher functions, 0x91f8e364 and 0xcb7ec657, first require not paused and take the reentrancy lock, then hash Voucher(address beneficiary,uint256 redeemableAfter,bytes32 ticker,uint256 amount,uint256 nonce), recover the 65-byte signature with OpenZeppelin ECDSA (precompile called with all gas) and revert OwnableUnauthorizedAccount unless the result is owner(). 0xcb7ec657 checks the per-beneficiary nonce, deploys the ticker's token by CREATE2 if missing, and mints the fee to feeReceiver and the rest to the beneficiary. 0x91f8e364 marks the signature used, requires redeemableAfter has passed and emits an event. A view (0x5cd7ec38) returns whether a voucher is signed by the owner. Simulations with a test key written into the Ownable slot pass all three; with the real owner they fail. transferOwnership, setPaused and upgradeToAndCall are owner-only. The owner 0x41a5ffcb is an account without code that deployed the proxy and has sent 224 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: the implementation has no isValidSignature(bytes32,bytes) selector, and the recovered address is only compared with owner(); the 65-byte ERC-1271 rule does not apply.
- Ruled out: A fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL to address 1).
- Ruled out: A rated voucher finding (a signature others relied on, checked later): the owner can already refuse every voucher without migrating, by setPaused(true) or an upgrade, both of which succeed from the owner at the block; migrating adds nothing.
- Ruled out: A closed path: the proxy is not paused and the owner is a live key without code.
- Ruled out: An implementation used alone: this proxy's EIP-1967 slot points at 0x33b35920, and this card is about the proxy.
- Ruled out: Other signed functions: 0x3afe67ba and 0x77f092d4 do not reach the recovery; 0x77f092d4 is the initializer and reverts InvalidInitialization.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
