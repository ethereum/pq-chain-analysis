---
id: contract-316bde15-7702-own-key-only
format: 2
title: This account's own key stops counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder moves this account to real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0x316bde155acd07609872a56bc32ccfb0b13201fa'
  code: verified
  code_url: https://etherscan.io/address/0x63c0c19a282a1b52b07dd5a65b58948a07dae32b#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x316bde155acd07609872a56bc32ccfb0b13201fa'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the account's code is an EIP-7702 delegation to the stateless delegator logic
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702StatelessDeleGator.sol
  line: 21
  has: string public constant NAME = "EIP7702StatelessDeleGator";
  says: the delegate names itself EIP7702StatelessDeleGator
  for:
  - what
- id: own
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702StatelessDeleGator.sol
  line: 55
  has: if (ECDSA.recover(_hash, _signature) == address(this)) return ERC1271Lib.EIP1271_MAGIC_VALUE;
  says: a signature counts only if it recovers to the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702DeleGatorCore.sol
  line: 320
  has: return _isValidSignature(_hash, _signature);
  says: ERC-1271 isValidSignature uses the same own-key check
  for:
  - evidence-1
  - what
- id: userop
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702DeleGatorCore.sol
  line: 542
  has: bytes4 result_ = _isValidSignature(_userOpHash, _userOp.signature);
  says: user operations are validated by the same own-key check
  for:
  - evidence-1
  - what
- id: selfcall
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702DeleGatorCore.sol
  line: 125
  has: if (msg.sender != address(entryPoint) && msg.sender != address(this)) revert NotEntryPointOrSelf();
  says: only the EntryPoint or the account itself passes the onlyEntryPointOrSelf guard
  for:
  - what
