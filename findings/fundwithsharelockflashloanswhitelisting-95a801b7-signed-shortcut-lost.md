---
id: fundwithsharelockflashloanswhitelisting-95a801b7-signed-shortcut-lost
format: 2
title: Swaap USDC Fund share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder whose account takes real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  name: FundWithShareLockFlashLoansWhitelisting
  project: swaap
  code: verified
  code_url: https://etherscan.io/address/0x95a801b7f33fdd6e2333df18876677e5510559d7#code
  copies: 1
  admin: '0xd6ff6abb93ef058a474769f0d05c7fef440920f8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly instead of signing permits once their accounts move to real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: supply
  call: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: one share (18 decimals) is outstanding
  for:
  - what
- id: shutdown
  call: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  fn: isShutdown()(bool)
  is: 'false'
  says: the fund is not shut down
  for:
  - notes
- id: team
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/Fund.sol
  line: 44
  has: '@title Swaap Fund'
  says: the verified source names the contract a Swaap Fund
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95a801b7-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The Swaap USDC Fund 0x95a801b7''s share token keeps solmate''s permit,
    which accepts only an ECDSA signature equal to the holder (ERC20.sol lines 130 and 154) with no ERC-1271 and
    no override in src/, while approve works directly (lines 68-69): a holder whose account takes real code loses
    permit only, PQ-19, INFORMATIONAL. One share is outstanding and the fund is not shut down; whose is empty. This
    row was added in this lane as the fund''s second issue. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (solmate ERC20.sol:130,154), approve (68-69) needs no signature, no override in src/; name() reads Swaap USDC Fund"
  claims: "e1632211d0302e683c28fab2d9583b0ac0b3f87c87c8e75befdcb26f7249a497"
related: []
---

## What happens

This fund's share token lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. One share is outstanding at this block.

## Evidence

- The [verified source](https://etherscan.io/address/0x95a801b7f33fdd6e2333df18876677e5510559d7#code) recovers the permit signature with ecrecover and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

The fund (Fund is ERC4626 is solmate ERC20) inherits solmate's EIP-2612 permit unchanged (ERC20.sol lines 116-160): it recovers the EIP-712 Permit digest with ecrecover (line 130), requires the result to be non-zero and equal to owner (line 154), and sets allowance[owner][spender] (line 156). No contract in the fund's source overrides permit or approve; FundWithShareLockPeriod overrides only transfer and transferFrom. approve (line 68-69) sets the caller's allowance with no signature, so a holder whose account takes real code keeps the same act by a direct call. The allowance also lets a spender redeem or withdraw for the holder (Fund.sol _exit, lines 752-756).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses ecrecover only and has no isValidSignature call (ERC20.sol lines 116-160).
- Ruled out: the fund shut down: isShutdown() is false at the block.
- Ruled out: a breakage with nobody migrating: permit forwards all gas to the precompile, so no fixed gas amount is involved.
- Ruled out: the whitelist signature check of this fund is a separate notice (rotate-signer-before-migrating), filed on its own card.
- Ruled out: who holds the one outstanding share: the constructor mints the initial deposit to the deployer (Fund.sol line 645); the owner Safe, the fund itself, the automation address and the fees manager hold none. Finding the deployer needs logs, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
