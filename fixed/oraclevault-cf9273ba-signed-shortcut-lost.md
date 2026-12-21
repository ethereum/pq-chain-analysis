---
id: oraclevault-cf9273ba-signed-shortcut-lost
format: 2
title: Vault holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; approve and setOperator do the same act by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  name: OracleVault
  code: verified
  code_url: https://etherscan.io/address/0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb#code
  copies: 3
  family: 194d0ee4f476ab567631cb6ce182dda8
  upgradeable: 'no'
  admin: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders that move their accounts to real code to use approve and setOperator, as signed approvals
  stop working.
evidence_level: source
checks:
- id: permit-src
  source: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only the ECDSA signature of the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authop-src
  source: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 204
  - 209
  has: recoveredAddress != address(0) && recoveredAddress == controller
  says: authorizeOperator accepts only the ECDSA signature of the controller, then sets the operator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setop-src
  source: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 115
  - 126
  has: isOperator[msg.sender][operator] = approved;
  says: setOperator sets the caller's operator directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op-use
  source: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  file: src/vaults/multisig/phase1/BaseControlledAsyncRedeem.sol
  lines:
  - 403
  - 406
  has: owner == msg.sender || isOperator[owner][msg.sender]
  says: an operator may request a redeem for the holder
  for:
  - what
- id: unpause-src
  source: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  line: 98
  has: function unpause() external override onlyOwner {
  says: the owner can unpause the vault
  for:
  - evidence-3
- id: to-safe
  source: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  file: src/vaults/multisig/phase1/OracleVault.sol
  line: 64
  has: SafeTransferLib.safeTransfer(asset, safe, assets);
  says: deposited assets are sent on to the Safe
  for:
  - whose
- id: paused
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: paused()(bool)
  is: true
  says: the vault is paused at the block
  for:
  - evidence-2
  - evidence-3
  - what
- id: deposit-paused
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: deposit(uint256,address)(uint256)
  args:
  - 1
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Pausable/paused
  says: deposits are refused while paused
  for:
  - evidence-3
  - what
- id: permit-open
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: permit reaches the signer check while the vault is paused
  for:
  - what
- id: authop-open
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: authorizeOperator(address,address,bool,bytes32,uint256,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - true
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 99999999999
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  reverts_with: INVALID_SIGNER
  says: authorizeOperator reaches the signer check while the vault is paused
  for:
  - what
- id: approve-open
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve directly at the block
  for:
  - evidence-2
  - justification
  - what
- id: setop-open
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: setOperator(address,bool)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - true
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can name an operator directly at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: owner()(address)
  is: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
  says: the owner who can unpause
  for:
  - evidence-3
- id: owner-code
  code: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
  min: 758
  says: the owner has sent 758 transactions, so it is live
  for:
  - evidence-3
- id: supply
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: totalSupply()(uint256)
  is: 6164360009995064784
  says: 6.16 shares are outstanding
  for:
  - evidence-3
  - whose
- id: owner-shares
  call: '0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c3b135cd7dc6c673b358bef214843dab3464278'
  is: 0
  says: the owner holds none of the shares
  for:
  - whose
- id: safe-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4f32c2b0f43921f2696f9ad83440eaed916ada4'
  is: 6157316453682542703
  says: the vault's Safe holds 6.157 WETH of depositors' assets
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
- who: r-cf9273ba, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OracleVault (verified, solmate ERC20 and operators): permit and authorizeOperator accept only the
    holder''s ECDSA signature, no ERC-1271; approve and setOperator stay open to any caller even while deposits
    are paused (the live owner can unpause). 6.16e18 shares outstanding; their WETH sits in the vault''s Safe. PQ-19,
    INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OracleVault (verified, solmate ERC20 and operators): permit and authorizeOperator accept only the holder's ECDSA signature, no ERC-1271; approve and setOperator stay open to any caller even while d..."
  claims: "1a05a8d6efbaefc34f1d022461779435823d36a819e6e3f4108f534e7d31b755"
related: []
---

## What happens

Holders of this vault's shares can approve a spender or name an operator by ECDSA signature, or directly by approve and setOperator. Holders whose accounts take real code lose the signed way only; an EIP-7702 delegation still works. Deposits are paused; all four ways stay open.

## Evidence

- [permit and authorizeOperator](https://etherscan.io/address/0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb#code) accept only an ECDSA signature of the named holder; neither asks an account with code.
- [approve and setOperator](https://etherscan.io/address/0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb#code) set the same allowance and operator for the caller, and both answer while the vault is paused.
- The [vault](https://etherscan.io/address/0xcf9273ba04b875f94e4a9d8914bbd6b3c1f08edb#readContract) is paused for deposits; its owner, an account that still sends transactions, can unpause it. 6.16 shares are outstanding.

## Reviewer notes

### Mechanism

permit (solmate ERC20, lines 116-160) recovers the signer with ecrecover and requires it to equal the owner named in the call, then sets the allowance. authorizeOperator (BaseERC7540, lines 145-214) recovers the signer and requires it to equal the controller, then sets isOperator. Neither has an ERC-1271 branch. The direct paths are approve (ERC20, lines 68-74, allowance of msg.sender) and setOperator (BaseERC7540, lines 115-126, isOperator of msg.sender). Operators may requestRedeem, withdraw, redeem and cancel for the holder (BaseControlledAsyncRedeem, lines 403-406 and others). No file of the source overrides approve, permit, setOperator or authorizeOperator, so these are the ones that run. None of the four has a pause guard; only deposit and mint have whenNotPaused. At block 26,438,999 paused() is true and deposit reverts with Pausable/paused; unpause is onlyOwner and the owner is an EOA with nonce 758. Calls at the block: permit and authorizeOperator with a valid deadline and a bogus signature reach the signer check (INVALID_SIGNER); approve and setOperator return true. Deposited assets go to the Safe (afterDeposit), which holds 6.157 WETH; the vault itself holds nothing; 6.16e18 shares are outstanding, none held by the owner or the Safe. Activity over the last 90 days was not read (no log scan).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit (ERC20.sol 116-160) and authorizeOperator (BaseERC7540.sol 145-214) have none.
- Ruled out: a closed signed path: neither function has a pause guard, and both reach the signer check at the block while deposits are paused.
- Ruled out: a lost direct path: approve and setOperator return true at the block from an arbitrary caller.
- Ruled out: an unused address: shares are outstanding (totalSupply 6.16e18) and its Safe holds 6.157 WETH.
- Ruled out: a project name: the only @author line names a person (RedVeil), not a team; the explorer label is a lead only, so project is left empty.
- Ruled out: a rated issue: no fixed gas amount for the recovery; a holder must migrate before anything breaks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
