---
id: contract-43fd64dc-rotate-signer-before-migrating
format: 2
title: Closing at a signed price stops if the exposure manager moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the exposure manager's account takes real code; the market's owner can name another
  manager first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43fd64dce55928fb939af921d234bb46c489a756'
  code: bytecode
  code_url: https://etherscan.io/address/0x43fd64dce55928fb939af921d234bb46c489a756#code
  copies: 3
  family: 6c8c72cbcedcb03031dc3722583d548e
  upgradeable: 'no'
  admin: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a new exposure manager on the market before moving the current manager's account to real code.
evidence_level: bytecode
checks:
- id: sel
  bytecode: '0x43fd64dce55928fb939af921d234bb46c489a756'
  has: 6368a30874146103bd57
  says: selector 0x68a30874, the signed close function, is dispatched
  for:
  - what
- id: recover
  bytecode: '0x43fd64dce55928fb939af921d234bb46c489a756'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000815250601c0182600019166000191681526020019150506040518091039020868686604051600081526020016040526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af1158015613200573d6000803e3d6000fd5b505050602060405103519050600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663a1b900e46040518163
  says: the 'Ethereum Signed Message' prefix, the ecrecover call (precompile 1, all gas) and the call to exposureManager()
    on the market in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x43fd64dce55928fb939af921d234bb46c489a756'
  has: 63a1b900e46040518163ffffffff167c0100000000000000000000000000000000000000000000000000000000028152600401602060405180830381600087803b15801561329257600080fd5b505af11580156132a6573d6000803e3d6000fd5b505050506040513d60208110156132bc57600080fd5b810190808051906020019092919050505073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614151561330657600080fd
  says: the recovered address must equal the address exposureManager() returns, else revert
  for:
  - evidence-1
  - justification
  - what
- id: holder
  bytecode: '0x43fd64dce55928fb939af921d234bb46c489a756'
  has: 8760020160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161415156133ba57600080fd5b
  says: the caller must be the position's holder
  for:
  - what
- id: market
  call: '0x43fd64dce55928fb939af921d234bb46c489a756'
  data: '0x0d4ce662'
  is: '0x0000000000000000000000005f73d2c165da9eead4cefb975eb54a6d87f7a803'
  says: the market this contract asks is 0x5f73...a803
  for:
  - evidence-1
  - what
- id: mgr
  call: '0x5f73d2c165da9eead4cefb975eb54a6d87f7a803'
  fn: exposureManager()(address)
  is: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
  says: the market's exposure manager at the block
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x5f73d2c165da9eead4cefb975eb54a6d87f7a803'
  has: 5b6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16141515611e7157600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffff
  says: a market function requires the caller to be the owner (slot 0) and a nonzero address, and writes it to slot
    3
  for:
  - action
  - evidence-2
  - justification
- id: setdisp
  bytecode: '0x5f73d2c165da9eead4cefb975eb54a6d87f7a803'
  has: 63614a8ded1461078f57
  says: selector 0x614a8ded dispatches to that setter
  for:
  - action
  - evidence-2
- id: mowner
  call: '0x5f73d2c165da9eead4cefb975eb54a6d87f7a803'
  fn: owner()(address)
  is: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
  says: the market's owner at the block is the same account
  for:
  - action
  - evidence-2
  - justification
- id: eoa
  code: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
  is: empty
  says: the exposure manager's account has no code at the block
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43fd64dce55928fb939af921d234bb46c489a756'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: exists
  call: '0x43fd64dce55928fb939af921d234bb46c489a756'
  fn: exists(bytes32)(bool)
  args:
  - '0xe9b59f08600dfc9b06bc62c65d3ad3752ca8e7deb213266bf523c20b6c81b89f'
  is: true
  says: a position is recorded at the block
  for:
  - what
- id: openlog
  logs: '0x43fd64dce55928fb939af921d234bb46c489a756'
  topic: '0xd7997adb559d5c6021fff700f82d315823b660be55f57f63fed43580b76b3f21'
  from: 6022259
  to: 6022259
  count: 1
  says: that position was opened in July 2018
  for:
  - what
