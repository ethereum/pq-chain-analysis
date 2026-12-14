---
id: yearnhbtccrvplus-5337428e-signed-shortcut-lost
format: 2
title: yvCurve-HBTC+ permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval is lost when a holder moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5337428ea483495523fb40a2d8b2f4d607e2eb5d'
  name: YearnHBTCCrvPlus
  code: verified
  code_url: https://etherscan.io/address/0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3#code
  proxy_of: '0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x03c7cf9a445a6fb7bd9340659f2b5f4c7c746814'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 249
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 250
  has: require(_recoveredAddress != address(0) && _recoveredAddress == _owner, 'invalid signature');
  says: permit requires the recovered address to equal the owner, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 135
  - 136
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3'
  has: 1626ba7e
  absent: true
  says: the implementation's code never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: mint-deposit
  source: '0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3'
  file: /Users/shengdading/git/BTC-Plus/contracts/SinglePlus.sol
  line: 85
  has: IERC20Upgradeable(token).safeTransferFrom(msg.sender, address(this), _amount);
  says: what the token holds is deposited by its users when they mint
  for:
  - whose
- id: held
  call: '0x625b7df2fa8abe21b0a976736cda4775523aed1e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5337428ea483495523fb40a2d8b2f4d607e2eb5d'
  is: '1'
  says: the address holds 1 wei of the Yearn HBTC Curve vault token
  for:
  - whose
- id: mint-open
  call: '0x5337428ea483495523fb40a2d8b2f4d607e2eb5d'
  fn: mintPaused()(bool)
  is: 'false'
  says: minting is not paused at the block
  for:
  - what
- id: supply
  call: '0x5337428ea483495523fb40a2d8b2f4d607e2eb5d'
  fn: totalSupply()(uint256)
  is: '1'
  says: the whole supply is 1 wei at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5337428e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Curve HBTC yVault Plus proxy runs an ECDSA-only permit, direct approve
    open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6c41b68d37c4fbdb9c96eb5b59983f958d9ba8e38493ce7d44ccb8ed2b5e1c98"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. Minting is open, but the whole supply is 1 wei.

## Evidence

- [permit](https://etherscan.io/address/0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3#code) recovers the signer with ecrecover and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x2e5d00f84a49d6b22ff1930a3fa23fc30ac8fcb3#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running YearnHBTCCrvPlus. permit (Plus.sol, lines 240-252) builds the EIP-712 digest, recovers it with ecrecover and requires the result to be non-zero and equal to _owner, then calls _approve. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner. approve (ERC20Upgradeable, lines 135-138) sets the allowance for msg.sender with no signature, so the same act stays open by a direct call. Holders deposit the Yearn HBTC Curve vault token through mint (SinglePlus.sol, line 85) and redeem it through redeem; neither takes a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's code holds no 0x1626ba7e selector, and permit has no code-size branch (Plus.sol, lines 249-250).
- Ruled out: a rated issue: nothing here fails under EIP-8151 with nobody migrating; ecrecover gets all forwarded gas, and no signature held by another party is checked later.
- Ruled out: path closed: minting is not paused at the block and the proxy admin and governance are accounts without code, so the token stays usable; the supply is 1 wei, so almost nobody uses it now.
- Ruled out: code identity: the code read at the block at the proxy and at the implementation matches the dossier's code hashes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
