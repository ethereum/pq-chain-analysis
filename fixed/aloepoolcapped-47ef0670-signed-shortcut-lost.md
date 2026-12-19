---
id: aloepoolcapped-47ef0670-signed-shortcut-lost
format: 2
title: ALOE-V1 holders whose accounts take real code lose permit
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
  address: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  name: AloePoolCapped
  code: verified
  code_url: https://etherscan.io/address/0x47ef067043b42a46eabec12a2531b7e6e58adb8e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 133
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-name
  source: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  file: contracts/AloePoolERC20.sol
  line: 7
  has: ERC20Permit("Aloe V1") ERC20("Aloe V1", "ALOE-V1")
  says: the pool's share token is Aloe V1, symbol ALOE-V1, with permit
  for:
  - what
- id: withdraw
  source: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  file: contracts/AloePool.sol
  lines:
  - 209
  - 240
  has: _burn(msg.sender, shares);
  says: withdraw pays a share holder its part of the pool's tokens and burns its shares
  for:
  - notes
- id: supply
  call: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool shares are outstanding at the block, so no holder can use permit yet
  for:
  - what
- id: cap
  call: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  fn: maxTotalSupply()(uint256)
  is: 50000000000000000000
  says: the deposit cap is 5e19 share units, above the zero supply
  for:
  - what
- id: multisig
  call: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  fn: MULTISIG()(address)
  is: '0xf63ff43c9155f25e3272f2b092943333c3db6308'
  says: the immutable address that alone can change the cap or sweep
  for:
  - notes
- id: multisig-code
  code: '0xf63ff43c9155f25e3272f2b092943333c3db6308'
  is: contract
  says: the cap setter is a contract (a multisig), not an empty account
  for:
  - notes
- id: cap-src
  source: '0x47ef067043b42a46eabec12a2531b7e6e58adb8e'
  file: contracts/AloePoolCapped.sol
  line: 35
  has: 'require(totalSupply() <= maxTotalSupply, "Aloe: Pool already full");'
  says: deposit reverts only when the supply would pass the cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47ef0670, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. AloePoolCapped (verified); totalSupply 0 with an open cap, so dormant, whose empty. Refuter agreed; card
    check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ permit requires the ECDSA signer to equal owner, approve direct; totalSupply 0 with an open cap, multisig a contract"
  claims: "4f618e2cdd2c78b129bb0998de9803a57e2bf300b921e1155401b7928f8c5c32"
related: []
---

## What happens

The ALOE-V1 share token of this Aloe pool lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares exist at the block; deposits stay open below the cap.

## Evidence

- [permit](https://etherscan.io/address/0x47ef067043b42a46eabec12a2531b7e6e58adb8e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x47ef067043b42a46eabec12a2531b7e6e58adb8e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 40-58) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 57, which calls the ecrecover builtin, ECDSA.sol line 79) and requires it to equal the named holder (line 58) before _approve sets the allowance. approve (ERC20.sol, lines 130-133) sets the caller's own allowance with no signature, so the same act stays open by a direct call. No function in the source recovers a signature except permit, and neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for a holder whose account has real code, so its permits are refused; a delegated account still recovers. The pool's other functions (deposit, withdraw, rebalance, snipe) take no signature. deposit is capped by maxTotalSupply (AloePoolCapped.sol line 35), which only the immutable MULTISIG can change (line 58); MULTISIG can also sweep tokens other than TOKEN0 and TOKEN1 (lines 41-49). At the block totalSupply is 0 and maxTotalSupply is 5e19, so the pool is dormant with deposits open; MULTISIG is 0xf63ff43c9155f25e3272f2b092943333c3db6308, a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit has no such branch (lines 40-58).
- Ruled out: a gas amount fixed in the code: every STATICCALL in the runtime code is preceded by GAS, so the recovery gets all remaining gas; nothing breaks by itself under EIP-8151.
- Ruled out: another signed function: the source has no other call to ECDSA.recover or ecrecover.
- Ruled out: a template card: this address runs its own code (code hash 0xded43662..., a family of one); the filed card aloepoolcapped-f5f30eaf is another AloePoolCapped deployment with its own state and is not this card.
- Ruled out: the MULTISIG's sweep and setMaxTotalSupply: paths only that fixed address can use, kept off the card.
- Ruled out: not-affected because unused: the address holds no shares at the block, but deposit is open (cap 5e19 above zero supply), so permit becomes usable as soon as anyone deposits; the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
