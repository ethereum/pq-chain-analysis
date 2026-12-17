---
id: asyncvault-cdc51f2b-signed-shortcut-lost
format: 2
title: Amphor WETH vault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  name: AsyncVault
  project: amphor
  code: verified
  code_url: https://etherscan.io/address/0x726959e56cfcd953adecfa6512fce88b31928239#code
  proxy_of: '0x726959e56cfcd953adecfa6512fce88b31928239'
  copies: 1
  upgradeable: 'yes'
  admin: '0x91adca9c8e0358896e10ff4e42df3ae5f108dcaf'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts will take real code to approve spenders with a direct approve call instead
  of permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x726959e56cfcd953adecfa6512fce88b31928239'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: inherits
  source: '0x726959e56cfcd953adecfa6512fce88b31928239'
  file: src/SyncVault.sol
  line: 85
  has: ERC20PermitUpgradeable,
  says: the vault's share token inherits the permit function
  for:
  - evidence-1
  - what
- id: approve
  source: '0x726959e56cfcd953adecfa6512fce88b31928239'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the same allowance from the holder's own call, with no signature
  for:
  - action
  - justification
  - what
- id: spend
  source: '0x726959e56cfcd953adecfa6512fce88b31928239'
  file: src/AsyncVault.sol
  lines:
  - 598
  - 599
  has: _spendAllowance(owner, _msgSender(), shares);
  says: a redeem request made for a holder spends the allowance, however it was set
  for:
  - action
- id: name
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: name()(string)
  is: Amphor Yield Aggregator (WETH)
  says: the vault names itself Amphor Yield Aggregator (WETH)
  for:
  - project
  - what
- id: asset
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: asset()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the vault's asset is WETH
  for:
  - evidence-2
- id: closed
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: vaultIsOpen()(bool)
  is: false
  says: the vault is closed at the block
  for:
  - evidence-2
  - what
- id: not-paused
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: saved
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: lastSavedBalance()(uint256)
  is: 9383276502902863570
  says: the vault counts 9.38 WETH sent out at closing
  for:
  - evidence-2
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  is: 0
  says: the vault itself holds no WETH
  for:
  - evidence-2
- id: owner
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: owner()(address)
  is: '0x32b0acfbb18c270491cdd124eb104a8d25a182ca'
  says: the vault's owner
  for:
  - notes
- id: owner-shares
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32b0acfbb18c270491cdd124eb104a8d25a182ca'
  is: 1
  says: the owner holds 1 wei of shares
  for:
  - whose
- id: treasury
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: treasury()(address)
  is: '0x8e274de63000e19535b943184c60faf2c1825e6b'
  says: the vault's treasury
  for:
  - whose
- id: treasury-shares
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e274de63000e19535b943184c60faf2c1825e6b'
  is: 1
  says: the treasury holds 1 wei of shares
  for:
  - whose
- id: supply
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: totalSupply()(uint256)
  is: 10508402583693952382
  says: 10.5e18 shares exist, nearly all held by others than the owner and treasury
  for:
  - evidence-2
  - whose
- id: settle-sets
  source: '0x726959e56cfcd953adecfa6512fce88b31928239'
  file: src/AsyncVault.sol
  line: 1052
  has: lastSavedBalance = settleValues.lastSavedBalance;
  says: each settle rewrites lastSavedBalance from the balance the owner reports
  for:
  - evidence-2
- id: silo
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: claimableSilo()(address)
  is: '0x06ecfaade8fcb8c1bc58cb05104604282f8a8144'
  says: the vault's claimable silo
  for:
  - evidence-2
  - whose
- id: silo-shares
  call: '0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06ecfaade8fcb8c1bc58cb05104604282f8a8144'
  is: 8323579074705361200
  says: the claimable silo holds 8.32e18 of the shares, owed to depositors
  for:
  - evidence-2
  - whose
- id: claim-from-silo
  source: '0x726959e56cfcd953adecfa6512fce88b31928239'
  file: src/AsyncVault.sol
  line: 935
  has: _update(address(claimableSilo), receiver, shares);
  says: claimDeposit pays depositors their shares out of the claimable silo
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cdc51f2b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Amphor Yield Aggregator (WETH) beacon proxy running AsyncVault 0x726959e5: share permit
    ECDSA-only, approve open; closed, not paused; whose users (claimable silo holds 8.32 of 10.51 shares). PQ-19
    INFORMATIONAL. Corrected after refutation: the 9.38 WETH is only the owner-set lastSavedBalance, not WETH shown
    with the owner; whose rests on the silo balance. A second refuter agrees with the corrected card.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: asyncvault-cdc51f2b: share permit ECDSA-only, approve open; whose users from the claimable silo share balance; every check holds at the block"
  claims: "50ab8b7f9d68e38bd47961c050e09b5a11a47acf4f105026e928fe48c56afa1e"
related: []
---

## What happens

This Amphor WETH vault's share token takes ECDSA permits: a holder signs an approval and anyone can submit it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and direct approve still works. The vault is closed and not paused.

## Evidence

- [permit](https://etherscan.io/address/0x726959e56cfcd953adecfa6512fce88b31928239#code) recovers the signer with ECDSA and requires it to equal the share holder.
- [The vault](https://etherscan.io/address/0xcdc51f2b0e5f0906f2fd5f557de49d99c34df54e#readProxyContract) holds no WETH; it reports 9.38 WETH that the owner sets at each settle. Its claim silo holds 8.32 of 10.51 shares.

## Reviewer notes

### Mechanism

The address is a beacon proxy; its beacon returns implementation AsyncVault 0x726959e5. SyncVault inherits ERC20PermitUpgradeable, whose permit (lines 58-71) checks the deadline, hashes the struct with the holder's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve. No pause flag gates permit: ERC20Pausable gates only _update. approve (ERC20Upgradeable lines 155-158) sets the same allowance from the holder's own call, and requestRedeem spends that allowance when called by another address (AsyncVault lines 598-599). At the block the vault is closed (vaultIsOpen false), not paused, epoch 51; lastSavedBalance (9.38 WETH) is the figure the owner reports at each settle (AsyncVault line 1052), not WETH shown to sit anywhere; the vault holds no WETH itself. The claimable silo holds 8.32e18 of 10.51e18 shares, which claimDeposit pays to depositors; the owner and the treasury each hold 1 wei.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code in permit: none (ERC20PermitUpgradeable lines 58-71).
- Ruled out: depositWithPermit and requestDepositWithPermit call permit on the asset (WETH), not on this vault; WETH's own code decides that path, and no recovery happens here.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the precompile through Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a pause blocking permit: paused() is false, and the pause gates only transfers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
