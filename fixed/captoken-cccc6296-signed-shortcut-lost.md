---
id: captoken-cccc6296-signed-shortcut-lost
format: 2
title: cUSD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcccc62962d17b8914c62d74ffb843d73b2a3cccc'
  name: CapToken
  project: cap-labs
  code: verified
  code_url: https://etherscan.io/address/0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97#code
  proxy_of: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 2525
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell cUSD holders whose accounts will take real code to call approve instead of signing permits; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0xcccc62962d17b8914c62d74ffb843d73b2a3cccc'
  fn: symbol()(string)
  is: cUSD
  says: the token at this address is cUSD and is initialized
  for:
  - what
- id: supply
  call: '0xcccc62962d17b8914c62d74ffb843d73b2a3cccc'
  fn: totalSupply()(uint256)
  is: '56509411478244835802778271'
  says: 56,509,411.48 cUSD are in supply
  for:
  - what
  - whose
- id: impl
  storage: '0xcccc62962d17b8914c62d74ffb843d73b2a3cccc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  says: the proxy runs CapToken 0xbdaa3408
  for:
  - what
- id: stcusd-symbol
  call: '0x88887be419578051ff9f4eb6c858a951921d8888'
  fn: symbol()(string)
  is: stcUSD
  says: 0x88887be4…8888 is the stcUSD vault
  for:
  - whose
- id: stcusd-holds
  call: '0xcccc62962d17b8914c62d74ffb843d73b2a3cccc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88887be419578051ff9f4eb6c858a951921d8888'
  is: '55150724333770317767386724'
  says: the stcUSD vault holds 55,150,724.33 cUSD
  for:
  - whose
- id: stcusd-supply
  call: '0x88887be419578051ff9f4eb6c858a951921d8888'
  fn: totalSupply()(uint256)
  is: '50540158947161174867120618'
  says: 50,540,158.95 stcUSD shares are held by depositors
  for:
  - whose
- id: permit
  source: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit recovers the signer and reverts unless it equals the holder named in the call, then sets that holder's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97'
  file: CapToken.sol
  line: 8
  has: '@author kexley, Cap Labs'
  says: 'the verified source names the team: @author kexley, Cap Labs'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cccc6296, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (cap USD proxy of the removed CapToken 0xbdaa...1b97): OZ permit, ECDSA
    only, no ERC-1271, beside approve (not paused); 56.5M cUSD, mostly in the stcUSD vault for depositors (users).
    INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team cap-labs rests on `team`: contracts/token/CapToken.sol lines 8-8: /// @author kexley, Cap Labs"
  claims: "fd34a79a1a56b2616d49d7b662deaf9385c5136bcf17ff60f9073240258883dc"
related: []
---

## What happens

cap USD (56.5M cUSD in supply) lets a holder approve a spender by calling approve or by signing a permit. A permit counts only if the ECDSA signer is the holder; there is no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0xbdaa34082f1a1a3c32190a672bc9dd1b69791b97#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The ERC-1967 proxy delegates to CapToken 0xbdaa3408 (UUPS, Vault, OpenZeppelin 5 ERC20PermitUpgradeable). permit (ERC20PermitUpgradeable.sol lines 55-70) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, calls ECDSA.recover (plain ecrecover with no fixed gas amount, ECDSA.sol line 148) and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then sets the allowance. approve (ERC20Upgradeable.sol lines 143-147) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the implementation's code. At the block: symbol cUSD, totalSupply 56,509,411.48 cUSD, not paused, implementation slot 0xbdaa3408 (unchanged at block 26,538,999). The staked vault stcUSD 0x88887be4 holds 55,150,724.33 cUSD for its depositors (stcUSD supply 50,540,158.95).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve, burn and redeem, none of which takes a signature (Vault.sol mint, burn and redeem take no signature).
- Ruled out: the implementation 0xbdaa3408 as its own row: it disables initializers in its constructor and is used only behind this proxy (removed in review #148).
- Ruled out: the held value as the exposure: the tool's 2,525 USD is what the proxy address holds itself; holders' money is the cUSD supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