- id: mkt-status
  call: '0x5f73d2c165da9eead4cefb975eb54a6d87f7a803'
  fn: status(bytes32)(uint8)
  args:
  - '0xe9b59f08600dfc9b06bc62c65d3ad3752ca8e7deb213266bf523c20b6c81b89f'
  is: 4
  says: the market reports the 2018 position closed
  for:
  - what
- id: bucket-gone
  call: '0x7aa5ac363fecfeea5dda4d9de55be6f7b6ee29e1'
  fn: bucketExists(bytes32)(bool)
  args:
  - '0xe9b59f08600dfc9b06bc62c65d3ad3752ca8e7deb213266bf523c20b6c81b89f'
  is: false
  says: the portfolio holds no bucket for that position
  for:
  - what
- id: payout-reverts
  call: '0x7aa5ac363fecfeea5dda4d9de55be6f7b6ee29e1'
  data: '0x92149446e9b59f08600dfc9b06bc62c65d3ad3752ca8e7deb213266bf523c20b6c81b89f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x43fd64dce55928fb939af921d234bb46c489a756'
  reverts: true
  says: the portfolio payout the signed close calls reverts for that position
  for:
  - what
- id: collect-reverts
  call: '0x5f73d2c165da9eead4cefb975eb54a6d87f7a803'
  fn: collect(bytes32)(uint256)
  args:
  - '0xe9b59f08600dfc9b06bc62c65d3ad3752ca8e7deb213266bf523c20b6c81b89f'
  from: '0x7aa5ac363fecfeea5dda4d9de55be6f7b6ee29e1'
  reverts: true
  says: the market will not collect that position again, so no bucket can be made for it
  for:
  - notes
- id: kyc
  call: '0x5f73d2c165da9eead4cefb975eb54a6d87f7a803'
  fn: kyc()(address)
  is: '0xb12c82d3e8b6f2ba7b242296f96527bdd27629c7'
  says: the market's KYC contract
  for:
  - what
- id: kyc-off
  call: '0xb12c82d3e8b6f2ba7b242296f96527bdd27629c7'
  fn: isAccepted(address)(bool)
  args:
  - '0x43fd64dce55928fb939af921d234bb46c489a756'
  is: false
  says: the KYC contract does not accept this contract, so it cannot open new positions now
  for:
  - what
- id: kyc-rbac
  call: '0xb12c82d3e8b6f2ba7b242296f96527bdd27629c7'
  fn: rbac()(address)
  is: '0x12e39721e3727c06ee15ac8111b0b74f75e08153'
  says: the KYC contract asks this role registry
  for:
  - notes
- id: kyc-role-holder
  call: '0xd95a170f3528cbba48ac63788d9b13e98ce800bd'
  data: '0x'
  override:
    '0xd95a170f3528cbba48ac63788d9b13e98ce800bd':
      code: '0x61010860485f395f5f60e45f5f7312e39721e3727c06ee15ac8111b0b74f75e081535af15060205f602460e473b12c82d3e8b6f2ba7b242296f96527bdd27629c75afa5060205ff33f565f52000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000043fd64dce55928fb939af921d234bb46c489a7560000000000000000000000000000000000000000000000000000000000000004757365720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086578706f73757265000000000000000000000000000000000000000000000000e6f091f900000000000000000000000043fd64dce55928fb939af921d234bb46c489a756'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the admin's own role on that registry can accept this contract again, and isAccepted then reads true
  for:
  - what
  - justification
  - notes
