---
id: dovianxupgradedv2-256429e5-signed-shortcut-lost
format: 2
title: DovianX token accounts that take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops, and only for a holder whose account takes real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x256429e52e30a396f9807275d0f975372af1df8b'
  name: DovianXUpgradedV2
  code: verified
  code_url: https://etherscan.io/address/0x256429e52e30a396f9807275d0f975372af1df8b#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly before moving their account to real code; permit then stops.
evidence_level: source
checks:
- id: uninit-name
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: name()(string)
  is: ''
  says: the token name is empty, so initialize never ran here
  for:
  - evidence-3
- id: uninit-symbol
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: symbol()(string)
  is: ''
  says: the token symbol is empty, so initialize never ran here
  for:
  - evidence-3
- id: uninit-supply
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0, so no account holds any DOVX
  for:
  - evidence-3
  - what
- id: uninit-treasury
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: treasury()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: treasury is 0, though initialize sets it to the caller
  for:
  - notes
- id: uninit-rebase
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: rebaseFactor()(uint256)
  is: 0
  says: rebase factor is 0, though initialize sets it to 1e18
  for:
  - notes
- id: uninit-fees
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: fees()(uint128,uint128,uint128,uint128)
  is:
  - 0
  - 0
  - 0
  - 0
  says: all four fee fields are 0, though initialize sets them
  for:
  - notes
- id: uninit-tiers
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: feeTiers(uint256)(uint128,uint128,uint128)
  args:
  - 0
  reverts: true
  says: 'feeTiers(0) reverts: no fee tier exists, though initialize pushes two'
  for:
  - notes
- id: init-slot
  storage: '0x256429e52e30a396f9807275d0f975372af1df8b'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  says: the Initializable storage slot is 0, so initialize never ran
  for:
  - evidence-3
  - what
- id: init-open
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: initialize()()
  from: '0x00000000000000000000000000000000000000aa'
  is: ''
  says: initialize succeeds from an ordinary caller and would start a new token
  for:
  - evidence-3
  - what
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x256429e52e30a396f9807275d0f975372af1df8b'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: no-dovx
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x256429e52e30a396f9807275d0f975372af1df8b'
  is: 0
  says: the contract holds no DOVX of its own
  for:
  - notes
- id: not-proxy
  storage: '0x256429e52e30a396f9807275d0f975372af1df8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is 0: this address is not a proxy'
  for:
  - notes
- id: no-direct-upgrade
  call: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts: true
  says: upgradeToAndCall reverts on this address directly (onlyProxy)
  for:
  - notes
