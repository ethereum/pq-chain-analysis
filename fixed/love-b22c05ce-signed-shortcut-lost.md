---
id: love-b22c05ce-signed-shortcut-lost
format: 2
title: LOVE holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  name: Love
  code: verified
  code_url: https://etherscan.io/address/0xb22c05cedbf879a661fcc566b5a759d005cf7b4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x586b97a599a83ced8d8f8244333925eedfe0bda9'
value:
  usd: 10
  basis: held
activity: {}
impact: liveness
action: Tell LOVE holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: name
  call: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: name()(string)
  is: Love
  says: the token's name is Love
  for:
  - what
- id: symbol
  call: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: symbol()(string)
  is: LOVE
  says: the token's symbol is LOVE
  for:
  - what
- id: decimals
  call: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - what
- id: supply
  call: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: totalSupply()(uint256)
  is: '1582207719861353856039161616'
  says: 1,582,207,719.86 LOVE are in supply
  for:
  - what
- id: hold-2292
  call: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2292325e3b5b7506da6e78c9e4510b0e5537ae09'
  is: '804527427675816458279695'
  says: 0x2292325e holds 804,527.43 LOVE
  for:
  - notes
- id: code-2292
  code: '0x2292325e3b5b7506da6e78c9e4510b0e5537ae09'
  is: empty
  says: 'that holder has no code: a key holder'
  for:
  - notes
- id: recent-transfers
  logs: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 6
  says: 6 LOVE Transfers were logged in blocks 26,437,000 to 26,438,999
  for:
  - notes
- id: origin-off
  call: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: originBalanceRequired()(bool)
  is: false
  says: the tx.origin balance rule on transfers is off at the block
  for:
  - notes
- id: permit
  source: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a plain address can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb22c05cedbf879a661fcc566b5a759d005cf7b4c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b22c05ce, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Copy row added in this review (Love/LOVE token in use; family row 0x05b143a0 removed): OZ permit
    ECDSA only beside approve; 1.58B LOVE, in use. INFORMATIONAL PQ-19, liveness. Refuter agreed; whose unset by
    the reader under the ruling for money stuck at a token''s own address (the $10 is USDT sent to the token).'
related: []
---

## What happens

The Love (LOVE) token, with 1.58B LOVE in supply, lets holders grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xb22c05cedbf879a661fcc566b5a759d005cf7b4c#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xb22c05cedbf879a661fcc566b5a759d005cf7b4c#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Love (contracts/Love.sol) inherits OpenZeppelin ERC20, ERC20Burnable, Ownable and ERC20Permit. permit (ERC20Permit.sol lines 49-68) checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 139, no fixed gas amount) and requires it to equal owner (lines 64-65), then sets the allowance (line 67). approve (ERC20.sol lines 136-140) and increaseAllowance set the caller's own allowance with no signature; the blacklist and tx.origin balance rule in _beforeTokenTransfer apply to transfers only, and the tx.origin rule is off at the block. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. The runtime code holds no isValidSignature selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused address: 1,582,207,719.86 LOVE are in supply, a key holder 0x2292325e holds 804,527 LOVE, and 6 Transfers were logged in blocks 26,437,000 to 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount.
- Ruled out: another signed path: permit is the only recovery; mint checks the caller against the owner's minter list, with no signature.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and burn as direct calls.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the family row 0x05b143a0 was removed in this review; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