- id: kyc-role-stranger
  call: '0x12e39721e3727c06ee15ac8111b0b74f75e08153'
  data: '0x3f565f52000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000043fd64dce55928fb939af921d234bb46c489a7560000000000000000000000000000000000000000000000000000000000000004757365720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086578706f73757265000000000000000000000000000000000000000000000000'
  from: '0x7777777777777777777777777777777777777713'
  reverts: true
  says: the same call from a stranger is refused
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
- who: r-43fd64dc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the one recorded 2018 position can no longer be closed at a signed price (market status
    4, portfolio bucket gone, payout reverts, collect needs status 1); the card should say no recorded position
    can use the path today and that it serves only positions opened from now, which nothing stops (the card was
    edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the root issue rotate-signer-before-migrating (PQ-17): a position contract (unverified
    code, read from the bytecode) whose function 0x68a30874 lets a holder close a position at a price only the market''s
    exposure manager signs with ECDSA; that key is stored and the market''s owner, the same live account (4,667
    transactions), can name another with 0x614a8ded. A manager that takes real code stops signed closes: a migration
    notice, re-rated from the old LOW to INFORMATIONAL, impact liveness. The row''s old Wyvern match and value were
    wrong; it holds no ETH. The refuter showed the one 2018 position is settled (market status 4, no bucket, payout
    and collect revert). A model check then showed that the market''s KYC contract no longer accepts this contract,
    so no new position opens now; the reader corrected that sentence with the isAccepted check and left open whether
    the KYC''s role holder can accept it again (if nobody can, the row is not affected). A candidate.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover compared to market exposureManager(), owner-only setter 0x614a8ded; manager is the market owner, a codeless EOA at the block"
  claims: "b664af87705e7e4f42c4d6a338c52aeb7b88e22b915316addfc070caf86607f2"
related: []
---

## What happens

A position's holder can close it at a price that the market's exposure manager signs with ECDSA. If that manager's account takes real code, its prices stop counting; an EIP-7702 delegation keeps working. It holds no ETH; its one 2018 position is settled, and the market's KYC no longer accepts it.

## Evidence

- [Its code](https://etherscan.io/address/0x43fd64dce55928fb939af921d234bb46c489a756#code) recovers the signer of a signed-message hash and requires it to equal the market's exposureManager().
- [The market](https://etherscan.io/address/0x5f73d2c165da9eead4cefb975eb54a6d87f7a803#code) lets its owner replace the exposure manager; one account is both at the block.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. Function 0x68a30874(id, price, expiryBlock, v, r, s, ...) hashes price and expiry with SHA-256, wraps the digest in the 'Ethereum Signed Message' prefix, recovers the signer with ecrecover (all gas forwarded), then calls exposureManager() on the market stored in slot 2 (0x5f73...a803) and reverts unless the two match. It then requires the caller to be the position's holder (field 2 of the position record), the expiry block not passed and the price at most 1e18, and settles through the market's portfolio. On the market, 0x614a8ded is owner-only and writes slot 3, which exposureManager() returns; owner and exposure manager are the same EOA (0xd95a...00bd, nonce 4667). This contract's owner can also repoint the market (0x5de88008 writes slot 2).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a manager with code: none; the recovered address is compared directly.
- Ruled out: a direct call for the same act (PQ-19): the owner-only 0x6740f80d settles a position at its stored terms, not at a freshly signed price, so it is not the same act.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.
- Ruled out: rechecked later (PQ-15): the price is checked in the same call that uses it.
- Ruled out: use: Blockscout lists four transactions, all from the owner in 2018, and one position-open event (July 2018); the market's last transactions are from March 2019.
- The KYC question: the registry grants the role to the market's own owner (also its exposure manager); a combined
  call (grant, then isAccepted) shows it reads true after, and the same grant is refused to a stranger.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the signed-close gating itself is sound (ecrecover vs exposureManager,
  replaceable by the live market owner). Tried to settle the KYC question: the KYC contract delegates to an
  unverified rbac() contract with no plaintext role string in its own bytecode and no enumeration function; could
  not settle without a wide log scan. Question stays open. Holds.
- 2026-12-29: parithosh's reading on #6132 (21:30): the role registry grants the market's own owner/exposure manager
  the role the KYC asks for, so the path isn't closed for good. Confirmed directly: the owner's grant call makes
  isAccepted read true, and the same call is refused to a stranger. Question closed. Holds.
