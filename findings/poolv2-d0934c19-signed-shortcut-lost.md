---
id: poolv2-d0934c19-signed-shortcut-lost
format: 2
title: lpUSDC holders whose accounts take real code lose permit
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
  address: '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  name: PoolV2
  code: verified
  code_url: https://etherscan.io/address/0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6#code
  proxy_of: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 927
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  says: the proxy runs PoolV2 at 0x4e85c5b4 at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
- id: approve-live
  call: '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve from any account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  fn: totalSupply()(uint256)
  is: '846975371'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
  - whose
- id: symbol
  call: '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  fn: symbol()(string)
  is: lpUSDC
  says: the token's symbol is lpUSDC
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  is: '927281786'
  says: the pool holds 927.28 USDC
  for:
  - whose
- id: user-liquidity
  call: '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  fn: totalLiquidity()(uint256)
  is: '927278916'
  says: LP holders' liquidity is 927.28 USDC, all but a fraction of a cent of the pool's balance
  for:
  - whose
- id: treasury-lp
  call: '0xd0934c1964249d85e898ace619cfbd7bdbe6b38b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38404469026e336e15477b7650bbe456c700db5d'
  is: '0'
  says: the treasury holds no LP shares, so the liquidity belongs to users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d0934c19, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Toki USDC Pool proxy (lpUSDC), sunset PoolV2 0x4e85c5b4: permit accepts only the holder''s
    ECDSA signature (no ERC-1271); approve stays open. PQ-19 INFORMATIONAL. Refuter agrees. Added after refutation:
    whose = users (pool holds 927.28 USDC against 927.28 USDC of LP liquidity; treasury holds no LP).'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA (lines 64-65) and requires the holder; approve open; whose users: pool USDC 927.28 matches LP liquidity, treasury LP 0"
  claims: "65bdd95cae5692b19692fe7b70af50f53bccd978105ee19e55880d2ed7629d1a"
related: []
---

## What happens

The lpUSDC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x4e85c5b4b5d417eb3845857c7370022d9f12e0d6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to PoolV2 (EIP-1967 slot read at the block), Toki's sunset pool, which inherits Pool and ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, line 47) checks only the deadline (line 56), builds the digest with the holder's nonce, recovers the signer with ECDSA on line 64 and requires it to equal the holder (line 65) before setting the allowance. PoolV2's sunset overrides (transfer, withdrawRemote, callDelta, sendCredit and others revert TokiSunsetting) do not touch permit, approve or _approve, so both are open at the block. approve (ERC20Upgradeable.sol, line 143) sets the caller's own allowance; a call from an arbitrary address returns true at the block. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so that holder's permit signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 47-70).
- Ruled out: another signed function: no other recovery in the source; TokiInvalidSignature in ITokiErrors is only an error declaration.
- Ruled out: the sunset closing permit: PoolV2 overrides only bridge functions; permit and approve are inherited unchanged and approve answers true at the block.
- Ruled out: an unused address: totalSupply() is 846,975,371 base units and the EIP-1967 slot names 0x4e85c5b4 at the block.
- Ruled out: a duplicate: the sibling USDT pool 0x24402148 runs the same implementation and has its own card; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
