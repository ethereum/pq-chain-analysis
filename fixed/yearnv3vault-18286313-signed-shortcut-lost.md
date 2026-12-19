---
id: yearnv3vault-18286313-signed-shortcut-lost
format: 2
title: USDS-1 yVault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  name: YearnV3Vault
  code: verified
  code_url: https://etherscan.io/address/0xca78af7443f3f8fa0148b746cb18ff67383cdf3f#code
  proxy_of: '0xca78af7443f3f8fa0148b746cb18ff67383cdf3f'
  copies: 2
  family: 17911193c1017abf77b08e79d3c85968
  upgradeable: 'no'
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d: 1092
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xca78af7443f3f8fa0148b746cb18ff67383cdf3f'
  file: YearnV3Vault.vy
  lines:
  - 382
  - 384
  has: ) == owner, "invalid signature"
  says: permit asserts that the ecrecover result equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xca78af7443f3f8fa0148b746cb18ff67383cdf3f'
  file: YearnV3Vault.vy
  line: 386
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xca78af7443f3f8fa0148b746cb18ff67383cdf3f'
  file: YearnV3Vault.vy
  line: 1868
  has: return self._approve(msg.sender, spender, amount)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: clone
  code: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: clone-target
  bytecode: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  has: ca78af7443f3f8fa0148b746cb18ff67383cdf3f
  says: the clone delegates to the Yearn V3 vault code at 0xca78af74...df3f
  for:
  - notes
- id: no-1271
  bytecode: '0xca78af7443f3f8fa0148b746cb18ff67383cdf3f'
  has: 1626ba7e
  absent: true
  says: the vault code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xca78af7443f3f8fa0148b746cb18ff67383cdf3f'
  has: 20c13b0b
  absent: true
  says: the vault code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0xca78af7443f3f8fa0148b746cb18ff67383cdf3f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the vault code
  for:
  - notes
- id: name
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: name()(string)
  is: USDS-1 yVault
  says: the vault's name at the block
  for:
  - what
- id: version
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: apiVersion()(string)
  is: 3.0.3
  says: the vault runs Yearn V3 vault code version 3.0.3
  for:
  - what
- id: asset
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: asset()(address)
  is: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  says: the vault's asset is USDS
  for:
  - what
  - whose
- id: shares
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: totalSupply()(uint256)
  is: '7692437876243217642638135'
  says: about 7,692,438 shares are outstanding
  for:
  - what
  - whose
- id: debt
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: totalDebt()(uint256)
  is: '8606039082305535343552186'
  says: about 8,606,039 USDS are lent to the vault's strategies
  for:
  - what
  - whose
- id: idle
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: totalIdle()(uint256)
  is: '0'
  says: no USDS counts as idle in the vault
  for:
  - what
  - whose
- id: usds-held
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x182863131f9a4630ff9e27830d945b1413e347e8'
  is: '10000000000000000054'
  says: the vault holds about 10 USDS itself
  for:
  - notes
- id: open-deposit
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: '91393960917694464656447814'
  says: any address may deposit
  for:
  - whose
- id: not-shutdown
  call: '0x182863131f9a4630ff9e27830d945b1413e347e8'
  fn: isShutdown()(bool)
  is: 'false'
  says: the vault is not shut down
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-18286313, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn V3 vault clone (USDS-1 yVault): permit ECDSA only beside approve; 7.69M shares, ~8.61M
    USDS lent. LOW -> INFORMATIONAL PQ-19, liveness, whose users. Refuter agreed.'
related: []
---

## What happens

This Yearn V3 vault, USDS-1 yVault, has lent its 8.6 million USDS of deposits to strategies; a holder approves a spender of its shares by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xca78af7443f3f8fa0148b746cb18ff67383cdf3f#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone of the Yearn V3 vault code (3.0.3) at 0xca78...df3f, named USDS-1 yVault (yvUSDS-1), asset USDS. permit (YearnV3Vault.vy lines 1896-1918) calls _permit (lines 354-389): it rejects a zero owner and an expired deadline, hashes the EIP-2612 Permit struct with the owner's nonce under the vault's domain, asserts that ecrecover equals the owner (lines 382-384), then sets the allowance and bumps the nonce (lines 386-387). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (line 1868) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. At the block the vault has about 7.69 million shares outstanding, about 8.61 million USDS lent to strategies, no idle USDS and about 10 USDS held at its address; it is not shut down and accepts deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _permit calls only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the vault code.
- Ruled out: an address not in use: it had 1,092 transactions in the 90 days to the block and about 7.69 million shares outstanding.
- Ruled out: a fixed gas amount on the recovery: the scan of the vault code found no constant gas on the call to the precompile.
- Ruled out: an upgrade: the clone's 45-byte code fixes the implementation address it delegates to.
- Ruled out: a stored or operator key: the only recovery is compared with the owner named in the permit, the holder itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
