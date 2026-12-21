---
id: pendleinfinifisiusd-9f30507c-signed-shortcut-lost
format: 2
title: SY-siUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920'
  name: PendleInfinifiSIUSD
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code
  proxy_of: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  file: contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  file: contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - evidence-1
- id: approve-body
  source: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  file: contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920'
  fn: totalSupply()(uint256)
  is: '31600627423509891168658313'
  says: the token at this proxy has holders' supply
  for:
  - whose
- id: unpaused
  call: '0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: symbol
  call: '0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920'
  fn: symbol()(string)
  is: SY-siUSD
  says: the token's symbol is SY-siUSD
  for:
  - what
- id: team
  source: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  file: contracts/core/StandardizedYield/implementations/InfiniFi/PendleInfiniFisiUSD.sol
  line: 33
  has: contract PendleInfinifiSIUSD is PendleERC4626UpgSYV2
  says: the verified source names the contract as Pendle's SY for infiniFi siUSD
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9f30507c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SY-siUSD (PendleInfinifiSIUSD proxy, implementation 0x0a99b6f0): permit is ECDSA-only, no ERC-1271;
    direct approve still works and the pause blocks neither. Breaks only if a holder moves to real code. LOW to
    INFORMATIONAL, PQ-19 migration notice. Project pendle from the verified contract name; holds 31.6M siUSD (unpriced)
    for holders. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and requires signer==owner (PendleERC20PermitUpg.sol:51-52), no 1271 selector, beside direct approve; proxy in use with 31.6M supply"
  claims: "054be411f745ac36f0d40bf0cae404d1b168e890facd01abaa535a1b6f763784"
related: []
---

## What happens

Pendle's SY-siUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation is PendleInfinifiSIUSD. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 digest, recovers the signer with OpenZeppelin ECDSA.recover (line 51) and requires it to equal owner (line 52) before _approve. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance. Neither isValidSignature selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code, so ECDSA.recover reverts and permit fails for that holder; a delegated account still recovers. At the block the token is not paused and has a supply of 31,600,627 SY-siUSD (18 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation code, and permit has no such branch (lines 36-55).
- Ruled out: an unused address: totalSupply() at this proxy is 31,600,627,423,509,891,168,658,313 base units and paused() is false at the block.
- Ruled out: another signed function: no other function in the source recovers a signature; the SY deposit and redeem paths use no signature.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
