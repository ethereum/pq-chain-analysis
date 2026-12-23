---
id: contract-aeb04eb8-rotate-signer-before-migrating
format: 2
title: A paymaster's owner must replace a signer before its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an allowed signer moves to real code; the live owner can allow another signer with
  one call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  name: CheckoutPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bd170ca224807ebbc2085d738e7a83451c69038'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Allow a new signer with setSigners, and drop the old one, before any allowed signer moves its account to
  real code.
evidence_level: bytecode
checks:
- id: validate
  selector: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the ERC-4337 v0.6 paymaster validation function is in the code
  for:
  - what
- id: entrypoint
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the paymaster serves the EntryPoint v0.6
  for:
  - what
- id: allow
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 5b6001600160a01b03831660009081526005602052604090205460ff1661108d576040516324293799
  says: validation reverts unless the named signer is set in the slot-5 allowlist
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 876001600160a01b0316816001600160a01b031614611212576040516367d26bc9
  says: the recovered address must equal the named signer, else validation reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 60008181526005602052604090819020805488151560ff19909116179055
  says: setSigners writes the allowed flag of each address in the slot-5 allowlist
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsel
  selector: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: setSigners(address[],bool)
  says: setSigners is in the code
  for:
  - action
- id: owner
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: owner()(address)
  is: '0x1bD170Ca224807EBbC2085D738e7A83451c69038'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x1bd170ca224807ebbc2085d738e7a83451c69038'
  is: 135
  says: the owner is a live account that has sent 135 transactions
  for:
  - justification
  - what
- id: setowner
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: setSigners(address[],bool)()
  args:
  - - '0x0000000000000000000000000000000000000002'
  - true
  from: '0x1bd170ca224807ebbc2085d738e7a83451c69038'
  is: ''
  says: the owner can change the signer allowlist with one call
  for:
  - action
  - justification
- id: setother
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: setSigners(address[],bool)()
  args:
  - - '0x0000000000000000000000000000000000000002'
  - true
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - evidence-1
- id: no1271
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no1271old
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - what
- id: deposit
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: getDeposit()(uint256)
  is: '65611489969512'
  says: the EntryPoint deposit is 65,611,489,969,512 wei
  for:
  - whose
- id: withdraw
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x1bd170ca224807ebbc2085d738e7a83451c69038'
  - '65611489969512'
  from: '0x1bd170ca224807ebbc2085d738e7a83451c69038'
  is: ''
  says: the owner withdraws the whole deposit without a signature
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched; a 7702 delegation still
    recovers
  for:
  - what
- id: nosig-validates
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  data: '0xf465c77e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014aeb04eb8574cb29e2d7f94fc24feafb5469fdabf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000'
  says: validatePaymasterUserOp accepts a paymasterAndData of just the paymaster address, with no signature (context
    0x01)
  for:
  - what
- id: len-branch
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 6014811115610fa45780607114610ec057
  says: paymasterAndData longer than 20 bytes must be 113 bytes (signed mode); 20 bytes or less skips the signature
    branch
  for:
  - what
- id: activate-sets
  bytecode: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  has: 6003805460ff19166002179055
  says: activateAndCall sets the active flag (slot 3 = 2) before it makes its call, which postOp of an unsigned
    operation requires
  for:
  - what
- id: activate-operator
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: activateAndCall(address,bytes)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xede71dcc0000000000000000000000000000000000000000000000000000000000000001'
  says: activateAndCall is gated by an operator allowlist (OperatorNotAllowed), a msg.sender check, not a signature
  for:
  - what
- id: setops-owner
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: setOperators(address[],bool)()
  args:
  - - '0x0000000000000000000000000000000000000002'
  - true
  from: '0x1bd170ca224807ebbc2085d738e7a83451c69038'
  is: ''
  says: the owner can allow an operator with one call
  for:
  - notes
- id: setops-other
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: setOperators(address[],bool)()
  args:
  - - '0x0000000000000000000000000000000000000002'
  - true
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner sets operators
  for:
  - notes
- id: signer-allowed
  call: '0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf'
  fn: isSignerAllowed(address)(bool)
  args:
  - '0x903aafc52e40f3bfe9bd06e3041c9d373395da43'
  is: true
  says: 0x903aafc5 is an allowed signer at the block, so the signed path is live
  for:
  - what
  - notes
