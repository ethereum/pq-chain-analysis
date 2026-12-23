---
id: peertoken-87acfa3f-signed-shortcut-lost
format: 2
title: SPACE holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  name: PeerToken
  code: verified
  code_url: https://etherscan.io/address/0x87acfa3fd7a6e0d48677d070644d76905c2bdc00#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16'
value:
  usd: 33
  basis: held
activity: {}
impact: liveness
action: Tell SPACE holders that permit and delegateBySig stop once their account takes real code; direct approve
  and delegate keep working.
evidence_level: source
checks:
- id: name
  call: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  fn: name()(string)
  is: Spacecoin
  says: the token's name is Spacecoin
  for:
  - what
- id: symbol
  call: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  fn: symbol()(string)
  is: SPACE
  says: the token's symbol is SPACE
  for:
  - what
- id: supply
  call: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  fn: totalSupply()(uint256)
  is: '4789947001724485760000000000'
  says: 4,789,947,001 SPACE are outstanding at the block
  for:
  - what
- id: permit-recover
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 61
  has: revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - what
- id: permit-set
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve-direct
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: bysig-recover
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 161
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-direct
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - justification
  - what
- id: ecdsa-zero
  source: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns no address is an error, which recover turns into a revert
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0x037df4a476c1578175a38caca11a5585d233af9c'
  is: true
  says: a holder sets an allowance by a direct call with no signature
  for:
  - justification
  - what
- id: delegate-call
  call: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000001234'
  from: '0x037df4a476c1578175a38caca11a5585d233af9c'
  is: 0x
  says: a holder delegates its votes by a direct call with no signature
  for:
  - justification
  - what
- id: xfer-tx
  tx: '0xdceb53d5b02f5b979eb3ffa0e103d4f39841734ec2462d243e83b97fcfeb64ab'
  to: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  ok: true
  says: a holder called transfer on the token directly in block 26,438,900
  for:
  - evidence-3
- id: xfer-log
  logs: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000091d40e4818f4d4c57b4578d9eca6afc92ac8debe'
  - '0x000000000000000000000000037df4a476c1578175a38caca11a5585d233af9c'
  from: 26438900
  to: 26438900
  count: 1
  says: that call moved SPACE to 0x037df4a4 in block 26,438,900 (2026-11-18)
  for:
  - evidence-3
- id: holder-bal
  call: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  fn: balanceOf(address)(uint256)
  args:
  - '0x037df4a476c1578175a38caca11a5585d233af9c'
  is: '2913020000000000000000'
  says: that holder has 2,913.02 SPACE at the block
  for:
  - evidence-3
- id: holder-code
  code: '0x037df4a476c1578175a38caca11a5585d233af9c'
  is: empty
  says: that holder is a plain account
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x87acfa3fd7a6e0d48677d070644d76905c2bdc00'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87acfa3f, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: set value.whose to users. The $33 is 722.25 WLFI sent to the token address (beside 51,495
    SPACE also sent there) that no function of PeerToken can move, and the money the notice concerns is holders''
    SPACE (the owner key holds 47 SPACE); back it with checks wlfi-held, space-self, owner-bal and peer-fns, as
    the Fluence FLT PQ-19 card does.'
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Copy row added in this review (Spacecoin SPACE; family row 0x2c815eab removed): OZ5 permit and
    delegateBySig ECDSA only beside approve and delegate; 4.79B SPACE held by others, in use. INFORMATIONAL PQ-19,
    liveness. Refuter agreed on all but whose; whose stays unset under the reader''s ruling for money stuck at a
    token''s own address (the $33 is WLFI sent to the token).'
related: []
---

## What happens

The Spacecoin token (SPACE, 4.79 billion outstanding) lets holders approve a spender and delegate votes by ECDSA signature (permit, delegateBySig) or by direct approve and delegate calls. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x87acfa3fd7a6e0d48677d070644d76905c2bdc00#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; the code never asks the owner's account.
- [delegateBySig](https://etherscan.io/address/0x87acfa3fd7a6e0d48677d070644d76905c2bdc00#code) recovers the signer with ECDSA, reverts on a zero result and delegates that signer's votes.
- [A SPACE transfer](https://etherscan.io/tx/0xdceb53d5b02f5b979eb3ffa0e103d4f39841734ec2462d243e83b97fcfeb64ab) on 2026-11-18 to a plain account that holds 2,913 SPACE: the token is in use.

## Reviewer notes

### Mechanism

PeerToken (PeerToken.sol on BaseToken.sol) is OpenZeppelin 5 ERC20 with ERC20Permit, ERC20Votes (timestamp clock), ERC20Burnable and Ownable, plus a minter that mints up to 21 billion and an owner that replaces the minter; it overrides neither permit nor the votes functions. permit (ERC20Permit.sol 44-65) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 59; ecrecover at ECDSA.sol 148, a zero result is an error), reverts unless it equals the owner named in the call (60-62) and sets that owner's allowance (64). approve (ERC20.sol 120-124) sets the caller's own allowance with no signature. delegateBySig (Votes.sol 143-162) recovers the signer (154), checks its nonce and delegates the signer's votes (161); delegate (135-138) does the same for the caller with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so both signed functions revert for that holder; the direct calls keep working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit and delegateBySig call only ECDSA.recover.
- Ruled out: another signed function: PeerToken.sol and BaseToken.sol add only mint (minter), setMinter (owner) and clock settings, with no recovery.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA uses Solidity's plain ecrecover.
- Ruled out: the owner 0x4a8bd45a and minter 0x24c7c778 as keys that matter here: they mint and replace the minter; neither has power over permit or delegation.
- Ruled out: an unused address: 4,789,947,001 SPACE outstanding and a direct transfer at block 26,438,900 (2026-11-18).
- Ruled out: the $33 the token's own address holds: tokens sent to the token contract, which has no function to move them; whose is left unset.
- Ruled out: the family's other copy 0x2c815eab...f59f: removed in this review as not in use (total supply 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
