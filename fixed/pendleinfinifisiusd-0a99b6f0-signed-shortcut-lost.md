---
id: pendleinfinifisiusd-0a99b6f0-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit on this idle share token
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  name: PendleInfinifiSIUSD
  code: verified
  code_url: https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code
  copies: 2
  family: 514b24699f122aedeb35f970e2d50abc
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve from the holder's own address once the holder's account takes real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  file: contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  file: contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: a holder can set an allowance by calling approve from its own address
  for:
  - action
  - justification
- id: deposit-no-gate
  source: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  file: contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 46
  - 60
  has: _mint(receiver, amountSharesOut);
  says: deposit has no owner or initializer gate and mints shares to the receiver
  for:
  - evidence-2
  - what
  - whose
- id: deposit-open
  call: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  fn: deposit(address,address,uint256,uint256)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0xDBDC1Ef57537E34680B898E1FEBD3D68c7389bCB'
  - '1'
  - '0'
  reverts_with: '0xfb8f41b20000000000000000000000000a99b6f01284be43d798c03a8834a6363511ac0400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: a deposit of 1 siUSD passes every gate here and stops only at the caller's siUSD allowance
  for:
  - evidence-2
  - what
  - whose
- id: not-paused
  call: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  fn: paused()(bool)
  is: 'false'
  says: transfers and mints are not paused
  for:
  - evidence-2
  - what
- id: supply-zero
  call: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at this address
  for:
  - what
- id: name-empty
  call: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  fn: name()(string)
  is: ''
  says: the token was never named here
  for:
  - what
- id: owner-zero
  call: '0x0a99b6f01284be43d798c03a8834a6363511ac04'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner, so nobody can pause it
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a99b6f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: reopened: ''no holder can have a permit here'' is false; deposit at this address is ungated and
    unpaused, so anyone can mint its shares and use permit; it should stay as a dormant permit notice that states
    zero supply and no use, not be removed (the card was edited after this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x0a99b6f0 is the Pendle-named infiniFi siUSD SY implementation behind proxy 0x9f30507c (a row
    of its own). It was proposed as not affected; the refuter showed deposit is open here (no owner, not paused,
    eth_call passes every check but the allowance), so anyone can hold its shares and use its ECDSA-only permit,
    with no ERC-1271 path. Idle: no supply, name or owner. PQ-19, INFORMATIONAL (re-rated from LOW). Author corrected
    after the refuter''s objection.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA.recover and requires signer==owner with no ERC-1271 path (PendleERC20PermitUpg.sol:51-52); approve is the direct path; all node checks ok"
  claims: "f45f5a53ef34ccaffa1e11729b5f68cb0f0938ef6e01c7b197a6db491ede3d19"
related: []
---

## What happens

This share token has no supply, name or owner, but it is not paused and anyone can still deposit and receive its shares. Its permit accepts only an ECDSA signature, so a holder whose account takes real code cannot use it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [deposit](https://etherscan.io/address/0x0a99b6f01284be43d798c03a8834a6363511ac04#code) has no owner or initializer gate and mints shares to any receiver; the token is not paused.

## Reviewer notes

### Mechanism

permit (PendleERC20PermitUpg.sol lines 36-55) hashes the EIP-712 Permit struct, recovers the signer with ECDSA.recover (line 51) and requires signer == owner (line 52) before _approve; there is no isValidSignature call anywhere in the source. approve (PendleERC20Upg.sol lines 144-148) lets the holder set an allowance from its own address. This address is the implementation behind proxy 0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920 and was never initialized (name empty, owner zero, supply zero, initialize reverts), but deposit (SYBaseUpg.sol lines 46-62) is guarded only by nonReentrant (status is not 2), the token list (iUSD, siUSD, USDC) and a non-zero amount, then mints shares to the receiver; _beforeTokenTransfer is whenNotPaused and paused() is false. Owner is zero, so nobody can pause it. An eth_call of deposit with 1 siUSD reaches siUSD transferFrom and fails only on allowance, so a depositor that approved siUSD becomes a holder whose permit uses ECDSA.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: unused implementation: this address was never initialized, but its deposit is open and unpaused (eth_call with 1 siUSD fails only on the siUSD allowance, with 0 only on SYZeroDeposit), so holders can arise here; the card states its idle state.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (PendleERC20PermitUpg.sol lines 36-55).
- Ruled out: a rated issue: permit is the holder's own fresh act, not a signature another party already holds; no replay for this code family; the recovery forwards all gas through ECDSA.recover.
- Ruled out: the proxy 0x9f30507c264cc6eb5be35b18ff9ad7b4539aa920 runs this code with its own state and supply; it needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
