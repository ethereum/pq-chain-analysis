---
id: governancetoken-64d506ba-signed-shortcut-lost
format: 2
title: Strudel governance token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  name: GovernanceToken
  project: strudel-finance
  code: verified
  code_url: https://etherscan.io/address/0x4375679d1c8caac98874eb1c9f30b4650ba4aaab#code
  proxy_of: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeb3326f6b610d7ae3312d863f70d608c70435e9f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004375679d1c8caac98874eb1c9f30b4650ba4aaab'
  says: the proxy delegates to the GovernanceToken code at 0x4375679d1c8caac98874eb1c9f30b4650ba4aaab
  for:
  - notes
- id: init-on
  storage: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  slot: '0'
  is: 1
  says: 'the one-time setup''s flag is on at this proxy: the token''s state is set here'
  for:
  - notes
- id: name
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: name()(string)
  is: Strudel Governance Token
  says: the token this proxy serves is the Strudel Governance Token
  for:
  - what
- id: symbol
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: symbol()(string)
  is: g$TRDL
  says: the token's symbol is g$TRDL
  for:
  - what
- id: supply
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: totalSupply()(uint256)
  is: 1266299310962939588127204
  says: the supply at the block is 1,266,299.31 g$TRDL
  for:
  - what
- id: deposits
  call: '0x297d33e17e61c2ddd812389c2105193f8348188a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  is: 1371942189308620061500000
  says: this contract holds 1,371,942.19 $TRDL at the block
  for:
  - what
  - whose
- id: deposit-token
  call: '0x297d33e17e61c2ddd812389c2105193f8348188a'
  fn: symbol()(string)
  is: $TRDL
  says: the token held here is $TRDL
  for:
  - what
