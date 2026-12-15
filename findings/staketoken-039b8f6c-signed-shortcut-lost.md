---
id: staketoken-039b8f6c-signed-shortcut-lost
format: 2
title: Stake token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: only a holder that moves to real code loses permit, and approve still does the
  same.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x039b8f6c4ab5d61f6f656730ef95abe9875e4567'
  name: StakeToken
  code: verified
  code_url: https://etherscan.io/address/0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c#code
  proxy_of: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  copies: 2
  family: 28f665595c41c171b57179e831cd9d31
  upgradeable: 'yes'
  admin: '0x87b8986adabb8b6761fea770e79a8497e764f7f1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct approve call, not by permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: permit-fn
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/tools/tokens/ERC20PermitBase.sol
  line: 52
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: permit-ecdsa
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/tools/tokens/ERC20PermitBase.sol
  line: 72
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit accepts only a signature whose ECDSA-recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/tools/tokens/ERC20PermitBase.sol
  line: 62
  has: require(block.timestamp <= deadline, 'INVALID_EXPIRATION');
  says: permit's own guards are the deadline and the owner's nonce, set by the signer
  for:
  - what
- id: permit-sets
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/protocol/stake/RewardedStakeBase.sol
  lines:
  - 48
  - 54
  has: _approve(owner, spender, amount);
  says: a valid permit sets the allowance through the same _approve as approve
  for:
  - evidence-1
  - what
- id: approve
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/tools/tokens/ERC20AllowanceBase.sol
  lines:
  - 13
  - 14
  has: _approve(msg.sender, spender, amount);
  says: approve lets the holder set the same allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stake-in
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/protocol/stake/RewardedStakeBase.sol
  line: 298
  has: _stakedToken.safeTransferFrom(from, address(this), underlyingAmount);
  says: the staked token the contract holds comes from stakers
  for:
  - notes
- id: redeem-out
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/protocol/stake/RewardedStakeBase.sol
  line: 309
  has: _stakedToken.safeTransfer(to, underlyingAmount);
  says: redeem pays the staked token back to the staker
  for:
  - notes
- id: no-1271
  bytecode: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted one bit
  for:
  - notes
- id: domain
  call: '0x039b8f6c4ab5d61f6f656730ef95abe9875e4567'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x26c57aa6e7152f5edd1834c9e089ce03f19727a284fec50b12d7e760cd9407e0'
  says: 'the proxy was initialized at its own address: its permit domain is set'
  for:
  - what
- id: supply
  call: '0x039b8f6c4ab5d61f6f656730ef95abe9875e4567'
  fn: totalSupply()(uint256)
  is: '0'
  says: no stake tokens exist at the block
  for:
  - what
- id: pause-scope
  source: '0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c'
  file: contracts/protocol/stake/RewardedStakeBase.sol
  line: 158
  has: internal notPausedCustom(Errors.STK_PAUSED) returns (uint256 stakeAmount) {
  says: the pause guards staking (and redeeming, line 208), not permit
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
- who: r-039b8f6c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running StakeToken, set up (DOMAIN_SEPARATOR set), supply 0: permit checked by ECDSA only,
    approve the direct twin; the pause covers stake and redeem only. PQ-19 migration notice, INFORMATIONAL (was
    LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover then approves, approve direct; domain set at the proxy, supply 0 stated; pause covers stake and redeem only"
  claims: "6b8f091c07743433c456f0677e314846d9f5ecd4608def32b131212195a5ac37"
related: []
---

## What happens

This stake token lets a holder approve a spender by a permit signed with ECDSA, or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live at the block, and the token's supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x2b165fed82a1df1bc05164cbb6e913d9c4d7af9c#code) requires the owner to equal the ECDSA-recovered signer, then sets the allowance as approve does.

## Reviewer notes

### Mechanism

The proxy delegates to StakeToken and was initialized at its own address (its permit domain is set). permit (ERC20PermitBase.sol, lines 52-75) checks owner != 0 and the deadline, builds the EIP-712 digest with the owner's nonce, requires owner == ecrecover(digest, v, r, s), bumps the nonce and calls _approveByPermit, which calls _approve (RewardedStakeBase.sol, lines 48-54). approve (ERC20AllowanceBase.sol, lines 13-16) calls the same _approve for msg.sender. The path is live at the block; the supply is zero. Under EIP-8151 a holder whose account has real code no longer recovers, so its permits fail; approve from its own account still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code has no isValidSignature selector in either form.
- Ruled out: a pause or phase on permit: permit's lines 52-75 check only the owner, the deadline, the nonce and the signature.
- Ruled out: PQ-17: the recovered address is compared with the owner named in the call, not a stored key, and approve is the direct twin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
