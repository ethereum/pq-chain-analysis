---
id: popsiclev3optimizer-ba380298-signed-shortcut-lost
format: 2
title: Popsicle UST/USDT vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  name: PopsicleV3Optimizer
  code: verified
  code_url: https://etherscan.io/address/0xba38029806abe4b45d5273098137ddb52da8e62f#code
  copies: 5
  family: d869968cb5a8578e5a3b2f98b6534aa3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  file: PopsicleV3Optimizer.sol
  line: 1558
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  file: PopsicleV3Optimizer.sol
  line: 1575
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  file: PopsicleV3Optimizer.sol
  line: 1576
  has: require(signer == owner, "IS");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  file: PopsicleV3Optimizer.sol
  lines:
  - 1355
  - 1356
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: deposit
  source: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  file: PopsicleV3Optimizer.sol
  lines:
  - 2254
  - 2290
  has: _mint(to, shares);
  says: deposit mints shares to the depositor's chosen address
  for:
  - what
- id: supply
  call: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - what
- id: name
  call: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  fn: name()(string)
  is: Popsicle LP V3 UST/USDT
  says: the share token is Popsicle LP V3 UST/USDT
  for:
  - what
- id: unpaused
  storage: '0xba38029806abe4b45d5273098137ddb52da8e62f'
  slot: '0x10'
  is: '0x000000000001fbc8c8fbc8782036d26da9cf36613c04b3618f50c07b07768844'
  says: 'slot 16 holds strategy, tickLower, tickUpper, initialized = 1 and _paused = 0: the vault is initialized
    and not paused'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba380298, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PopsicleV3Optimizer vault (verified): permit recovers with ECDSA and requires signer == owner,
    no ERC-1271 or code-size path; approve does the same act directly. Re-rated LOW -> INFORMATIONAL PQ-19. Zero
    shares at the block, but deposits stay open (not paused, the strategy''s cap is the maximum, governance a live
    account): dormant, not retired; nothing in the proxy table runs it, so this address is the vault itself. Refuter
    agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA signer == owner (PopsicleV3Optimizer.sol:1575-1576), no 1271 selector; approve direct (1355); supply 0 but unpaused and deposit can mint"
  claims: "688e4b6036d85fab26c54b15b5d64e2532dbd89e8f33956ea2e23dc7ff59cdc7"
related: []
---

## What happens

This Popsicle vault lets a share holder approve by ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block the vault has no shares at all, so no holder is affected until a new deposit.

## Evidence

- [permit](https://etherscan.io/address/0xba38029806abe4b45d5273098137ddb52da8e62f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xba38029806abe4b45d5273098137ddb52da8e62f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (PopsicleV3Optimizer.sol, line 1558) builds the EIP-712 digest, recovers the signer through ECDSA.recover (line 1575, which calls ecrecover at line 1044) and requires it to equal the owner (line 1576) before setting the allowance. approve (line 1355) sets the caller's own allowance with no signature. No isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permit is refused; approve still works. totalSupply is 0 at block 26,438,999: no shares exist now; deposit (line 2254) can mint new ones while the vault is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: another signed function: the only recovery in the source is permit's call to ECDSA.recover.
- Ruled out: an unused address: totalSupply() is 0 at the block, but the vault is not paused (storage slot 16 packs strategy, the two ticks, initialized = 1 and _paused = 0), so deposit still mints shares to anyone.
- Ruled out: the four other addresses with this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
