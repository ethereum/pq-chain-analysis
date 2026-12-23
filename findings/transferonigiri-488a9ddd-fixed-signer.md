---
id: transferonigiri-488a9ddd-fixed-signer
format: 2
title: Onigiri token transfers stop if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the owner moves to real code; then users who send the call cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  name: TransferOnigiri
  code: verified
  code_url: https://etherscan.io/address/0x488a9ddd656db12dc3e802c2ebccdd6e221ca427#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner account free of real code, or deploy a contract with a replaceable signer and move users
  to it first.
evidence_level: source
checks:
- id: recover
  source: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  file: TransferOnigiri.sol
  line: 358
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the signer is recovered with plain ecrecover over the signed-message hash
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  file: TransferOnigiri.sol
  lines:
  - 443
  - 444
  has: require(confirmed == owner, "Signer is not owner");
  says: updateOnigiri accepts only a signature that recovers to the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  file: TransferOnigiri.sol
  line: 445
  has: transferFrom(msg.sender,address(this), amount)
  says: the caller's own tokens are pulled in, so the caller is the user, not the owner
  for:
  - evidence-1
  - what
- id: ownerset
  source: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  file: TransferOnigiri.sol
  line: 383
  has: owner = msg.sender;
  says: the owner is set to the deployer in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nosetter
  selector: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  slot: '0x0'
  is: '0x000000000000000000000000f0db9ab36902e215cd66c547c23b9e468ca42573'
  says: the owner at the block is 0xf0db9ab36902e215cd66c547c23b9e468ca42573
  for:
  - evidence-2
  - what
- id: ownereoa
  code: '0xf0db9ab36902e215cd66c547c23b9e468ca42573'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: held
  call: '0xb4615aad766f6de3c55330099e907ff7f13f1582'
  fn: balanceOf(address)(uint256)
  args:
  - '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  is: '21812939496083'
  says: the contract holds 21,812.939496083 ONIGI (9 decimals)
  for:
  - notes
- id: withdraw
  source: '0x488a9ddd656db12dc3e802c2ebccdd6e221ca427'
  file: TransferOnigiri.sol
  lines:
  - 448
  - 450
  has: IERC20(transferToken).transfer(owner, _amount);
  says: the owner withdraws the held tokens by a direct call, without a signature
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-488a9ddd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TransferOnigiri: updateOnigiri accepts only an ECDSA signature from owner (0xf0db...2573), written
    only in the constructor with no setter or ERC-1271; users send the call and pay in their own tokens (transferFrom(msg.sender)),
    so they cannot make the owner vouch; the owner withdraws the 21,812.94 ONIGI held (unpriced) by a direct call,
    so nothing is locked. PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19.
    Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. TransferOnigiri: updateOnigiri accepts only an ECDSA signature from owner (0xf0db...2573), written only in the constructor with no setter or ERC-1271; users send the call and pay in their own tokens (transferFrom(msg.sender)), so they cannot make the owner vouch; the owner withdraws the 21,812.94 ONIGI held (unpriced) by a direct call, so nothing is locked. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections."
  claims: "bd6c9f6e94b99567dcea198f7afd5a0ef4975111f37cbf09c49d1d59579f7d66"
related: []
---

## What happens

Users pay ONIGI tokens into this contract with a signature of its owner, a key set at deployment that no function replaces. If the owner's account takes real code, every such call fails; an EIP-7702 delegation keeps working. Users who send the call cannot make the owner vouch.

## Evidence

- [updateOnigiri](https://etherscan.io/address/0x488a9ddd656db12dc3e802c2ebccdd6e221ca427#code) requires the recovered signer to equal the owner, then pulls the caller's tokens.
- [The constructor](https://etherscan.io/address/0x488a9ddd656db12dc3e802c2ebccdd6e221ca427#code) sets the owner to the deployer; no function changes it.

## Reviewer notes

### Mechanism

updateOnigiri (lines 435-446) marks the nonce and the caller as used, hashes (amount, nonce, receiver), recovers the signer of its hex string with the Ethereum signed-message prefix through StringLibrary.recover (line 358, plain ecrecover), requires it to equal the stored owner (line 444), then pulls amount of transferToken from msg.sender (line 445). owner (slot 0) is written only in the constructor (line 383); no transferOwnership or other setter exists. At the block owner is 0xf0db9ab36902e215cd66c547c23b9e468ca42573, an account without code with nonce 45. transferToken is ONIGI (0xb4615aad766f6de3c55330099e907ff7f13f1582, 9 decimals); the contract holds 21,812.939496083 ONIGI and no ETH. Under EIP-8151 a recovery of an owner with real code returns nothing, so line 444 fails for every caller; the callers are users paying in their own tokens (msg.sender), who cannot make the owner's account vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the owner: updateOnigiri has none (lines 435-446).
- Ruled out: locked funds: the ONIGI the contract holds leave by withdrawOnigiri (lines 448-451), a direct call by the owner with no signature, so nothing is locked by the check.
- Ruled out: a fault from fixed gas: the recovery is a plain ecrecover with all gas forwarded (line 358).
- Ruled out: replays and activity: the dossier lists no replays, traces or use for this address, so the card states no activity.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
