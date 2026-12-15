---
id: smarthive-e4422579-rotate-signer-before-migrating
format: 2
title: SmartHive payouts stop if its owner's account moves to real code unprepared
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand over ownership or upgrade
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4422579a14e4cf147e34745de8f977e63cbb7bd'
  name: SmartHive
  code: verified
  code_url: https://etherscan.io/address/0x3c373b174d06db7f05ef9a228a3080537221346a#code
  proxy_of: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key, or upgrade the check to ask a signer with code, before moving the owner's
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  file: contracts/smarthive_upgradeable.sol
  line: 226
  has: address signer = ECDSA.recover(digest, signature);
  says: executePayout recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  file: contracts/smarthive_upgradeable.sol
  line: 228
  has: require(signer == owner(), "INV_SIGNATURE");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  file: contracts/smarthive_upgradeable.sol
  line: 256
  has: usdc.transfer(msg.sender, customerAmount);
  says: executePayout then sends USDC to the caller
  for:
  - what
- id: free
  source: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  file: contracts/smarthive_upgradeable.sol
  lines:
  - 286
  - 294
  has: require(signer == owner(), "INV_SIGNATURE");
  says: freeChallenge recovers a signature, requires the owner, and marks the caller a customer
  for:
  - evidence-1
  - what
- id: xfer
  source: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 102
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another key
  for:
  - action
  - justification
- id: upg
  source: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  file: contracts/smarthive_upgradeable.sol
  lines:
  - 109
  - 113
  has: onlyOwner
  says: the owner can upgrade the implementation
  for:
  - action
  - justification
- id: no1271
  bytecode: '0x3c373b174d06db7f05ef9a228a3080537221346a'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - what
- id: owner
  call: '0xe4422579a14e4cf147e34745de8f977e63cbb7bd'
  fn: owner()(address)
  is: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  says: the owner is 0xd1a6...2657
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xd1a67dd243824bfe9b4f7767822d93dfb0952657'
  is: 2721
  says: the owner has sent 2,721 transactions, so its key is live
  for:
  - action
  - evidence-2
- id: paused
  call: '0xe4422579a14e4cf147e34745de8f977e63cbb7bd'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe4422579a14e4cf147e34745de8f977e63cbb7bd'
  is: 137751
  says: the contract holds 0.137751 USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e4422579, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SmartHive proxy (runs 0x3c373b17): executePayout and freeChallenge accept only an ECDSA signature
    that recovers to owner(), with no ERC-1271 path. The owner has no code and has sent 2,721 transactions; it can
    transferOwnership or upgrade (UUPS). A migration notice, INFORMATIONAL: the owner can already void a payout
    signature without migrating, so it is not a rated voucher finding. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: executePayout and freeChallenge (smarthive_upgradeable.sol:226-228, 286-288) require ECDSA signer == owner(); owner has no code, is live (nonce 2721), not paused, and no isValidSignature, owner withdrawal or pause function exists."
  claims: "3a2c3c31a36c161506a78ee877fe3536718cbee2616979a95bd5d3c5fba0f394"
related: []
---

## What happens

This contract pays out USDC to customers, and registers free challenges, only on an ECDSA signature that recovers to its owner. If the owner's account moves to real code, those signatures stop working; an EIP-7702 delegation keeps working. It is not paused and holds about 0.14 USDC.

## Evidence

- [executePayout and freeChallenge](https://etherscan.io/address/0x3c373b174d06db7f05ef9a228a3080537221346a#code) recover the signer with ECDSA and require it to equal owner().
- [The proxy](https://etherscan.io/address/0xe4422579a14e4cf147e34745de8f977e63cbb7bd#readProxyContract) has an owner account with no code that has sent 2,721 transactions.

## Reviewer notes

### Mechanism

The proxy delegates to SmartHive (UUPS). executePayout (lines 182-266) builds an EIP-712 FundedHivePayout digest over the caller, amount, nonce, challenge and refund flag, recovers it with OpenZeppelin ECDSA.recover (line 226) and requires the signer to equal owner() (line 228); it then transfers USDC to the caller and, unless a refund, the profit share to the owner. freeChallenge (lines 268-299) does the same with a FundedHiveFree digest (lines 286-288) and marks the caller a customer. The owner is an account without code (nonce 2,721) at the block. The owner can transferOwnership (OwnableUpgradeable line 102) or upgrade (upgradeToAndCall, gated by _authorizeUpgrade onlyOwner, lines 109-113); both are direct calls, so the owner could still act after moving to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an owner with code: the code calls ECDSA.recover only, and the runtime code of the implementation has no isValidSignature selector 0x1626ba7e.
- Ruled out: A fixed gas amount: OpenZeppelin ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: A paused or closed path: paused() is false at the block, and SmartHive exposes no pause function.
- Ruled out: Unused implementation: this is the proxy in use, with its own owner and state; the implementation's own row was removed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
