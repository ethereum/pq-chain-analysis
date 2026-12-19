---
id: oralptoken-b786e0c4-signed-shortcut-lost
format: 2
title: ORA LP Token holders whose accounts take real code lose a dormant permit
status: confirmed
severity: INFORMATIONAL
justification: Holders moving to real code lose only permit, not approve; the token's allowances go unused until
  an emitter upgrade.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  name: ORALPToken
  code: verified
  code_url: https://etherscan.io/address/0xb786e0c49923dc9fb503589eead729bd77d18330#code
  copies: 5
  family: 21cc5d25c65fc144158090232aa2ba64
  upgradeable: 'no'
  admin: '0x8da86850771fd9bd7f208462b2464fc36805079b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before an emitter upgrade relies on allowances, tell holders whose accounts take real code to call approve
  instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-approve
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 65
  - 67
  has: _approve(owner, spender, value);
  says: a signature from the owner sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: permit-live
  call: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'permit is open at the block: a call reaches the signer==owner comparison'
  for:
  - what
- id: approve-direct
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the same allowance from the caller, with no signature and no transfer hook
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: 'true'
  says: a direct approve succeeds at the block
  for:
  - what
- id: token-no-1271
  bytecode: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  has: 631626ba7e
  absent: true
  says: the token never calls isValidSignature
  for:
  - what
- id: nontransferable
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: contracts/ORALPToken.sol
  line: 160
  has: require(from == address(0) || to == address(0), "Token is non-transferable");
  says: the transfer hook refuses every move that is not a mint or a burn
  for:
  - evidence-2
  - what
- id: transferfrom-path
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 158
  - 162
  has: _transfer(from, to, amount);
  says: transferFrom spends the allowance and then calls _transfer
  for:
  - what
- id: transfer-hook
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 222
  - 226
  has: _beforeTokenTransfer(from, to, amount);
  says: _transfer requires two non-zero addresses and runs the transfer hook
  for:
  - what
- id: transferfrom-reverts
  call: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Token is non-transferable
  says: transferFrom reverts at the block
  for:
  - evidence-2
  - justification
  - what
- id: burn-no-allowance
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: contracts/ORALPToken.sol
  lines:
  - 147
  - 148
  has: _burn(from, amount);
  says: the token's burn, open only to the emitter, takes no allowance
  for:
  - evidence-2
  - what
- id: emitter
  call: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  fn: tokenEmitterAddress()(address)
  is: '0x2F12001D5C47A8E8Fd2df85c159d4149dA28Ea11'
  says: the token emitter at the block
  for:
  - evidence-3
  - what
- id: emitter-impl
  storage: '0x2f12001d5c47a8e8fd2df85c159d4149da28ea11'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000575e4067a50cbe0f768b609e4600aec744d8f410'
  says: the emitter is an EIP-1967 proxy running 0x575e...f410
  for:
  - what
- id: emitter-no-allowance
  bytecode: '0x575e4067a50cbe0f768b609e4600aec744d8f410'
  has: 63dd62ed3e
  absent: true
  says: the emitter implementation pushes no allowance(address,address) selector
  for:
  - justification
  - what
- id: emitter-no-permit
  bytecode: '0x575e4067a50cbe0f768b609e4600aec744d8f410'
  has: 63d505accf
  absent: true
  says: the emitter implementation never calls permit
  for:
  - notes
- id: emitter-no-1901
  bytecode: '0x575e4067a50cbe0f768b609e4600aec744d8f410'
  has: '611901'
  absent: true
  says: the emitter implementation pushes no EIP-712 0x1901 prefix
  for:
  - notes
- id: emitter-admin
  storage: '0x2f12001d5c47a8e8fd2df85c159d4149da28ea11'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000698761769bba52680639a86c3634dab478c4c0cf'
  says: the emitter's EIP-1967 admin slot names ProxyAdmin 0x6987...c0cf
  for:
  - action
  - evidence-3
  - justification
- id: proxyadmin-owner
  call: '0x698761769bba52680639a86c3634dab478c4c0cf'
  fn: owner()(address)
  is: '0x0098E03A0f2a2957171a2eE7D67F7fcF1A373130'
  says: the ProxyAdmin is owned by 0x0098...3130
  for:
  - evidence-3
  - justification
- id: owner-eoa
  code: '0x0098e03a0f2a2957171a2ee7d67f7fcf1a373130'
  is: empty
  says: the ProxyAdmin owner has no code
  for:
  - evidence-3
- id: owner-live
  nonce: '0x0098e03a0f2a2957171a2ee7d67f7fcf1a373130'
  min: 455
  says: 'the ProxyAdmin owner has sent 455 transactions: a live key'
  for:
  - evidence-3
  - justification
- id: proxy-upgrade
  bytecode: '0x2f12001d5c47a8e8fd2df85c159d4149da28ea11'
  has: 278f7943
  says: the emitter proxy has the admin's upgradeToAndCall branch (0x4f1ef286 stored shifted right one bit)
  for:
  - evidence-3
