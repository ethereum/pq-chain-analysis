---
id: pendleerc4626noredeemnodepositupgsy-b7a5a199-signed-shortcut-lost
format: 2
title: SY-alUSD holders whose accounts take real code lose permit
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
  address: '0xb7a5a19946d58dca8fd106b6aaf799db680ea017'
  name: PendleERC4626NoRedeemNoDepositUpgSY
  code: verified
  code_url: https://etherscan.io/address/0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc#code
  proxy_of: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Upg.sol
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of the caller, read from _msgSender(), without a signature
  lines:
  - 144
  - 146
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb7a5a19946d58dca8fd106b6aaf799db680ea017'
  fn: totalSupply()(uint256)
  is: '5164297552028479367'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xb7a5a19946d58dca8fd106b6aaf799db680ea017'
  fn: symbol()(string)
  is: SY-alUSD
  says: the token's symbol is SY-alUSD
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
- who: r-b7a5a199, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-alUSD proxy (implementation 0x1992a697): OpenZeppelin ECDSA-only permit, no ERC-1271; approve
    sets the same allowance directly. INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (PendleERC20PermitUpg.sol:51-52), no 1271 selector; approve (PendleERC20Upg.sol:144-146) remains; supply nonzero"
  claims: "a7267eafd81a1a41108777d796e4c751c7f20555891a7d2fa32669b7f4dcd2f1"
related: []
---

## What happens

The SY-alUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1992a697d71cec7e210d4b28e0e67a3c46cd7dfc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy for PendleERC4626NoRedeemNoDepositUpgSY. permit (PendleERC20PermitUpg.sol, lines 36-55) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA on line 51 and requires it to equal the holder on line 52 before setting the allowance. It has no pause modifier. approve (PendleERC20Upg.sol, line 144) sets the caller's own allowance. Nothing in the implementation calls the holder's account: neither isValidSignature selector is in its code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function: no other line of the Pendle SY sources recovers a signature.
- Ruled out: an unused address: totalSupply() through this proxy is 5,164,297,552,028,479,367 base units and paused() is false.
- Ruled out: a rated issue: permit forwards all gas to the recovery and nobody else holds a permit to act on later; a stale permit only lapses.
- Ruled out: the implementation 0x1992a697 itself: it is its own row; this card covers the proxy and its holders only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
