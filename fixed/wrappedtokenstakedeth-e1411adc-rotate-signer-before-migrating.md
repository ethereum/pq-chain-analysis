---
id: wrappedtokenstakedeth-e1411adc-rotate-signer-before-migrating
format: 2
title: Wrapped wstETH withdrawals stop if the owner account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and it can name a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1411adcff539efde126db8866e6306f50516a50'
  name: WrappedTokenStakedETH
  project: hashnote
  code: verified
  code_url: https://etherscan.io/address/0x845869240c6b8c1f2ac0070e2302886f3c3dd076#code
  proxy_of: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4e352aeb1e9997653d4c93d7c5965dc714e0ae17'
value:
  usd: 38
  whose: users
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 226
  has: address recoveredAddress = ecrecover(
  says: the withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 243
  has: if (recoveredAddress == address(0) || recoveredAddress != owner()) revert InvalidSignature();
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: path1
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 157
  has: _assertWithdrawSignature(msg.sender, _amount, _v, _r, _s);
  says: withdraw checks the owner's signature before paying out
  for:
  - evidence-1
  - what
- id: path2
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 179
  has: _assertWithdrawSignature(_recipient, _amount, _v, _r, _s);
  says: withdrawTo checks the owner's signature before paying out
  for:
  - evidence-1
  - what
- id: fundadmin
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 198
  has: if (!authority.doesUserHaveRole(msg.sender, Role.System_FundAdmin)) revert NotPermissioned();
  says: withdrawToFundAdminOnly needs only the fund admin role, no signature
  for:
  - what
- id: rotate
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner names a new owner by a direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe1411adcff539efde126db8866e6306f50516a50'
  fn: owner()(address)
  is: '0x4e352aeb1e9997653d4c93d7c5965dc714e0ae17'
  says: the owner whose signature withdrawals need
  for:
  - action
  - evidence-2
- id: ownerkey
  code: '0x4e352aeb1e9997653d4c93d7c5965dc714e0ae17'
  is: empty
  says: the owner is an account without code, so it signs with ECDSA today
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x4e352aeb1e9997653d4c93d7c5965dc714e0ae17'
  is: 0
  says: the owner has a nonce of 0
  for:
  - evidence-2
- id: team
  call: '0xe1411adcff539efde126db8866e6306f50516a50'
  fn: name()(string)
  is: Hashnote Wrapped wstETH
  says: the token names Hashnote on chain
  for:
  - project
  - what
- id: supply
  call: '0xe1411adcff539efde126db8866e6306f50516a50'
  fn: totalSupply()(uint256)
  is: '17011019506130729'
  says: 0.017 tokens are issued
  for:
  - evidence-3
- id: held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1411adcff539efde126db8866e6306f50516a50'
  is: '17011019506130729'
  says: the token holds 0.017 wstETH, the same amount as its supply
  for:
  - evidence-3
  - whose
- id: mint
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 77
  has: _mint(_recipient, _amount);
  says: depositors receive tokens for what they deposit
  for:
  - whose
- id: pull
  source: '0x845869240c6b8c1f2ac0070e2302886f3c3dd076'
  file: src/core/coins/DepositWithdrawToken.sol
  line: 81
  has: underlying.safeTransferFrom(_from, address(this), _amount);
  says: the deposited wstETH is held by this contract for its holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e1411adc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hashnote wrapped wstETH: owner-signed withdrawals by ecrecover, owner can transferOwnership;
    PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Hashnote wrapped wstETH: owner-signed withdrawals by ecrecover, owner can transferOwnership; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "92fa20ae544c46dc143e8715b92fcb5cacf2188b7459159c032822fdfbe2c781"
related: []
---

## What happens

Hashnote's wrapped wstETH pays out a holder's withdrawal against an ECDSA signature from its owner. If the owner's account takes real code, these withdrawals stop until it names a new owner; an EIP-7702 delegation still works. A holder of the fund admin role can withdraw without that signature.

## Evidence

- [withdraw](https://etherscan.io/address/0x845869240c6b8c1f2ac0070e2302886f3c3dd076#code) recovers the signer with ECDSA and reverts unless it is the owner.
- The [owner](https://etherscan.io/address/0x4e352aeb1e9997653d4c93d7c5965dc714e0ae17) is an account without code; transferOwnership lets it name a new owner.
- The [token](https://etherscan.io/address/0xe1411adcff539efde126db8866e6306f50516a50) has 0.017 tokens issued and holds 0.017 wstETH for its holders.

## Reviewer notes

### Mechanism

withdraw and withdrawTo (DepositWithdrawToken.sol, lines 157 and 179) check the caller with the authority's canCall, then call _assertWithdrawSignature: a raw ecrecover (line 226, no signature library) over an EIP-712 Withdraw(to, amount, nonce) hash, reverting unless the recovered address is owner() (line 243). There is no ERC-1271 path, so an owner whose account has real code cannot sign. _withdrawTo then burns the caller's tokens and sends wstETH to the recipient. owner() is an OpenZeppelin OwnableUpgradeable slot; transferOwnership (line 74) is onlyOwner and checks msg.sender, so the owner can name a new owner by a direct call, also after migrating. The owner can also upgrade (PermissionedToken _authorizeUpgrade, lines 76-78). withdrawToFundAdminOnly (line 198) lets an account holding the authority's System_FundAdmin role burn and pay out any holder's tokens without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check for an owner with code: _assertWithdrawSignature calls ecrecover directly and compares with owner() (lines 226-243); no OpenZeppelin SignatureChecker or Solady is used.
- Ruled out: a key that cannot sign today: owner() is 0x4e352aeb…ae17, an account without code with a nonce of 0, presumed live; it holds no role in the authority (getUserRoles is zero).
- Ruled out: a path closed for good: owner and underlying are set, 0.017 tokens are issued; per-holder permission comes from the authority's canCall, which lists no one without logs; the owner is presumed live and can also upgrade, so the path is not closed for good.
- Ruled out: a signature another party relies on later: the owner's Withdraw signature is checked in the same call that uses it.
- Ruled out: a second notice (PQ-19 step 3): the token's own ERC-20 permit (ERC20.sol line 124, raw ecrecover) is a holder's signed shortcut beside approve; it is a separate issue and not filed here.
- Ruled out: unused proxy: this proxy is initialized (owner set, name Hashnote Wrapped wstETH) and holds wstETH; the dossier lists no copies or dependents. Another Hashnote wrapped wstETH proxy (0x0c9b6b2b…1ac6) has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
