---
id: aidollaralphausbd-34713d21-signed-shortcut-lost
format: 2
title: AIDaUSBD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  name: AIDollarAlphaUSBD
  code: verified
  code_url: https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code
  copies: 7
  family: 75e6eda9b3481e5343296aa2dbe95ed4
  upgradeable: 'no'
  admin: '0xf3262049e2caa969696eec379eb4293e6595fdd3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve entry point
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 44
  - 67
  has: function permit(
  says: permit is defined here, and this is its whole body
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 53
  has: if (block.timestamp > deadline) {
  says: 'guard: the deadline is the caller''s own argument, set ahead by the holder'
  for:
  - what
- id: nonce
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/utils/Nonces.sol
  line: 33
  has: return _nonces[owner]++;
  says: 'guard: a per-holder counter that a fresh signature meets'
  for:
  - what
- id: recover
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: 'guard: the recovered address must be the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: permit's last state change sets the holder's own allowance
  for:
  - what
- id: approve-body
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own-validator
  selector: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: isValidateSignature(bytes32,bytes)
  says: the code's own signature check is a different, non-standard function
  for:
  - notes
- id: validator-view
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: contracts/pre-vaults/BaseAIDollarAlpha.sol
  lines:
  - 117
  - 122
  has: function isValidateSignature(bytes32 hash, bytes memory signature) public view returns (bytes4)
  says: isValidateSignature is a view that answers for a manager's signature
  for:
  - notes
- id: supply
  call: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault has issued no shares
  for:
  - evidence-3
  - what
- id: withdraw-off
  call: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: withdrawEnabled()(bool)
  is: false
  says: withdrawals are switched off at the block
  for:
  - evidence-3
  - what
- id: withdraw-guard
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: contracts/pre-vaults/BaseAIDollarAlpha.sol
  line: 103
  has: require(withdrawEnabled, "Withdraw is disabled");
  says: withdraw and redeem revert while the switch is off
  for:
  - evidence-3
  - what
- id: toggle
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: contracts/pre-vaults/BaseAIDollarAlpha.sol
  lines:
  - 46
  - 49
  has: function toggleWithdraw() external onlyRole(DEFAULT_ADMIN_ROLE)
  says: toggleWithdraw flips the switch, and only the admin role can call it
  for:
  - evidence-3
  - what
- id: admin
  call: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xf3262049e2caa969696eec379eb4293e6595fdd3'
  says: the admin role is held by one address
  for:
  - admin
  - evidence-3
- id: admin-code
  code: '0xf3262049e2caa969696eec379eb4293e6595fdd3'
  is: contract
  bytes: 171
  says: the admin role holder is a contract
  for:
  - admin
- id: admin-version
  call: '0xf3262049e2caa969696eec379eb4293e6595fdd3'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin contract is Safe 1.4.1
  for:
  - notes
- id: admin-threshold
  call: '0xf3262049e2caa969696eec379eb4293e6595fdd3'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs two owners to act
  for:
  - notes
- id: asset
  call: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: asset()(address)
  is: '0x6bede1c6009a78c222d9bdb7974bb67847fdb68c'
  says: the vault's asset is the USBD token
  for:
  - what
- id: asset-symbol
  call: '0x6bede1c6009a78c222d9bdb7974bb67847fdb68c'
  fn: symbol()(string)
  is: USBD
  says: the asset's symbol is USBD
  for:
  - what
- id: deposit
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: contracts/pre-vaults/BaseAIDollarAlpha.sol
  lines:
  - 87
  - 92
  has: function deposit(uint256 assets, address receiver) public virtual override nonReentrant returns (uint256)
  says: deposit takes the asset and mints shares
  for:
  - what
- id: deposit-transfer
  source: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC4626.sol
  lines:
  - 243
  - 255
  has: SafeERC20.safeTransferFrom(_asset, caller, address(this), assets);
  says: a deposit pulls the asset in and mints shares to the receiver
  for:
  - what
- id: usbd-balance
  call: '0x6bede1c6009a78c222d9bdb7974bb67847fdb68c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  is: 0
  says: the vault holds no USBD
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  is: 0
  says: the vault holds no ETH
  for:
  - notes
- id: cap
  call: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: maxDepositLimit()(uint256)
  is: 100000000000000000000000000
  says: the deposit cap is set and leaves room
  for:
  - notes
- id: total-deposit
  call: '0x34713d215b51325188fe1e4d4128be6e8aaa87ce'
  fn: totalDeposit()(uint256)
  is: 0
  says: nothing has been deposited
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34713d21, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AIDollarAlphaUSBD''s permit recovers with ecrecover and compares with the holder named in the
    call, with no ERC-1271 dispatch (its own isValidateSignature is a manager-only view), beside a direct approve
    that stays open. A holder loses only the signed way, and only by moving its own account to real code: re-rated
    LOW to INFORMATIONAL (migration notice, PQ-19). Live at the block (a fresh permit succeeds; no pause, role or
    switch on the path). This address holds no USBD and no ETH; the six other copies are their own rows. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA against the named holder (ERC20Permit 44-67), a fresh permit succeeds at the block, approve stays open, no 1271 dispatch; the admin Safe can toggle withdrawals but not permit"
  claims: "23e2285b84a3e2ed4247655d9c5ee63175a83f18da1897e9cf80db8367f2483a"
- who: "skylenet:01a2621c-7cd6, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol 44-67) recovers with ECDSA and reverts unless the result is the holder; approve sets the caller's allowance unsigned; the permit path never asks the holder's account. The global no-1271 claim is gone: the code carries OZ 5.6's SignatureChecker elsewhere"
  claims: "ca324cb939b01245481e984d15a61096d6d32bd8d3033595f71bda89a663ebdd"
related: []
---

## What happens

This vault takes USBD and issues AIDaUSBD shares. A holder approves a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. The permit path is live; no shares exist and withdrawals are off.

## Evidence

- [permit](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) recovers the signer with ECDSA and requires it to equal the holder (ERC20Permit.sol:44-67); the permit path never asks the holder's account.
- [approve](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) sets the caller's own allowance without a signature.
- [The vault](https://etherscan.io/address/0x34713d215b51325188fe1e4d4128be6e8aaa87ce#code) has issued no shares and its withdrawals are switched off; the admin's toggleWithdraw can switch them back on.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 44) is the vault's EIP-2612 entry point. Its guards are the deadline (line 53, the caller's own argument), the holder's nonce (_useNonce, line 57; Nonces.sol line 33) and the signature (ECDSA.recover at line 61, and the recovered address must equal owner at line 62). Its last state changes are the nonce increment and _approve(owner, spender, value) at line 66. No pause, role or stored switch stands on the path, so it is live at block 26,438,999. approve (ERC20.sol, line 132) sets _msgSender()'s own allowance (line 134) with no signature. The runtime code has no ERC-1271 entry point; the contract's own isValidateSignature (BaseAIDollarAlpha.sol, line 117) is a view that reports whether a MANAGER_ROLE holder signed a hash, and permit never calls it. Under EIP-8151 the precompile returns nothing for an account with real code, ECDSA.tryRecover returns address(0) (ECDSA.sol line 144) and recover reverts (line 166), so permit stops for that holder; a 7702 delegation still recovers. At the block the vault has issued no shares (totalSupply 0), holds no USBD and no ETH, has nothing deposited and its deposit cap unspent (maxDepositLimit 1e26, totalDeposit 0); withdrawals are off and toggleWithdraw (line 46, onlyRole(DEFAULT_ADMIN_ROLE)) can switch them back on. That role is held by 0xf3262049e2caa969696eec379eb4293e6595fdd3, a Safe 1.4.1 with threshold 2, so the vault is dormant in use, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code test for holders with real code: the code dispatches no isValidSignature selector, and permit never asks the holder's account.
- Ruled out: the other recovery in the source: isValidateSignature is a view answering whether a MANAGER_ROLE holder signed a hash; permit never calls it.
- Ruled out: a rated signature another party re-checks: permit's signature is checked in the same call that sets the allowance.
- Ruled out: a shut signed path: permit has no pause, role or stored switch; its guards are the deadline, the nonce and the signature.
- Ruled out: a direct call that does not exist: approve is in the runtime code and sets the caller's own allowance.
- Ruled out: a vault path that needs a signature: deposit, mint, withdraw and redeem are called directly; permit only sets the share allowance.
- Ruled out: an unused copy: totalSupply here is 0 and the dossier's 90-day read shows no call; the six other addresses that run this code are their own rows.
- Ruled out: a gas amount fixed in the code: ECDSA.recover forwards all gas to the ecrecover precompile, so this is not a fixed-gas card.
- Ruled out: a replay to cite: the code family has no replay in the dossier and the 90-day read shows no call here; the card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