- id: permit-ecdsa
  source: '0x256429e52e30a396f9807275d0f975372af1df8b'
  file: DovianXUpgradedV2.sol
  lines:
  - 4045
  - 4052
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value);
  says: permit recovers the named owner's ECDSA signature and sets only that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-guard
  source: '0x256429e52e30a396f9807275d0f975372af1df8b'
  file: DovianXUpgradedV2.sol
  line: 6114
  has: function initialize() external initializer {
  says: initialize is external and guarded only by the initializer modifier
  for:
  - notes
- id: init-body
  source: '0x256429e52e30a396f9807275d0f975372af1df8b'
  file: DovianXUpgradedV2.sol
  lines:
  - 6114
  - 6135
  has: _mint(initialOwner, INITIAL_MINT);
  says: initialize is the initializer and mints the initial supply to its caller
  for:
  - evidence-3
  - what
- id: upgrade-role
  source: '0x256429e52e30a396f9807275d0f975372af1df8b'
  file: DovianXUpgradedV2.sol
  line: 6477
  has: onlyRole(UPGRADER_ROLE)
  says: upgrade authorisation needs UPGRADER_ROLE, granted only in initialize
  for:
  - notes
- id: approve-direct
  source: '0x256429e52e30a396f9807275d0f975372af1df8b'
  file: DovianXUpgradedV2.sol
  lines:
  - 693
  - 697
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x256429e52e30a396f9807275d0f975372af1df8b'
  file: DovianXUpgradedV2.sol
  line: 1124
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-selector
  selector: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
- id: approve-selector
  selector: '0x256429e52e30a396f9807275d0f975372af1df8b'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-256429e5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the removal rests on no holder existing at the block, but initialize() is open to any
    caller (Initializable slot 0; eth_call succeeds) and mints 10,000,000,000 DOVX to msg.sender (lines 6114-6135),
    so a holder can exist at this address; permit is ECDSA-only and a valid permit succeeds at the block with direct
    approve beside it. The contract is restartable, so it should stay a PQ-19 INFORMATIONAL migration notice stating
    that it is uninitialized with zero supply and no holders at the bl (the card was edited after this answer)'
- who: reader-134, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DovianXUpgradedV2 at 0x256429e52e30a396f9807275d0f975372af1df8b: uninitialized at the block (Initializable
    slot 0, empty name/symbol, zero supply, no ETH or DOVX, EIP-1967 implementation slot zero, upgradeToAndCall
    reverts). initialize() is external with only the initializer modifier and mints INITIAL_MINT (10,000,000,000
    * 10**18) DOVX to its caller while granting all roles (lines 6114-6135), so anyone can create a holder at this
    address. permit recovers the holder''s ECDSA signature with ECDSA.recover/ecrecover and requires it to equal
    owner (lines 4030-4056; ecrecover at 1124); approve sets the caller''s own allowance directly (lines 693-697);
    no ERC-1271 selector exists. LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real code loses
    permit, while an EIP-7702 delegation keeps working and direct approve still works. Resolved the refuter''s objection:
    the draft was a removal claiming no holder exists; the card is now a finding stating the uninitialized zero-supply
    state, the open initialize() that can mint to a caller, and the live permit path. No second refuter was started
    for the same objection; the corrected draft was accepted.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers via ECDSA and requires equality with the owner, approve sets the caller's allowance directly, no ERC-1271 selector exists, initialize is open and mints the initial supply to the caller, and state is uninitialized with zero supply."
  claims: "0f8e6c4c5829c8edeb4c0a0cb5521d0d22892ce87617ddcc6254e852b4c0753b"
related: []
---

## What happens

Uninitialized DovianX (DOVX) has zero supply; anyone can call initialize() and mint the initial supply to themselves. Permit recovers the holder's ECDSA signature; a holder whose account takes real code loses permit, while direct approve still works and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x256429e52e30a396f9807275d0f975372af1df8b#code) recovers the signer with ECDSA and requires it to equal the owner; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x256429e52e30a396f9807275d0f975372af1df8b#code) sets the caller's own allowance directly with no signature.
- [token](https://etherscan.io/address/0x256429e52e30a396f9807275d0f975372af1df8b#readContract) is uninitialized with zero supply; anyone can call initialize() to mint the initial supply to themselves.

## Reviewer notes

### Mechanism

The address runs the verified DovianXUpgradedV2 token code. permit (DovianXUpgradedV2.sol lines 4030-4056) checks the deadline, builds the EIP-712 digest with _useNonce(owner), recovers the signer with ECDSA.recover at line 4047, requires the signer to equal owner, and calls _approve(owner, spender, value). ECDSA.tryRecover calls ecrecover at line 1124 and returns address(0) when the precompile returns nothing; under EIP-8151 that is the result for an account with real code, so permit reverts with ERC2612InvalidSigner. There is no ERC-1271 branch. approve (lines 693-697) calls _approve(_msgSender(), spender, value) directly with no signature. At the block the token is uninitialized: the Initializable slot is 0, name and symbol are empty, totalSupply is 0, and initialize (lines 6114-6135) is external with only the initializer modifier, so anyone can call it, become initialOwner, receive INITIAL_MINT (10,000,000,000 * 10**18) and all roles. The contract holds no ETH or DOVX, is not a proxy (EIP-1967 implementation slot is zero), and upgradeToAndCall reverts when called directly. The study's table records no proxy or copy running this code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the bytecode
- Ruled out: a fixed-gas recovery: ecrecover is called directly with all gas
- Ruled out: a closed or dormant path: initialize() is open at the block and anyone can create a holder by calling it
- Ruled out: use by a proxy: the EIP-1967 implementation slot is zero and the study table records no proxy or copy

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