- id: signer-code
  code: '0x903aafc52e40f3bfe9bd06e3041c9d373395da43'
  is: empty
  says: the allowed signer's account has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aeb04eb8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the paymaster does not sponsor only signed operations; it has an unsigned operator mode
    (20-byte paymasterAndData, paid in postOp when an owner-allowed operator calls activateAndCall). The card should
    say so, and that this mode, a msg.sender check, keeps working if a signer migrates.; key-state: whether any
    signer is in the allowlist at the block is not established; if none, the card must state the signed path is
    dormant until the owner allows one. (the card was edited after this answer)'
- who: reader-178, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified ERC-4337 v0.6 paymaster: its signed mode sponsors an operation only when ECDSA recovers
    an allowlisted signer, which the live owner replaces with setSigners by a direct, owner-only call. PQ-17 INFORMATIONAL,
    covered, so no unfixed. Corrections by the reader: on the refuter''s objection, What happens names the unsigned
    mode an owner-allowed operator activates (activateAndCall, a msg.sender gate); the author''s no-vouch is dropped,
    and after the verify_card rejection the Mechanism sentence saying the signer cannot vouch is removed (EntryPoint
    v0.6 takes handleOps from callers with code). Whether any signer is allowlisted at the block stays an open question.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slot-5 signer allowlist, ECDSA compare, no 1271, owner-only setSigners from a live owner (setowner, setother, ownernonce) and owner withdrawTo of its own deposit are checked: a plain setter rotates the key"
  claims: "d71f04a65409ac486d0e573d1c1363d0bb0af1090ef55585b8d6e7eba90d8a9f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlisted-signer ECDSA check, no 1271, owner-only setSigners by a live owner (allow, compare, setowner, setother, ownernonce); signed path live: 0x903aafc5 allowed, no code"
  claims: "7a1dccea6b66d61e50b76281100e06e77dd7781ed2664c42eb39c27440948200"
related: []
---

## What happens

This paymaster pays for signed user operations only when an ECDSA signature recovers an allowlisted signer; an unsigned mode pays when an owner-allowed operator activates it. A signer whose account takes real code stops counting, and the live owner can allow another signer with one call first.

## Evidence

- The [deployed code](https://etherscan.io/address/0xaeb04eb8574cb29e2d7f94fc24feafb5469fdabf#code) recovers the signature with ECDSA, requires an allowlisted signer, and lets only the owner change the list.

## Reviewer notes

### Mechanism

Source verified on Routescan only (none on Etherscan or Sourcify); read from the disassembly. validatePaymasterUserOp (0xf465c77e), callable by the EntryPoint v0.6 0x5ff1...2789 (entryPoint()), takes a signer address, an expiry and a 65-byte signature from paymasterAndData. It reverts when the expiry has passed (0xcd21db4f), when the named signer is not set in the slot-5 mapping (0x24293799), and when the ECDSA recovery (precompile 0x01 with all gas, at byte 0x1525) differs from the named signer (0xcfa4d792); a used-hash mapping (slot 6) blocks replays. setSigners(address[],bool) (0x135aa6fd) writes the slot-5 mapping behind the Ownable check; the owner 0x1bd1...9038 is an account with no code and nonce 135, and a simulated setSigners from it succeeds. The EntryPoint deposit, 65,611,489,969,512 wei, is the operator's: owner-only withdrawTo moves it without a signature (simulated). The paymaster is not staked at the EntryPoint (getDepositInfo). At the block 0x903aafc5... is an allowed signer (isSignerAllowed; a SignerSet event in block 19,221,423 allowed it) and its account has no code, so the signed path is live.

### Checks

- Name: Routescan holds verified source for this address as CheckoutPaymaster; Etherscan and Sourcify have none.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL at byte 0x1525).
- Ruled out: locked funds: the address holds no ETH, and the owner withdraws the whole EntryPoint deposit by a direct call (simulated).
- Ruled out: a lost owner: owner() is an account with no code and nonce 135.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #4206: named from the Routescan source; the open question on allowed signers answered from the node (0x903aafc5 allowed, no code).