- id: strudel-gate-in
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: receiveApproval(address,uint256,address,bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '1000000000000000'
  - '0x297d33e17e61c2ddd812389c2105193f8348188a'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x297d33e17e61c2ddd812389c2105193f8348188a'
  reverts_with: owner 0
  says: called from the deposit token's own address the deposit call passes both token gates and reaches the lock's
    checks
  for:
  - notes
- id: strudel-gate-out
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: receiveApproval(address,uint256,address,bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '1000000000000000'
  - '0x297d33e17e61c2ddd812389c2105193f8348188a'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only $TRDL lockable
  says: from any other sender the deposit call is refused at the first token gate, so the locked token is 0x297d33e17e61c2ddd812389c2105193f8348188a
  for:
  - notes
- id: permit-fn
  selector: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has the permit function
  for:
  - evidence-1
  - what
- id: permit-ecrecover
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: contracts/GovernanceToken.sol
  line: 307
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: contracts/GovernanceToken.sol
  line: 309
  has: recoveredAddress == owner,
  says: the recovered address must equal the holder named in the permit, or permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: contracts/GovernanceToken.sol
  line: 312
  has: _approve(owner, spender, value);
  says: a valid permit sets the named holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: acct-code
  code: '0xc8d0b5b6689e20094c60f882127527ca00c8bb95'
  is: empty
  says: the account the live permit is signed for has no code at the block
  for:
  - notes
- id: permit-live
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  data: '0xd505accf000000000000000000000000c8d0b5b6689e20094c60f882127527ca00c8bb9500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bcef35496cfd127896002d15359a656972e1dad44534d3d6a71aa6b089a0817ec08c5de60903e9675eeba82272e84d6baee98eb60d87d0655f3281a83af2ad728'
  is: 0x
  says: a permit signed for a plain account is accepted at this address at the block
  for:
  - notes
- id: permit-bad
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xC8D0B5B6689e20094c60F882127527CA00C8BB95'
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  - '1900000000'
  - '27'
  - '0xcef35496cfd127896002d15359a656972e1dad44534d3d6a71aa6b089a0817ec'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Strudel Gov: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the named holder reverts
  for:
  - what
- id: approve-source
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: '@openzeppelin/contracts-ethereum-package/contracts/token/ERC20/ERC20.sol'
  lines:
  - 145
  - 148
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
  says: approve sets the message sender's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  from: '0xC8D0B5B6689e20094c60F882127527CA00C8BB95'
  is: 'true'
  says: a direct approve call from a plain account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: approve-code
  call: '0x64d506ba9ba0cc9f0326cc72f134e754df0e2aff'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000000000000000000'
  from: '0xcA11bde05977b3631167028862bE2a173976CA11'
  is: 'true'
  says: approve returns true from a sender that has code, so the direct path stays open for a migrated holder
  for:
  - action
  - evidence-2
- id: multicall-code
  code: '0xca11bde05977b3631167028862be2a173976ca11'
  is: contract
  says: the sender of the approve-code call is an account with code
  for:
  - notes
- id: no-1271
  bytecode: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  has: 1626ba7e
  absent: true
  says: the code behind the proxy holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  has: 20c13b0b
  absent: true
  says: it holds no legacy isValidSignature selector either
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  has: 0b135d3f
  absent: true
  says: the compiled two-step form of the ERC-1271 selector is not in the code either
  for:
  - notes
- id: lockwp-source
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: contracts/GovernanceToken.sol
  lines:
  - 168
  - 169
  has: strudel.permit(_msgSender(), address(this), value, deadline, v, r, s);
  says: a second signed path, lockWithPermit, recovers inside the deposit token's own permit before it locks
  for:
  - notes
- id: lock-pull
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: contracts/GovernanceToken.sol
  line: 106
  has: strudel.transferFrom(sender, address(this), amount);
  says: locking pulls its deposit from the locker into this contract
  for:
  - what
  - whose
- id: unlock-return
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: contracts/GovernanceToken.sol
  lines:
  - 251
  - 253
  has: strudel.transfer(_msgSender(), locked);
  says: unlock returns a matured deposit to the locker with no signature
  for:
  - whose
- id: team
  source: '0x4375679d1c8caac98874eb1c9f30b4650ba4aaab'
  file: contracts/StrudelToken.sol
  line: 22
  has: __ERC20_init("Strudel Finance", "$TRDL");
  says: 'the verified source names the team: Strudel Finance'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-64d506ba, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-152, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: a check cannot settle it.'
- who: "reader-152"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy runs the cited implementation, its permit recovers a plain ECDSA signature matched to the holder with no ERC-1271 path, and the live-state checks re-ran ok at the block"
  claims: "678c0f54cc2c0e9f27b76ce85f2f1207ce6b564a12650be26353b939ec10321c"
related: []
---

## What happens

The Strudel governance token lets a holder set an allowance with a signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block 1,266,299.31 g$TRDL is minted and 1,371,942.19 $TRDL of locker deposits sits here.

## Evidence

- [permit](https://etherscan.io/address/0x4375679d1c8caac98874eb1c9f30b4650ba4aaab#code) recovers the signer with the ecrecover precompile and requires it to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x4375679d1c8caac98874eb1c9f30b4650ba4aaab#code) sets the message sender's own allowance with no signature, and at the block it returns true from a plain account and from one with code.

## Reviewer notes

### Mechanism

permit (GovernanceToken.sol, lines 289-313) checks the deadline, hashes the Permit struct with the stored domain and the holder's nonce, and recovers the signer on line 307 with the ecrecover precompile. The recovered address must equal the holder named in the call (lines 308-311) before the allowance is set (line 312); a mismatch reverts as an invalid signature, and at the block a permit signed for a plain account is accepted while a wrong-signature one reverts. approve (ERC20.sol, lines 145-148) sets the message sender's own allowance with no signature, and at the block it returns true from a plain account and from a sender that already has code. Neither ERC-1271 selector is in the code behind the proxy. Under EIP-8151 the precompile returns no address when the recovered account holds real code, so that holder's permit reverts; an account with an EIP-7702 delegation still recovers. A second signed path, lockWithPermit (lines 159-170), recovers inside the deposit token's own permit before it locks; the direct lock after an approve and the deposit call from the token stay open, and unlock returns a matured deposit with no signature. At the block 1,266,299.31 g$TRDL is minted and this contract holds 1,371,942.19 $TRDL pulled from lockers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 fallback for holders with code: neither isValidSignature selector is in the code behind the proxy, in plain or compiled two-step form, and no line of the verified source asks an address's code.
- Ruled out: Another signed path left out: lockWithPermit (lines 159-170) recovers inside the deposit token's own permit, which has its own filed card for the same loss; this card's loss is the governance token's own permit.
- Ruled out: A fixed gas amount on the recovery: permit calls the precompile directly with no gas constant in the code (line 307), so nothing fails here with nobody migrating.
- Ruled out: The signed path closed at the block: it is live; a permit signed for a plain account is accepted at this address, and approve returns true from a plain account and from a sender that already has code.
- Ruled out: The copy: the code behind this proxy is the implementation 0x4375679d1c8caac98874eb1c9f30b4650ba4aaab, settled as not affected at its own address (its own storage holds no token state); this card is the proxy's own state at the block.
- Ruled out: Past use of the permit: no logs were read for this row, and the card makes no claim about it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
