---
id: fiat24account-5fc17218-signed-shortcut-lost
format: 2
title: Buyers whose accounts take real code lose the permit way to buy an account NFT
status: confirmed
severity: INFORMATIONAL
justification: Only a buyer that moves its own account to real code loses the permit shortcut; approve plus the
  plain buy stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fc17218196581864974574d715cfc7334794cbe'
  name: Fiat24Account
  code: verified
  code_url: https://etherscan.io/address/0xd7beabce54a225e0b7dc905174003ae3fb78458c#code
  proxy_of: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  copies: 2
  family: ea1a9b2e83c692c2cffc91070b8ced7c
  upgradeable: 'yes'
  admin: '0x422c9780677d153e2a8030ab41014e31b6a165ab'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell buyers to approve the token and use the plain buy once their account takes real code; dropping the
  permit buy takes an upgrade.
evidence_level: source
checks:
- id: permit-fn
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  line: 137
  has: function mintByClientWithF24WithPermit(uint256 _tokenId, uint256 _walletProvider, bytes memory sig, uint256
    deadline) external {
  says: the permit buy takes a signature from the caller
  for:
  - evidence-1
  - what
- id: active-guard
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  line: 138
  has: 'require(f24IsActive, "Fiat24Account: This function is inactive");'
  says: the permit buy runs only while f24IsActive is set
  for:
  - action
  - what
- id: vrs-split
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  lines:
  - 151
  - 155
  has: v := and(mload(add(sig, 65)), 255)
  says: only the first 65 bytes of the signature are used, as r, s and v
  for:
  - evidence-1
  - justification
  - what
- id: permit-call
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  line: 157
  has: f24.permit(msg.sender, address(this), accountPrice, deadline, v, r, s);
  says: the signature goes to the stored token's permit, for the caller as owner
  for:
  - evidence-1
  - justification
  - what
- id: token-recover
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 56
  - 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit of the token type this code is built against recovers with ECDSA and requires the owner
  for:
  - justification
  - what
- id: direct-fn
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  line: 112
  has: function mintByClientWithF24(uint256 _tokenId, uint256 _walletProvider) external {
  says: a buy for the token without a signature exists
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-guard
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  line: 113
  has: 'require(f24IsActive, "Fiat24Account: This function is inactive");'
  says: the plain token buy has the same switch
  for:
  - action
  - what
- id: direct-allowance
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  line: 121
  has: 'require(f24.allowance(_msgSender(), address(this)) >= accountPrice, "Fiat24Account: Not enough allowance
    for mintByClientWithF24");'
  says: the plain buy uses an allowance the buyer set by approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-burn
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  line: 123
  has: f24.burnFrom(_msgSender(), accountPrice);
  says: the plain buy burns the price from the buyer, as the permit buy does
  for:
  - evidence-2
- id: activate
  source: '0xd7beabce54a225e0b7dc905174003ae3fb78458c'
  file: contracts/Fiat24Account.sol
  lines:
  - 290
  - 295
  has: 'require(hasRole(OPERATOR_ROLE, msg.sender), "Fiat24Account: Not an operator");'
  says: activateF24 sets the token, the price list and the switch, for OPERATOR_ROLE only
  for:
  - action
  - evidence-3
  - what
- id: s358
  storage: '0x5fc17218196581864974574d715cfc7334794cbe'
  slot: '0x166'
  is: '0x0000000000000000000000000000000000000000000000000000000000000a0a'
  says: the slot after the role map packs min and max digits (10 and 10) and the token address, which is unset (zero)
  for:
  - what
- id: s359
  storage: '0x5fc17218196581864974574d715cfc7334794cbe'
  slot: '0x167'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the price list address is unset and f24IsActive is false: both token buys are off'
  for:
  - evidence-3
  - what
- id: paused
  call: '0x5fc17218196581864974574d715cfc7334794cbe'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: supply
  call: '0x5fc17218196581864974574d715cfc7334794cbe'
  fn: totalSupply()(uint256)
  is: 4
  says: 'four account NFTs exist: the proxy is in use'
  for:
  - what
- id: operator
  call: '0x5fc17218196581864974574d715cfc7334794cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x1272c99befa7a70f935edca81bf9a6e85c6d9d59'
  is: true
  says: 0x1272...9d59 holds OPERATOR_ROLE
  for:
  - evidence-3
  - what
- id: operator-eoa
  code: '0x1272c99befa7a70f935edca81bf9a6e85c6d9d59'
  is: empty
  says: that operator is an account without code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5fc17218, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: no function switches the permit buy off alone (f24IsActive guards both buys and activateF24
    only sets it true); the action should just tell buyers to approve and use mintByClientWithF24, or say disabling
    the permit buy needs an upgrade by the proxy admin (the card was edited after this answer)'
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Fiat24Account''s permit buy passes only
    (v, r, s) to the token''s permit; approve plus the plain buy does the same purchase. Dormant: both token buys
    are off at the block and an operator can turn them on with activateF24. Reader correction after the refuter
    disagreed: the action no longer says to switch the permit buy off (no function does; one flag guards both buys),
    it says dropping it takes an upgrade; the unbacked "deployer" label and an unbacked notes line were removed,
    and the ECDSA sentence is scoped to the token type it is built for. The card check accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fiat24Account.sol 137-157 passes v,r,s to F24 permit (ECDSA, draft-ERC20Permit 56-57); mintByClientWithF24 (112-123) is the approve twin; slots 0x166-0x167 show both buys off, stated"
  claims: "1c40511bc1a99239275beeb4be1a7f10b35595407876930a95c8283023e24e3d"
related: []
---

## What happens

This contract sells account NFTs for a token by permit, passing on only a (v, r, s) signature that the token type it is built for checks by ECDSA. A buyer whose account takes real code loses it; approve and the plain buy still work. Both token buys are off at the block; an operator can turn them on.

## Evidence

- [mintByClientWithF24WithPermit](https://etherscan.io/address/0xd7beabce54a225e0b7dc905174003ae3fb78458c#code) splits the signature into v, r, s and calls the token's permit for the caller.
- [mintByClientWithF24](https://etherscan.io/address/0xd7beabce54a225e0b7dc905174003ae3fb78458c#code) does the same buy with an allowance set by a direct approve.
- [activateF24](https://etherscan.io/address/0xd7beabce54a225e0b7dc905174003ae3fb78458c#code) turns the token buys on for operators; at the block no token is set and they are off.

## Reviewer notes

### Mechanism

mintByClientWithF24WithPermit (lines 137-171) requires f24IsActive (138), checks digits and _mintAllowed for the caller, prices the id from the stored price list, splits sig into v, r, s (151-156) and calls permit on the stored token for msg.sender (157), then burnFrom (159) and _mint, whose _beforeTokenTransfer requires not paused (358). The token type it is compiled against is an OpenZeppelin ERC20Permit whose permit recovers with ECDSA and requires the owner (draft-ERC20Permit 56-57); this contract makes no recovery itself. mintByClientWithF24 (112-135) is the same buy after a direct approve (121, 123). activateF24 (290-295, OPERATOR_ROLE) sets the token, the price list and f24IsActive. DEFAULT_ADMIN_ROLE can grant OPERATOR_ROLE through grantRole; addRole (319-322) hashes abi.encode(role), so it does not grant OPERATOR_ROLE. The proxy admin can also upgrade. At the block: f24IsActive false and no token or price list set (slots 0x166-0x167, after min and max digits 10 and 10), not paused, 4 accounts minted, 0x1272…9d59 holds OPERATOR_ROLE and has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a buyer with real code: this contract passes only (v, r, s) on (151-157), so a longer signature never reaches the token.
- Ruled out: A recovery in this contract's own code: there is none; the recovery is the token's permit, so the old 'no ecrecover' removal did not look at the signed path.
- Ruled out: mintByClient (91-110) is not a twin: it mints other ids (min and max digits) for free, on other terms.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
