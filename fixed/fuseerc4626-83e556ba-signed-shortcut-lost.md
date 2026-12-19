---
id: fuseerc4626-83e556ba-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit by moving to real code; approve stays and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  name: FuseERC4626
  code: verified
  code_url: https://etherscan.io/address/0x83e556baea9b5fa5f131bc89a4c7282ca240b156#code
  copies: 6
  family: 561b304de192e4748f948f5fa536a2b6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly once their accounts take real code; an EIP-7702 delegation needs
  no change.
evidence_level: source
checks:
- id: ecdsa
  source: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  file: FuseERC4626.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-owner
  source: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  file: FuseERC4626.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the share owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  file: FuseERC4626.sol
  lines:
  - 124
  - 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit takes no modifier; its first guard is the signer's own deadline
  for:
  - what
- id: approve
  source: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  file: FuseERC4626.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: redeem
  source: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  file: FuseERC4626.sol
  lines:
  - 635
  - 640
  has: if (msg.sender != owner) {
  says: redeem by the holder itself needs no allowance and no signature
  for:
  - justification
- id: deposit-mint
  source: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  file: FuseERC4626.sol
  lines:
  - 591
  - 593
  has: _mint(receiver, shares);
  says: deposit takes the depositor's asset and mints shares to the receiver
  for:
  - what
- id: no1271
  bytecode: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - what
- id: no-pause
  selector: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: has-permit
  selector: '0x83e556baea9b5fa5f131bc89a4c7282ca240b156'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-83e556ba, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): FuseERC4626''s share permit checks ECDSA
    only against the named owner; approve does the same directly. Live: permit has no modifier and the vault no
    owner or pause. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (FuseERC4626.sol:116-160) has no modifier, recovers via ecrecover and requires owner (154); approve (68) and owner-called redeem/withdraw (620, 640) need no signature; no ERC-1271"
  claims: "981fdd6e0707e7d9f0ee7b141602fa0b665ecb7f7264329a8da788b9b84d9e65"
related: []
---

## What happens

This vault issues shares for deposits. Holders approve a spender by a direct call or by an ECDSA-signed permit, which is open at the block: no owner or pause guards it. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x83e556baea9b5fa5f131bc89a4c7282ca240b156#code) recovers the signer with ecrecover and requires it to be the owner; it never asks the account itself.
- [approve](https://etherscan.io/address/0x83e556baea9b5fa5f131bc89a4c7282ca240b156#code) sets the caller's allowance with no signature: the same act by a direct call.

## Reviewer notes

### Mechanism

permit (lines 116-160) checks the deadline (line 125), recovers the signer of the EIP-712 Permit digest with ecrecover (line 130), consumes nonces[owner] (line 143), requires the recovered address to be non-zero and equal to the owner argument (line 154) and sets the allowance (line 156). It has no modifier and is not overridden. approve (lines 68-74) sets the caller's allowance directly. The holder's shares leave by transfer, withdraw or redeem from its own account, none of which takes a signature. The vault has no owner, no pause and no initializer; asset, cToken and unitroller are immutables set in the constructor.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds no isValidSignature selector and the source has no call to one.
- Ruled out: a stored or replaceable signer: the recovered address is compared with the owner argument only (line 154).
- Ruled out: a proxy implementation not in use here: it has a constructor with immutables and no initializer, and the study's runner table names no proxy or delegate running it.
- Ruled out: a dormant or closed path: permit has no modifier, and the code has no owner() or paused().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
