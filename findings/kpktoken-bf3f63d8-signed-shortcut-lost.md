---
id: kpktoken-bf3f63d8-signed-shortcut-lost
format: 2
title: Kpk token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account moves to real code loses permit and delegateBySig; the direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  name: KpkToken
  project: kpk
  code: verified
  code_url: https://etherscan.io/address/0x5af203018e9043f2aaa5622c3f5014b0aa82904c#code
  proxy_of: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5912d39421109e4bf3dc8108b403b74773bc5379'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve and delegate directly, not sign a permit or delegateBySig, once their accounts
  take real code.
evidence_level: source
checks:
- id: impl
  storage: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  says: the proxy runs the KpkToken code at 0x5af203018e9043f2aaa5622c3f5014b0aa82904c
  for:
  - evidence-3
  - what
- id: supply
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the live token has a supply of 1e27 at the block
  for:
  - evidence-3
- id: decimals
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals, so the 1e27 supply is 1,000,000,000 KPK
  for:
  - evidence-3
- id: owner-balance
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  fn: balanceOf(address)(uint256)
  args:
  - '0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c'
  is: 506638657357259355019279469
  says: 506,638,657.36 KPK of the supply sit with the owner, the rest beyond it
  for:
  - evidence-3
- id: paused
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  fn: paused()(bool)
  is: true
  says: transfers are paused at the block
  for:
  - evidence-3
  - what
- id: owner-call
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  fn: owner()(address)
  is: '0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c'
  says: the contract's owner is set at the block
  for:
  - what
- id: permit-fn
  selector: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - what
- id: delegate-fn
  selector: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  fn: delegate(address)
  says: the implementation has a direct delegate function
  for:
  - notes
- id: dbsig-fn
  selector: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the delegateBySig function
  for:
  - notes
- id: permit-recover
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers each signature with ECDSA and requires it to equal the named owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the named owner's allowance
  for:
  - what
- id: dbsig-recover
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers each signature with ECDSA
  for:
  - justification
  - what
- id: dbsig-delegate
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - notes
- id: ecrecover-builtin
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover call is the plain ecrecover builtin, which forwards all gas and never asks the signer's account
  for:
  - what
- id: no-1271
  bytecode: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: no-1271-oz56
  bytecode: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  has: 630b135d3f60e11b
  absent: true
  says: no compiled ERC-1271 selector check of newer OpenZeppelin code is in the runtime code
  for:
  - notes
- id: approve-body
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 159
  has: _delegate(account, delegatee);
  says: delegate acts for the caller directly, with no signature
  for:
  - evidence-2
- id: approve-direct
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a plain address can call approve directly at the block, while the token is paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a plain address can call delegate directly at the block, while the token is paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-bad
  call: '0xbf3f63d8ac133b16d7d50c015036b33219dd8d23'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '999999999999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xf645eedf'
  says: permit with a signature that recovers nothing reverts at the block
  for:
  - notes
