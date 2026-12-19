---
id: vault-d6810a81-signed-shortcut-lost
format: 2
title: Onrail Core LP holders whose accounts take real code lose signed commands
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  name: Vault
  project: onrail
  code: verified
  code_url: https://etherscan.io/address/0xce11dc27df9112c11719e8614f7da3f4501a3e37#code
  proxy_of: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2318607c05c87ad7aa14dca14a819af7de88c911'
value:
  usd: 8596
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and gasless commands stop once their account takes real code; direct calls keep
  working.
evidence_level: source
checks:
- id: impl
  storage: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000001ce11dc27df9112c11719e8614f7da3f4501a3e37'
  says: the proxy runs Vault 0xce11dc27...3e37
  for:
  - what
- id: name
  call: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  fn: name()(string)
  is: Onrail Core LP
  says: the proxy's name is Onrail Core LP
  for:
  - what
- id: supply
  call: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  fn: totalSupply()(uint256)
  is: '774576171529'
  says: LP tokens are in circulation at the block
  for:
  - notes
- id: unpaused
  call: '0xd6810a81d6539b070c8867694bcc6207ce2df461'
  data: '0x0008a11200029293'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000'
  says: 'get1959 with IS_PAUSED and LP_IS_PAUSED returns two zero bytes: pool and LP token are not paused'
  for:
  - what
- id: permit-fn
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/Vault.sol
  lines:
  - 144
  - 155
  has: _permit(owner, spender, value, deadline, v, r, s);
  says: permit sets an allowance from a signature
  for:
  - justification
  - what
- id: permit-match
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/LpToken.sol
  lines:
  - 287
  - 288
  has: Signature.checkSigner(signer, owner);
  says: permit recovers the signer and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/utils/Signature.sol
  line: 63
  has: signer = ecrecover(msgHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: gasless-recover
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/common/Gasless.sol
  line: 65
  has: (msgSender, offset) = _parseCheckRecoverSigner(_gaslessDomainSeparator, data, offset);
  says: a gasless call's sender is the signer recovered from its signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasless-nonzero
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/common/Gasless.sol
  line: 67
  has: require(msgSender != address(0));
  says: a call whose recovery returns no address is refused
  for:
  - what
- id: gasless-direct
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/common/Gasless.sol
  lines:
  - 74
  - 75
  has: msgSender = msg.sender;
  says: without the gasless flag the commands act for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/Vault.sol
  lines:
  - 99
  - 103
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-pull
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/vault/PoolUserOps.sol
  line: 74
  has: _acquireUsdc(owner, assets);
  says: deposits pull the depositor's own USDC into the pool
  for:
  - whose
- id: no-1271
  bytecode: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0xce11dc27df9112c11719e8614f7da3f4501a3e37'
  file: project/contracts/Vault.sol
  line: 5
  has: '@title Onrail Vault'
  says: the contract's title names Onrail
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
- who: r-d6810a81-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). Onrail Core LP (implementation 0xce11dc27) checks
    its LP permit and gasless relayed commands with a plain ecrecover, with no ERC-1271 path; approve and the same
    commands sent directly (exec768 without the gasless flag) still work. Not paused at the block; it holds 8,598.09
    USDC of users'' deposits. The priority-signer path is the separate rotate row and relayer gas limits the separate
    sender-gas-limits card. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover signer == owner (LpToken.sol:287-288), gasless runs as recovered signer (Gasless.sol:65-67); approve and unflagged commands act for msg.sender"
  claims: "850f08821f4b6fdfaf82d394ef728ef4027eb2a44f731b815f7ec3516b0749f3"
related: []
---

## What happens

Onrail Core LP lets a holder approve by an ECDSA-signed permit and send its commands gaslessly through a relayer, or make the same calls itself. A holder whose account takes real code loses both signed ways; direct calls keep working, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit and gasless commands](https://etherscan.io/address/0xce11dc27df9112c11719e8614f7da3f4501a3e37#code) recover the signer with ecrecover; permit requires the holder, a gasless call acts as the signer.
- [Direct calls](https://etherscan.io/address/0xce11dc27df9112c11719e8614f7da3f4501a3e37#code) such as approve, or the same commands sent unsigned, act for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs Vault 0xce11dc27...3e37. permit (Vault.sol 144-155) calls _permit (LpToken.sol 269-292): it builds the EIP-712 digest, recovers the signer with Solidity ecrecover (Signature.sol line 63) and requires it to equal the owner (lines 287-288) before setting the allowance. exec768 dispatches commands; _dispatchGasless (Gasless.sol 60-80) reads a flag byte: when set, the signer recovered from the signature becomes the message sender (line 65; a zero signer is refused, line 67), otherwise msg.sender is (lines 74-75). User commands (claim, request deposit or redemption, LP transfer, approve, permit, allowance) act for that sender. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permit and gasless signatures are refused; a delegated account still recovers. The same holder keeps approve (Vault.sol 99-103), transfer, requestDeposit, claimDeposits, requestRedemption and claimRedemptions as direct calls, and the same commands through exec768 with the flag unset. Neither ERC-1271 selector is in the implementation. At the block the pool and the LP token are not paused (IS_PAUSED and LP_IS_PAUSED read 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and _permit and _parseCheckRecoverSigner have no such branch.
- Ruled out: a rated issue: no signature another party holds is checked later here; a holder that migrates only loses its own shortcuts, and the direct calls do the same acts.
- Ruled out: the priority-redemption signature (PoolUserOps.sol 142-172) is the priority signer's key, a separate row; the relayer's tight gas limit is the separate card vault-d6810a81-sender-gas-limits.
- Ruled out: USDC's permit inside requestDeposit with permit is USDC's own check, and a failed one is ignored (Management.sol 108-112); the direct requestDeposit after an approve still works.
- Ruled out: admin, operator and manager keys can also sign gasless commands; they too keep the direct path through exec768 with the flag unset. Not rated here.
- Ruled out: an unused address: the proxy has a name, a supply of 774,576,171,529 base units and 805,074,324,178 in totalAssets at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
