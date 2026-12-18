---
id: rebasingstakedobol-1932e815-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still grants the same allowance by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  name: RebasingStakedObol
  code: verified
  code_url: https://etherscan.io/address/0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea#code
  copies: 1
  admin: '0x7e90e03654732abedf89faf87f05bcd03aceefdc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell holders to call approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/src/GovLst.sol
  line: 584
  has: address _recoveredAddress = ecrecover(_hash, _v, _r, _s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/src/GovLst.sol
  line: 586
  has: if (_recoveredAddress == address(0) || _recoveredAddress != _owner) {
  says: permit reverts unless the recovered address is the owner named in the call; no ERC-1271 branch follows
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/src/GovLst.sol
  line: 571
  has: if (block.timestamp > _deadline) {
  says: permit's first guard is the signer's own deadline
  for:
  - what
- id: permit-nonce
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/src/GovLst.sol
  line: 579
  has: _useNonce(_owner)
  says: permit's other guard is the owner's next nonce
  for:
  - what
- id: approve
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/src/GovLst.sol
  line: 553
  has: allowance[msg.sender][_spender] = _amount;
  says: approve grants the same allowance by a direct call from the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stake
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/src/GovLst.sol
  lines:
  - 515
  - 519
  has: STAKE_TOKEN.safeTransferFrom(msg.sender, address(this), _amount);
  says: 'the contract is a staking token: stake takes the stake token and mints the holder''s balance'
  for:
  - what
- id: onbehalf-check
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/src/extensions/GovLstOnBehalf.sol
  line: 122
  has: if (!SignatureChecker.isValidSignatureNow(_account, _hash, _signature)) {
  says: the signed stake, unstake and deposit calls check the signature through SignatureChecker
  for:
  - evidence-2
- id: sigchecker-order
  source: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  file: lib/stGOV/lib/staker/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 23
  - 26
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: SignatureChecker tries ECDSA first and then asks the signer through ERC-1271
  for:
  - evidence-2
- id: live-code
  code: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  is: contract
  bytes: 22707
  says: the address holds its own runtime code at the block
  for:
  - what
- id: supply
  call: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  fn: totalSupply()(uint256)
  args: []
  is: '2462367485246612553167020'
  says: the token has about 2.46 million staked tokens of supply at the block
  for:
  - what
- id: no-pause
  selector: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  fn: paused()
  absent: true
  says: the runtime code has no paused() getter
  for:
  - what
- id: no-upgrade
  selector: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: erc1271-compiled
  bytecode: '0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea'
  has: 1626ba7e
  says: the runtime code holds the ERC-1271 isValidSignature selector used by the on-behalf fallback
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1932e815, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Holders whose accounts take real code lose
    this token''s signed permit. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (GovLst.sol 567-593) is ecrecover-only, guarded only by deadline and nonce; approve (552-556) grants the same allowance directly; OnBehalf calls use SignatureChecker with ERC-1271"
  claims: "8a9db18772e8dc7881a3d5e7ed6036b8437d403ad5e756613025ece3d9eb543b"
related: []
---

## What happens

This staking token lets a holder grant an allowance by a signed permit, checked with ECDSA only and open at the block. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea#code) recovers the signer with ecrecover and requires it to equal the owner; it asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0x1932e815254c53b3ecd81cecf252a5ac7f0e8bea#code) sets the caller's allowance directly; the signed stake, unstake and deposit calls fall back to ERC-1271.

## Reviewer notes

### Mechanism

permit (GovLst.sol 567-593) rejects a past deadline (571), uses the owner's next nonce (579), recovers the signer with ecrecover (584), requires it to be nonzero and equal to _owner (586) and sets allowance[owner][spender] (590). There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner. approve (552-556) sets allowance[msg.sender][spender] by a direct call, the same act. The signed stakeOnBehalf, unstakeOnBehalf and updateDepositOnBehalf (GovLstOnBehalf.sol 42-125) use OpenZeppelin SignatureChecker.isValidSignatureNow (122), which tries ECDSA and then asks the signer through ERC-1271 (SignatureChecker.sol 23-26), so a holder whose new code answers ERC-1271 keeps them; their direct twins are stake, unstake and updateDeposit. permit has no pause, phase or role guard: its only guards are the deadline and the per-owner nonce, both chosen by the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: lines 584-588 compare the ecrecover result only.
- Ruled out: a lost on-behalf path: the three OnBehalf calls fall back to ERC-1271 after ECDSA fails (SignatureChecker.sol 23-26), and stake, unstake and updateDeposit are their direct twins.
- Ruled out: a pause or upgrade path on this address: the runtime code has no paused() or upgradeTo(address) selector.
- Ruled out: permitAndStake: it calls the stake token's own permit inside try/catch and then needs the allowance; that permit belongs to the stake token, another contract, and stake() is the direct twin here.
- Ruled out: the fixed-balance token and the withdraw gate this contract deploys in its constructor are separate addresses with their own signed paths; they are not this card.
- Ruled out: an implementation not in use: this address has its own constructor-set state and about 2.46 million tokens of staked supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