- id: unpause-src
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: src/contracts/KpkToken.sol
  line: 139
  has: function unpause() public onlyOwner {
  says: unpause is the owner's to call, so the pause is not permanent
  for:
  - what
- id: team
  source: '0x5af203018e9043f2aaa5622c3f5014b0aa82904c'
  file: src/contracts/KpkToken.sol
  lines:
  - 21
  - 23
  has: kpk's governance token
  says: the verified source names the contract kpk's governance token, by kpk developers
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bf3f63d8, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-19 migration notice on the live kpk token proxy (the removed
    implementation 0x3fda41fb''s copy in use). Permit and delegateBySig recover by the plain ecrecover builtin with
    no ERC-1271 anywhere, so a holder whose account takes real code loses exactly those signed paths, while direct
    approve and delegate provably work live at the block even paused. No unfixed value: the amended EIP-8151 covers
    this card (the losing holder is the one whose wallet would vouch), so it is sweep-eligible. Both readers agree;
    the refuter adds that the owner is a live Gnosis Safe v1.3 proxy and that delegate works for any balance while
    paused.'
- who: "reader-80"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover only with the plain ecrecover builtin (lines 66 and 176), no ERC-1271 is in the code, and approve and delegate ran directly at the block."
  claims: "03cfdf491e28d1e324a6813b9eb4b448281042403000d071cb846913af7a2eee"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover only by the plain ecrecover builtin with no ERC-1271 selector in the code, and direct approve and delegate ran from a plain address at the block"
  claims: "7ecb67bbf8863eefd75dd383635817725075175818f705e8e5bde398d46eb824"
related: []
---

## What happens

This kpk token proxy takes a holder's permit or a direct approve for an approval. A holder whose account takes real code loses permit and signed delegation; the direct calls still work. An EIP-7702 delegation keeps the signed paths; transfers are paused at the block and the owner can unpause.

## Evidence

- [permit](https://etherscan.io/address/0x5af203018e9043f2aaa5622c3f5014b0aa82904c#code) recovers each signature with ECDSA and requires it to equal the named owner.
- [approve](https://etherscan.io/address/0x5af203018e9043f2aaa5622c3f5014b0aa82904c#code) sets the caller's allowance with no signature, and delegate acts for the caller directly.
- The [proxy](https://etherscan.io/address/0xbf3f63d8ac133b16d7d50c015036b33219dd8d23) is the live kpk token: 1,000,000,000 KPK minted, half of it beyond the owner, transfers paused at the block.

## Reviewer notes

### Mechanism

The proxy (EIP-1967 slot -> KpkToken 0x5af203018e9043f2aaa5622c3f5014b0aa82904c) runs the verified KpkToken source with the ERC20Permit and ERC20Votes extensions. permit (ERC20PermitUpgradeable.sol lines 49-72) hashes the named owner's nonce (line 62), recovers with ECDSA.recover (line 66), reverts unless the signer equals the owner (lines 67-69), and sets the allowance (line 71). delegateBySig (VotesUpgradeable.sol lines 165-183) recovers with ECDSA (line 176) and delegates the recovered signer's votes (lines 182-183). ECDSA.recover calls the plain ecrecover builtin (ECDSA.sol line 142), which forwards all gas; no ERC-1271 selector (1626ba7e, 20c13b0b, or the newer OpenZeppelin compiled check) is in the code. Under EIP-8151 a holder whose account takes real code recovers nothing, so both signed paths revert for them; an EIP-7702 delegation still recovers, and the amended text lets the holder's wallet vouch. approve (ERC20Upgradeable.sol line 155) and delegate (VotesUpgradeable.sol line 157) act for msg.sender with no signature; both succeeded from a plain address at the block. At the block the proxy was the live kpk token: 1,000,000,000 KPK (18 decimals) minted, 506,638,657.36 at the owner, transfers paused, the owner able to unpause (KpkToken.sol line 139).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig compare only the ECDSA recovery (their files, lines 66-69 and 176-183); the selectors 1626ba7e and 20c13b0b and the newer OpenZeppelin compiled check are absent from the runtime code.
- Ruled out: a fixed gas amount: the recovery is the plain ecrecover builtin (ECDSA.sol line 142), which forwards all gas; nothing fails without a holder migrating.
- Ruled out: a signature rechecked later: permit and delegateBySig check and use the signature in the same call, so this is a notice, not a rated finding.
- Ruled out: another signed path: permit and delegateBySig are the only recovering functions; the owner-gated functions (mint, unpause, rescueToken, transferAllowlist) check msg.sender.
- Ruled out: an address not in use: the proxy is the live kpk token at the block, supply minted and half beyond the owner; the bare spare copy 0x3fda41fb…8825 was settled as a removal separately.
- Ruled out: a path closed by the pause: the four functions are not pause-gated (approve and delegate succeeded from a plain address at the block), and the owner can unpause (KpkToken.sol line 139).
- Ruled out: the owner's key as this card's subject: the owner functions check msg.sender, not a signature, so the owner's own migration breaks nothing here; the owner is also the largest holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
