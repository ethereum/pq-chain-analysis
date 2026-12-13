---
id: krediblenote-47aedbfe-signed-shortcut-lost
format: 2
title: Kredible Series 1 USDT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed approval; approve still works
  and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  name: KredibleNote
  code: verified
  code_url: https://etherscan.io/address/0xcf5b1bb136730a12e14f265f58d98a21e63e3f54#code
  proxy_of: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  copies: 12
  family: 94b6f5069899b2c3e6c77408a2cb6259
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that a direct approve call keeps
  working.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  says: the proxy's implementation slot names the KredibleNote code at 0xcf5b1bb1
  for:
  - notes
- id: proxy-code
  code: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  is: contract
  bytes: 76
  says: this address holds a small proxy, not the token code itself
  for:
  - notes
- id: impl-init-off
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: src/note/KredibleNote.sol
  line: 363
  has: _disableInitializers();
  says: the implementation disables its own initializers, so it is not used on its own
  for:
  - notes
- id: inherits-permit
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: src/note/KredibleNote.sol
  line: 42
  has: ERC20PermitUpgradeable,
  says: the token takes permit from the OpenZeppelin extension in its inheritance list
  for:
  - what
- id: permit-fn
  selector: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - what
- id: permit-body
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 55
  has: ) public virtual {
  says: 'guard: permit has no modifier, so no pause or other stored flag gates it'
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: revert ERC2612InvalidSigner(signer, owner);
  says: a signer other than the holder named in the call reverts, so the holder's own key is required
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, whose answer EIP-8151 changes
  for:
  - evidence-1
  - what
- id: permit-accepted
  call: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  data: '0xd505accf000000000000000000000000cb7faa0c60d87c998cdcce46777f6443f553def7000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000001bd57bce1d01c2e44b66263e643ae1b959b806c623e9a498c4051e2a278fe93d3f6f1dd0010f1550cc9022c2604813bcd47a09a5e1279d1ce746870ef4bc5b58fd'
  is: 0x
  says: a permit signed by a fresh account is accepted at the block, so the signed path runs
  for:
  - evidence-1
  - evidence-3
- id: permit-wrong-owner
  call: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000006afd86c0000000000000000000000000000000000000000000000000000000000000001bd57bce1d01c2e44b66263e643ae1b959b806c623e9a498c4051e2a278fe93d3f6f1dd0010f1550cc9022c2604813bcd47a09a5e1279d1ce746870ef4bc5b58fd'
  reverts_with: '0x4b800e46'
  says: the same signature with another holder named reverts with ERC2612InvalidSigner
  for:
  - notes
- id: approve-fn
  selector: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature and no modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-works
  call: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0xcb7faa0c60d87c998cdcce46777f6443f553def7'
  is: true
  says: a fresh account's direct approve call returns true at the block, so the direct path runs
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address at the block, so no holder holds it
  for:
  - evidence-3
  - what
- id: mints-paused
  call: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  fn: mintsPaused()(bool)
  is: true
  says: 'guard: minting is paused at the block, so the supply stays zero until a guardian lifts it'
  for:
  - evidence-3
  - what
- id: pause-scope
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: src/note/KredibleNote.sol
  lines:
  - 618
  - 623
  has: mintsPaused = true;
  says: 'guard: pauseMints only sets the mint flag; it does not gate permit or approve'
  for:
  - notes
- id: unpause-mints
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: src/note/KredibleNote.sol
  line: 628
  has: function unpauseMints() external onlyRole(GUARDIAN_ROLE) {
  says: 'guard: a guardian-role holder can lift the mint pause'
  for:
  - what
- id: name
  call: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  fn: name()(string)
  is: Kredible Series 1 USDT
  says: the proxy answers as the Kredible Series 1 USDT token
  for:
  - what
- id: upgrade-guard
  source: '0xcf5b1bb136730a12e14f265f58d98a21e63e3f54'
  file: src/note/KredibleNote.sol
  line: 1319
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { }
  says: an upgrade is gated on the admin role; who holds that role was not read
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for an account with real code and still recovers a 7702 delegation
  for:
  - what
- id: guardian
  call: '0x47aedbfe8312d45b2226fafa6e11085ba0bd562f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x6162ed31657d847e1dfe4ebdcbdad2a50cca0238'
  is: true
  says: the guardian Safe 0x6162ed31 holds GUARDIAN_ROLE at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47aedbfe-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified source behind the proxy: permit recovers an ECDSA signature against the owner named in the
    call and there is no ERC-1271 path, while approve does the same act by a direct call, so an account that takes
    real code loses only the signed route. At the block permit runs and totalSupply is 0 with mintsPaused true;
    the guardian Safe 0x6162ed31 holds GUARDIAN_ROLE and its unpauseMints call goes through, so the pause is dormant
    and the card names the reopener. The first refuter objected that the pause had no named reopener; the text now
    names the guardian and its role holder is read by a check, and a fresh refuter agreed with no objection. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit recovers with ECDSA only and approve does the same act directly; the card states the zero supply and paused mints and names the guardian role holder that can unpause."
  claims: "da87e8d9f0ffc5081872d9eaa16947deff96353231f3bd27dca619bab4bc94b2"
related: []
---

## What happens

The Kredible Series 1 USDT token approves a spender by an ECDSA permit or a direct approve. An account with real code loses permit and keeps approve; an EIP-7702 delegation still works. Permit runs at the block, but there is no supply and mints are paused; the guardian can lift the pause.

## Evidence

- [permit](https://etherscan.io/address/0xcf5b1bb136730a12e14f265f58d98a21e63e3f54#code) recovers the signer with ECDSA and requires it to equal the holder named in the call; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0xcf5b1bb136730a12e14f265f58d98a21e63e3f54#code) sets the caller's own allowance with no signature; a call from a fresh account returns true at the block.
- [the token](https://etherscan.io/address/0x47aedbfe8312d45b2226fafa6e11085ba0bd562f) reports no supply and paused minting at the block, and a signed permit is accepted there.

## Reviewer notes

### Mechanism

KredibleNote is an upgradeable ERC-20 that the EIP-1967 proxy at this address runs. It inherits ERC20PermitUpgradeable (KredibleNote.sol line 42) and initialises the EIP-712 domain with the token name (line 388); it defines no permit or approve of its own. permit (ERC20PermitUpgradeable.sol lines 47-70) checks the deadline, consumes the holder's nonce, recovers the signer with ECDSA.recover (line 64) and reverts unless the recovered address is the owner named in the call (lines 65-67), then sets that owner's allowance (line 69). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 190) and treats a zero answer as an invalid signature; under EIP-8151 the precompile returns nothing for an owner whose account has real code, so the permit reverts. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance with no signature. The signed path is live at the block: a permit signed by a fresh key is accepted, and neither pause flag is a modifier on permit. Neither isValidSignature selector is in the code. The token has no supply at the block and minting is paused; unpauseMints (line 628) is gated on GUARDIAN_ROLE, whose holder was not read.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no branch that asks the holder's account.
- Ruled out: another signed function left out of this card: no function in KredibleNote's source recovers a signature; the only recovery is the library's, reached from permit.
- Ruled out: a closed path: a permit signed by a fresh key is accepted at the block, and the pause functions set only the mint and redemption flags, which are no modifier on permit or approve.
- Ruled out: who holds the admin or guardian role: that needs logs, which were not read; this card relies on neither role.
- Ruled out: an unused implementation: this card is the proxy 0x47aedbfe8312d45b2226fafa6e11085ba0bd562f, whose implementation slot names 0xcf5b1bb136730a12e14f265f58d98a21e63e3f54; that implementation disables its own initializers and is not used alone.
- Ruled out: an unused address: the proxy is initialised and answers the token name, and a permit runs there; it holds no supply yet, so no holder is exposed today.
- Ruled out: a break with nobody migrating: the recovery is an ordinary call to the precompile with no gas limit, so the code fixes no gas amount, and no replay of this code is on record.
- Ruled out: another copy as the subject: this card reads this proxy's own state, not the implementation's or another copy's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
