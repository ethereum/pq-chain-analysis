---
id: smarthive-8fe7f4e8-rotate-signer-before-migrating
format: 2
title: SmartHive's owner must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fe7f4e8afb1c29e0fef916f1d3dd8e6e7a71587'
  name: SmartHive
  code: verified
  code_url: https://etherscan.io/address/0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d#code
  proxy_of: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership, or upgrade the signature check, before the owner's
  account takes real code.
evidence_level: source
checks:
- id: ecdsapay
  source: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  file: contracts/smarthive_upgradeable.sol
  lines:
  - 218
  - 220
  has: require(signer == owner(), "INV_SIGNATURE");
  says: executePayout recovers the payout signature with ECDSA and requires the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsafee
  source: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  file: contracts/smarthive_upgradeable.sol
  lines:
  - 377
  - 381
  has: address signer = ECDSA.recover(digest, signature);
  says: fee payments are accepted only with an ECDSA signature recovered and compared with the owner
  for:
  - justification
  - what
- id: fee
  source: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  file: contracts/smarthive_upgradeable.sol
  line: 173
  has: usdc.transferFrom(msg.sender, address(this), amount);
  says: challengeFeeUSDC pulls the customer's USDC fee into the contract
  for:
  - what
- id: payout
  source: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  file: contracts/smarthive_upgradeable.sol
  line: 248
  has: usdc.transfer(msg.sender, customerAmount);
  says: executePayout sends USDC to the caller after the owner check
  for:
  - what
- id: rotate
  source: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 102
  - 107
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can install a new owner key by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  file: contracts/smarthive_upgradeable.sol
  lines:
  - 107
  - 111
  has: onlyOwner
  says: upgrades are authorized for the owner
  for:
  - action
  - evidence-2
- id: owner
  call: '0x8fe7f4e8afb1c29e0fef916f1d3dd8e6e7a71587'
  fn: owner()(address)
  is: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  says: the proxy's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  min: 2721
  says: the owner has sent transactions and is live
  for:
  - evidence-2
- id: paused
  call: '0x8fe7f4e8afb1c29e0fef916f1d3dd8e6e7a71587'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: maxw
  storage: '0x8fe7f4e8afb1c29e0fef916f1d3dd8e6e7a71587'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000077359400'
  says: maxWithdraw is 2,000 USDC a day
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8fe7f4e8afb1c29e0fef916f1d3dd8e6e7a71587'
  is: 338310
  says: the proxy holds 0.34 USDC
  for:
  - notes
- id: no1271
  bytecode: '0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d'
  has: 1626ba7e
  absent: true
  says: the implementation never uses the ERC-1271 selector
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
- who: r-8fe7f4e8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartHive EIP-1967 proxy (added for removed implementation 0x2e1c088a): fee payments and USDC
    payouts need an ECDSA signature recovering to owner() (no ERC-1271 path); the live owner rotates with transferOwnership
    and can upgrade by direct call even with code, so impact is liveness. Live (no pause; 2,000 USDC per user per
    day). Holds 0.34 USDC. Re-rated LOW to INFORMATIONAL (migration notice). The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: payout and fee need ECDSA from owner(), live owner rotates or upgrades by direct call. PQ-17 INFORMATIONAL liveness fits."
  claims: "32ae9650f63631cc380aff12a4b47d529571eeb4604f64f96cb2b84f675d8f77"
related: []
---

## What happens

SmartHive takes challenge fees in USDC and pays out profit splits and refunds only when the owner key signs the payout with ECDSA. If the owner's account takes real code, payouts and fee payments stop until ownership moves; an EIP-7702 delegation keeps working.

## Evidence

- [executePayout](https://etherscan.io/address/0x2e1c088a0621d06f699b83d74e9ff59b410ccb3d#code) recovers the signature with ECDSA and requires it to be the owner's.
- The [owner](https://etherscan.io/address/0xd1a67dd243824bfe9b4f7767822d93dfb0952657) is an account without code that has sent transactions; it can transfer ownership and upgrade the contract.

## Reviewer notes

### Mechanism

The proxy runs SmartHive. challengeFeeUSDC and challengeFeeETH call validateSignature (lines 348-384), and executePayout (lines 180-258) does the same inline: an EIP-712 digest over the caller, amount, nonce and challenge is recovered with OpenZeppelin ECDSA.recover and must equal owner(). executePayout then sends USDC to the caller (line 248) and the management share to the management wallet. Other guards on the payout path at the block: paused() is false and SmartHive has no external pause function; maxWithdraw (slot 9) is 2,000 USDC a day per user and has no setter; an owner-run blacklist; non-refund payouts need a FundedHiveCertificate NFT. The owner (0xd1a6…2657, also operatorAddress) is an EOA with nonce 2,721. It can call transferOwnership (OwnableUpgradeable lines 102-107) and upgradeToAndCall, which _authorizeUpgrade gates with onlyOwner (lines 107-111); both check msg.sender, not a signature, so an owner whose account takes real code can still rotate or upgrade. The proxy holds 338,310 units of USDC (0.34 USDC). That USDC comes from customers' challenge fees and leaves only through owner-signed payouts or an upgrade; whose it is (refunds owed to users or the operator's fee income) cannot be read on chain, and value.usd rounds to 0, so whose is left empty.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: both checks use ECDSA.recover only, and the implementation's bytecode has no 0x1626ba7e selector; the 65-byte ERC-1271 rule does not apply.
- Ruled out: an unused implementation: this is the initialized proxy (owner set, EIP-712 domain fundedhive v2 bound to this address), not the implementation 0x2e1c088a.
- Ruled out: the path being closed: paused() is false and there is no external pause; maxWithdraw is 2,000 USDC a day.
- Ruled out: an unsigned exit for customers: none exists, and no owner sweep either; USDC leaves only through owner-signed payouts or an owner upgrade. The owner can still upgrade by a direct call after migrating, so nothing is locked by migration alone.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