- id: execself
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702DeleGatorCore.sol
  line: 197
  has: function execute(Execution calldata _execution) external payable onlyEntryPointOrSelf {
  says: execute requires the EntryPoint or the account itself as caller
  for:
  - what
- id: execfrom
  source: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  file: src/EIP7702/EIP7702DeleGatorCore.sol
  line: 248
  has: onlyDelegationManager
  says: executeFromExecutor requires the DelegationManager as caller
  for:
  - what
- id: dm
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  line: 176
  has: bytes32 result_ = IERC1271(delegation_.delegator).isValidSignature(typedDataHash_, delegation_.signature);
  says: the DelegationManager checks a delegator with code through its isValidSignature
  for:
  - what
- id: nonce
  nonce: '0x316bde155acd07609872a56bc32ccfb0b13201fa'
  is: 1824
  says: the account's nonce is 1,824
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x316bde155acd07609872a56bc32ccfb0b13201fa'
  is: '0'
  says: the account holds 0 ETH
  for:
  - notes
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x316bde155acd07609872a56bc32ccfb0b13201fa'
  is: '1'
  says: the account holds 1 wei of stETH
  for:
  - evidence-2
  - what
- id: reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0x316bde155acd07609872a56bc32ccfb0b13201fa'
  is: '39436428598808'
  says: the account holds 39,436,428,598,808 wei of rETH
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code, and still recovers one with a 7702 delegation indicator
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with deployed code cannot send transactions
  for:
  - what
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-7702.md
  says: the key holder can change the account's delegation with a new authorization
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-316bde15, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''has sent 1,824 transactions'' is the account''s nonce, which also counts applied
    EIP-7702 authorizations (at least one, since its code is a delegation); the card should say ''has nonce 1,824''.;
    impact: the account holds 39,436,428,598,808 wei rETH (about $0.07) and 1 wei stETH, so under PQ-20 (''funds-locked
    when the account holds value'') impact should be funds-locked, not liveness; value.usd rounds to $0 but the
    checked balances are nonzero, and the card may say what it holds would loc (the card was edited after this answer)'
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Verified-source EIP-7702 account (delegation to EIP7702StatelessDeleGator 0x63c0c19a): _isValidSignature
    (line 55) accepts only ECDSA.recover == address(this), used by ERC-1271 (Core line 320) and validateUserOp (Core
    line 542); execute gated to EntryPoint or self (line 125) and executeFromExecutor via DelegationManager isValidSignature
    (line 176). PQ-20 migration notice, INFORMATIONAL. Corrected per refuter: impact funds-locked (holds 1 wei stETH
    and 39,436,428,598,808 wei rETH; value.usd rounds to $0), What happens says what it holds locks, evidence-2
    and nonce check now say nonce 1,824 (an applied authorization also raises the nonce). Fix: keep the delegation
    or move to logic with another key. Refuter disagreed on those two points; resolved in the corrected card.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-20 own-key check confirmed: _isValidSignature compares ECDSA.recover to address(this); guarded paths and EIP-3607 lock the account once it takes real code; all cited source and state checks match."
  claims: "cf8cc47a6a2f65ea23071613b1c4609c8d6f9703e87a5bc0bc1550cb7dc5afde"
related: []
---

## What happens

This account's code is an EIP-7702 delegation to the EIP7702StatelessDeleGator logic, which keeps working. Its signature checks accept only a signature that recovers to the account itself. With real code its key stops counting, it cannot send transactions, and what it holds locks.

## Evidence

- [The account logic](https://etherscan.io/address/0x63c0c19a282a1b52b07dd5a65b58948a07dae32b#code) accepts a signature only if it recovers to the account itself, for ERC-1271 and user operations.
- [This account](https://etherscan.io/address/0x316bde155acd07609872a56bc32ccfb0b13201fa) delegates to that logic, has nonce 1,824, and holds 1 wei stETH and 39,436,428,598,808 wei rETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 delegation indicator to EIP7702StatelessDeleGator at 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b (11,185 bytes, verified). The signature checks go through _isValidSignature (EIP7702StatelessDeleGator.sol line 55), which returns the ERC-1271 magic value only when ECDSA.recover(_hash, _signature) == address(this). isValidSignature (EIP7702DeleGatorCore.sol line 320) and validateUserOp via _validateUserOpSignature (line 542) both call it. execute, redeemDelegations, withdrawDeposit and the delegation toggles are onlyEntryPointOrSelf (lines 125, 180, 197, 208, 376, 384, 393); executeFromExecutor is onlyDelegationManager (line 248), and the DelegationManager checks a delegator with code through its isValidSignature (DelegationManager.sol line 176), which reaches the same comparison. OZ ECDSA.recover calls ecrecover (ECDSA.sol line 142) and reverts ECDSAInvalidSignature when it returns the zero address (lines 143-144, 166-167). Under EIP-8151 an EIP-7702 delegation still recovers; with real code ecrecover returns nothing for the account, the checks revert, and EIP-3607 stops it sending transactions.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: No stored key or ERC-1271 path for another signer: _isValidSignature compares ECDSA.recover with address(this) only (EIP7702StatelessDeleGator.sol line 55); the delegate stores no owner or key.
- Ruled out: No direct path: execute, redeemDelegations, withdrawDeposit, disableDelegation and enableDelegation are onlyEntryPointOrSelf (EIP7702DeleGatorCore.sol lines 125, 180, 197, 208, 376, 384, 393); a self-call needs a transaction from the account, which EIP-3607 forbids once it has real code.
- Ruled out: executeFromExecutor is onlyDelegationManager (EIP7702DeleGatorCore.sol line 248); the DelegationManager checks a delegator with code through isValidSignature (DelegationManager.sol line 176), which comes back to the same own-key check.
- Ruled out: No fixed gas: the recovery uses ECDSA.recover, which forwards all gas to the ecrecover precompile; this row is not a fixed-gas finding.
- Ruled out: In use: nonce 1,824 at the block; the account's 23-byte code is the delegation, not an unused implementation.
- Ruled out: Holdings: 0 ETH, 1 wei of stETH and 39,436,428,598,808 wei of rETH at the block, worth $0 (value.usd 0); no claim that the account holds nothing.
- Ruled out: No replay: the dossier's scan has no replays for this code; the checks are source and state reads at the block.
- Ruled out: Other accounts delegating to the same logic are their own rows; the dossier lists no copies for this row.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
