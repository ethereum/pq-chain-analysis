---
id: tcqseasononemanager-d1ea5b6c-rotate-signer-before-migrating
format: 2
title: Edition sale refuses ETH buyers if its signer keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1ea5b6cac8b11a3751b09cc3e42b1945bac9633'
  name: TCQSeasonOneManager
  code: verified
  code_url: https://etherscan.io/address/0x10ba17817b6c51ac22ab87bf0191ccbc04d1d94d#code
  proxy_of: '0x10ba17817b6c51ac22ab87bf0191ccbc04d1d94d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new key with addSigner and remove the old one before a signer's account takes real code.
evidence_level: source
checks:
- id: sig
  source: '0x10ba17817b6c51ac22ab87bf0191ccbc04d1d94d'
  file: contracts/managers/calder/TCQSeasonOneManager.sol
  line: 200
  has: require(_verifySignedMessage(messageHash, sig), "proper signature is required");
  says: buy requires a valid signed pass for the caller
  for:
  - evidence-1
  - what
- id: verify
  source: '0x10ba17817b6c51ac22ab87bf0191ccbc04d1d94d'
  file: contracts/access/SignerRoleUpgradeable.sol
  line: 63
  has: return isSigner(messageHash.toEthSignedMessageHash().recover(signature));
  says: the pass is recovered with ECDSA and the recovered address must be on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: price
  source: '0x10ba17817b6c51ac22ab87bf0191ccbc04d1d94d'
  file: contracts/managers/calder/TCQSeasonOneManager.sol
  lines:
  - 197
  - 198
  has: 'uint256 price = isEE ? basePrice : basePrice * 2;'
  says: the price is basePrice for early entry and twice it otherwise
  for:
  - what
- id: baseprice
  call: '0xd1ea5b6cac8b11a3751b09cc3e42b1945bac9633'
  fn: basePrice()(uint256)
  is: '5000000000000000000'
  says: basePrice is 5 ETH
  for:
  - what
- id: rotate
  source: '0x10ba17817b6c51ac22ab87bf0191ccbc04d1d94d'
  file: contracts/access/SignerRoleUpgradeable.sol
  lines:
  - 41
  - 47
  has: function addSigner(address account) public virtual onlyOwner
  says: the owner adds and removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd1ea5b6cac8b11a3751b09cc3e42b1945bac9633'
  fn: owner()(address)
  is: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  says: the owner that manages the signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: 466
  says: the owner has sent 466 transactions, so its key is live
  for:
  - evidence-2
- id: paused
  call: '0xd1ea5b6cac8b11a3751b09cc3e42b1945bac9633'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
- id: held
  call: '0x627bc390ebcdce7a1e130dbcfce8b7de94cdbc50'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1ea5b6cac8b11a3751b09cc3e42b1945bac9633'
  is: 52
  says: the manager holds 52 editions for sale
  for:
  - what
- id: nftname
  call: '0x627bc390ebcdce7a1e130dbcfce8b7de94cdbc50'
  fn: name()(string)
  is: The Calder Question
  says: the editions are The Calder Question tokens
  for:
  - what
- id: live
  call: '0xd1ea5b6cac8b11a3751b09cc3e42b1945bac9633'
  data: '0x03845d0a000000000000000000000000affed4f375d686e8d38ffda8009c5d8c126f00a60000000000000000000000000000000000000000000000000000000000000001'
  from: '0xaffed4f375d686e8d38ffda8009c5d8c126f00a6'
  is: 0x
  says: a signer-sent buyWithMoonPay succeeds, so the sale has started and stock is left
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
- who: r-d1ea5b6c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TCQSeasonOneManager UUPS proxy (added from implementation 0x10ba1781): paid buy needs a pass signed
    with ECDSA by a key on the stored signer list, no ERC-1271; the live owner (466 transactions, itself a signer)
    can rotate the list with addSigner and removeSigner. Sale open with 52 editions. Migration notice, PQ-17, INFORMATIONAL;
    signers'' direct buyWithMoonPay and batchSale take no ETH, so not PQ-19. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy requires isSigner(ECDSA recover) (SignerRoleUpgradeable.sol:63, TCQSeasonOneManager.sol:200); owner EOA rotates via addSigner/removeSigner; paused false and live call show sale running"
  claims: "fad9a3da4bf27a689c84cb948977412226534b431c52f004f0d3c5e305e92b48"
related: []
---

## What happens

This sale is open with 52 editions of The Calder Question left; a buyer pays 5 or 10 ETH and needs a pass signed by a key on its signer list. A signer whose account takes real code stops counting until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x10ba17817b6c51ac22ab87bf0191ccbc04d1d94d#code) recovers the pass with ECDSA and requires the recovered address to be on the signer list.
- The [owner](https://etherscan.io/address/0xaffed4f375d686e8d38ffda8009c5d8c126f00a6), an account without code, adds and removes signers with addSigner and removeSigner.

## Reviewer notes

### Mechanism

The address is a UUPS proxy running TCQSeasonOneManager. buy (lines 192-205) checks msg.value against basePrice (5 ETH) or twice it, hashes chain id, this address, the caller, isEE and the type, and requires _verifySignedMessage, which recovers the eth-signed hash with OpenZeppelin ECDSA (built-in ecrecover, all gas forwarded) and returns isSigner(recovered). It then transfers the next edition from the manager's stock and sends the ETH to the treasury. addSigner and removeSigner are onlyOwner (SignerRoleUpgradeable lines 41-47); renounceSigner lets a signer drop itself. _authorizeUpgrade is onlyOwner (line 302), so the owner can also upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignedMessage only compares the ECDSA result with the signer list (SignerRoleUpgradeable lines 53-64).
- Ruled out: a fixed gas amount: the recovery is the compiler's ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: paused() is false, the manager holds 52 editions, and a buyWithMoonPay call from the owner succeeds, so reserveTransferred is set and the sale runs.
- Ruled out: a direct path for the same act: buyWithMoonPay and batchSale let a signer itself send editions without ETH payment on chain; buy, the paid path for buyers, has no unsigned version.
- Ruled out: the full signer list needs SignerAdded and SignerRemoved logs; the owner is one signer at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