- id: proxyadmin-upgrade
  selector: '0x698761769bba52680639a86c3634dab478c4c0cf'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin has upgradeAndCall, which replaces the emitter's implementation
  for:
  - action
  - evidence-3
- id: ecrecover-line
  source: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover built-in, which forwards all gas
  for:
  - notes
- id: supply
  call: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  fn: totalSupply()(uint256)
  is: '28082797816292919845'
  says: the token has holders at the block
  for:
  - notes
- id: no-delegatebysig
  selector: '0xb786e0c49923dc9fb503589eead729bd77d18330'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: no signed delegation function is in the runtime code
  for:
  - justification
- id: emitter-no-burn
  bytecode: '0x575e4067a50cbe0f768b609e4600aec744d8f410'
  has: 9dc29fac
  absent: true
  says: 'the emitter''s code never calls burn(address,uint256): it does not burn at the block'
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
- who: r-b786e0c4-c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''the emitter burns without one'' is false at the block: emitter implementation 0x575e...f410
    never calls burn(address,uint256) (0x9dc29fac absent); the card should say the token''s burn, open only to the
    emitter, takes no allowance, and that the emitter''s current code never calls it (the card was edited after
    this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ORA LP Token: permit recovers only the holder''s ECDSA signature, and approve stays open. It
    is non-transferable: every transfer between two non-zero addresses reverts, so at the block nothing spends an
    allowance. Its burn, open only to the emitter, takes none, and the emitter''s code never calls it. The emitter
    is an upgradeable proxy whose ProxyAdmin is owned by a live key, so a permit allowance could matter later. Dormant,
    not closed. LOW -> INFORMATIONAL PQ-19, liveness. History: the first author removed the row; the first refuter
    agreed; the second showed the path is not closed for good. Redone as a card (feedback.md). Its refuter objected
    that the emitter does not burn; the reader corrected what-3 and the mechanism (check emitter-no-burn, from the
    refuter) and shortened What happens to 294 characters.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only permit, surviving approve, unused allowances and an upgradeable emitter; PQ-19 fits and no duplicate exists."
  claims: "653872192348b9d6f42ec42f91a854e6b229fd89eee6b328f1e90ef190a4be9e"
related: []
---

## What happens

ORA LP Token lets a holder set an allowance by ECDSA-signed permit or by approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works. No code here spends an allowance: transfers revert, and burn, which the emitter never calls, takes none.

## Evidence

- [permit](https://etherscan.io/address/0xb786e0c49923dc9fb503589eead729bd77d18330#code) recovers the holder's ECDSA signature and sets an allowance; approve sets the same one directly.
- The [token's code](https://etherscan.io/address/0xb786e0c49923dc9fb503589eead729bd77d18330#code) reverts transfers between holders, and its emitter burns without an allowance.
- The [emitter](https://etherscan.io/address/0x2f12001d5c47a8e8fd2df85c159d4149da28ea11#code) is a proxy whose admin contract's owner, a key without code, can upgrade it.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 57-68) recovers the EIP-712 Permit signer with ECDSA.recover and, when it equals the owner, calls _approve. It has no pause or other guard, so the signed path is live at the block: a call with a bad signature reaches the signer check and reverts 'ERC20Permit: invalid signature'. approve (ERC20, lines 136-139) sets the same allowance from the caller without a signature and runs no transfer hook. transferFrom (lines 158-162) spends an allowance and calls _transfer, which requires two non-zero addresses and runs _beforeTokenTransfer (lines 222-226); ORALPToken overrides that hook (line 160) to require a mint or a burn, so every transfer reverts 'Token is non-transferable'. mint, burn, snapshot and claim are restricted to tokenEmitterAddress, set only in the constructor (line 47); burn (lines 147-148) takes no allowance, and the emitter's code at the block never calls burn (no 0x9dc29fac selector). The emitter 0x2F12...Ea11 is an EIP-1967 transparent proxy running 0x575e...f410, whose code reads no allowance and never calls permit. So at the block a permit-set allowance is never used: the path is dormant. The proxy's admin slot names ProxyAdmin 0x6987...c0cf, which has upgradeAndCall and is owned by 0x0098...3130, an account without code that has sent 455 transactions. That key can install an emitter that reads allowance(holder, emitter) as consent; a holder whose account then has real code could only give it by approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the token's code never pushes the isValidSignature selector.
- Ruled out: a path closed for good: permit is not paused and reaches the signer check at the block, and the emitter's admin owner is a live key that can upgrade the emitter to read allowances.
- Ruled out: an unused contract: totalSupply is 28,082,797,816,292,919,845 at the block, so holders exist.
- Ruled out: another contract checking the signature for this one: the emitter's code calls no permit and pushes no EIP-712 0x1901 prefix.
- Ruled out: a break with nobody migrating: the recovery is OpenZeppelin ECDSA's ecrecover, which forwards all gas; no replay or recovery is listed for this address.
- Ruled out: copies: the row says four more addresses run this code; the dossier names none, so they are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
