---
id: timelocknontransferablepool-992b4ce4-signed-shortcut-lost
format: 2
title: EVEE stakers whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed delegation, and only by moving its account to real code; delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  name: TimeLockNonTransferablePool
  code: verified
  code_url: https://etherscan.io/address/0x992b4ce4aae948404d831b97aee23fe367a49505#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell EVEE holders that delegateBySig stops once their account takes real code; a direct delegate call keeps
  working.
evidence_level: source
checks:
- id: supply
  call: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  fn: totalSupply()(uint256)
  is: '205036188302923956610340116'
  says: EVEE has holders at the block
  for:
  - what
- id: vee
  call: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  fn: depositToken()(address)
  is: '0x7616113782AaDAB041d7B10d474F8A0c04EFf258'
  says: the deposit token is VEE
  for:
  - what
- id: vee-held
  call: '0x7616113782aadab041d7b10d474f8a0c04eff258'
  fn: balanceOf(address)(uint256)
  args:
  - '0x992b4ce4aae948404d831b97aee23fe367a49505'
  is: '205036188302923956610340116'
  says: the pool holds the VEE its stakers deposited
  for:
  - whose
- id: deposit-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: contracts/TimeLockNonTransferablePool.sol
  lines:
  - 60
  - 68
  has: depositToken.safeTransferFrom(_msgSender(), address(this), _amount);
  says: deposit takes the caller's own VEE
  for:
  - what
  - whose
- id: bysig-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 152
  - 159
  has: return _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-guards
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 151
  - 158
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig checks only the expiry and the nonce
  for:
  - what
- id: delegate-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 136
  - 137
  has: return _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 55
  - 58
  has: _approve(owner, spender, value);
  says: permit recovers the holder with ECDSA and only sets an allowance
  for:
  - what
- id: nontransfer-src
  source: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  file: contracts/TimeLockNonTransferablePool.sol
  lines:
  - 56
  - 57
  has: revert("NON_TRANSFERABLE");
  says: every transfer reverts
  for:
  - evidence-2
  - what
- id: transfer-revert
  call: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xae3f9d5d9078dc3bb56e8767e099cfba3c027116'
  reverts_with: NON_TRANSFERABLE
  says: a holder's transfer reverts
  for:
  - evidence-2
  - what
- id: transferfrom-revert
  call: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0xae3f9d5d9078dc3bb56e8767e099cfba3c027116'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  reverts_with: NON_TRANSFERABLE
  says: transferFrom reverts, so an allowance moves nothing
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: withdraw-tx
  tx: '0x1c291d735958cc340eac4dd57141dff02880b3be322f50e22915eccfc71b9b29'
  to: '0x992b4ce4aae948404d831b97aee23fe367a49505'
  ok: true
  says: a holder withdrew from the pool shortly before the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-992b4ce4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EVEE staking pool in use (TimeLockNonTransferablePool, verified on Sourcify): delegateBySig checks
    only expiry and nonce, ECDSA only, with no ERC-1271 path and no pause; delegate still works directly. Permit
    sets an allowance but moves nothing, since every transfer reverts NON_TRANSFERABLE. Confirmed INFORMATIONAL
    PQ-19, live (a withdrawal at block 26,426,135). whose users: deposits take the caller''s own VEE, and the pool''s
    VEE equals the EVEE supply. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (ERC20Votes.sol:143-159) guarded only by expiry and nonce, live; delegate (line 136) does the same act directly; _transfer reverts (line 57) so permit moves nothing"
  claims: "7fe15fe6abe35ff44468f0a6173b406aa6d6c27f39187ec95f77f12381898953"
related: []
---

## What happens

Holders lock VEE here for EVEE votes and delegate them by direct call or by ECDSA signature; the signed path checks only expiry and nonce, and is live. Its permit moves nothing: every transfer reverts. A holder whose account takes real code loses the signed way; an EIP-7702 delegation still works.

## Evidence

- [delegateBySig](https://repo.sourcify.dev/1/0x992b4ce4aae948404d831b97aee23fe367a49505) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.
- [Every transfer](https://repo.sourcify.dev/1/0x992b4ce4aae948404d831b97aee23fe367a49505) reverts with NON_TRANSFERABLE, so a permit allowance moves no tokens.
- [A recent withdrawal](https://etherscan.io/tx/0x1c291d735958cc340eac4dd57141dff02880b3be322f50e22915eccfc71b9b29) shows the pool in use.

## Reviewer notes

### Mechanism

The address is not a proxy and runs verified TimeLockNonTransferablePool (Sourcify full match). deposit (TimeLockNonTransferablePool.sol lines 60-80) pulls the caller's VEE and mints EVEE to the receiver; maxBonus is 0, so EVEE supply equals the VEE held. EVEE is ERC20Votes: delegateBySig (ERC20Votes.sol lines 143-159) checks expiry (line 151), recovers the signer with OpenZeppelin ECDSA (line 152), checks its nonce (line 158) and delegates the signer's votes (line 159); no pause or other guard sits on it. delegate (line 136) does the same for the caller. permit (draft-ERC20Permit.sol lines 49-59) recovers the holder and sets an allowance, but _transfer is overridden to revert NON_TRANSFERABLE (TimeLockNonTransferablePool.sol line 57), so transfer and transferFrom fail and an allowance moves nothing. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; withdraw and claimRewards act for the caller and take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a gas budget fixed in code: OpenZeppelin ECDSA calls the precompile with all gas.
- Ruled out: funds at stake through the signed path: delegateBySig only moves votes and permit allowances cannot move EVEE; deposits leave only by withdraw, a direct call by the depositor after the lock.
- Ruled out: other holdings: Etherscan lists only VEE and HEX transfers to the address (leads); it holds 1 HEX, which saveToken could move out; TOKEN_SAVER_ROLE has no member and the DEFAULT_ADMIN_ROLE member 0x44f4eade44d45cd9b8960e60a8488ff9078b6b81 (an account without code) can grant it.
- Ruled out: copies: 0xc3cd6fe21383317ea4a0ad652822cfc618c1ce71 (EVEE, supply 0) is a sibling with its own card; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
