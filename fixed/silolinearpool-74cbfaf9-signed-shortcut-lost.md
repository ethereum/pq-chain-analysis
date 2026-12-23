---
id: silolinearpool-74cbfaf9-signed-shortcut-lost
format: 2
title: Test pool token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  name: SiloLinearPool
  code: verified
  code_url: https://etherscan.io/address/0x74cbfaf94a3577c539a9dcee9870a6349a33b34f#code
  copies: 2
  family: 75de4b5b125670b74ace2ffdb3695659
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell pool token holders that permit stops once their account takes real code, and that approve still works.
evidence_level: source
checks:
- id: recover
  source: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: recover-eq
  source: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the signature counts only if the recovered address is the owner named in the call; no ERC-1271 fallback
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-call
  source: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the owner's ECDSA signature
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve-direct
  source: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  line: 149
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shift
  bytecode: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  has: 0b135d3f
  absent: true
  says: nor the selector's shifted form
  for:
  - evidence-1
  - what
- id: name
  call: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  fn: name()(string)
  is: DO NOT USE - Mock Linear Pool
  says: the token names itself a mock pool not for use
  for:
  - evidence-2
  - what
- id: virtual
  call: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  fn: getVirtualSupply()(uint256)
  is: '0'
  says: no pool tokens are held outside the Vault at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  fn: totalSupply()(uint256)
  is: '5192296858534827628530496329220095'
  says: the pool token's total supply at the block
  for:
  - what
- id: vault-bal
  call: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  is: '5192296858534827628530496329220095'
  says: the Balancer Vault holds the whole supply
  for:
  - what
- id: recovery
  call: '0x74cbfaf94a3577c539a9dcee9870a6349a33b34f'
  fn: inRecoveryMode()(bool)
  is: 'true'
  says: the pool is in recovery mode at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-74cbfaf9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer SiloLinearPool (''DO NOT USE - Mock Linear Pool''): permit accepts only the owner''s
    ECDSA signature (no ERC-1271); approve stays open. Virtual supply 0, the Vault holds every pool token. LOW to
    INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "eb1ad3e6c743aaf19c1e03950a9f3407b3abc56ff38c34271a4cd379036f6149"
related: []
---

## What happens

This Balancer test pool's token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve and EIP-7702 delegations keep working. At this block the Vault holds every pool token and the pool is in recovery mode.

## Evidence

- [permit](https://etherscan.io/address/0x74cbfaf94a3577c539a9dcee9870a6349a33b34f#code) accepts only a signature whose ecrecover result equals the owner; approve sets the caller's allowance.
- The [token](https://etherscan.io/address/0x74cbfaf94a3577c539a9dcee9870a6349a33b34f#readContract) is named "DO NOT USE - Mock Linear Pool" and reports a virtual supply of zero and recovery mode on.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) builds the EIP-2612 struct hash with the owner's next nonce and calls _ensureValidSignature (EOASignaturesValidator.sol, lines 46-67), which requires _isValidSignature, then deadline >= block.timestamp, then increments the nonce. _isValidSignature (lines 69-92) runs the ecrecover builtin and accepts only a non-zero result equal to the owner; there is no ERC-1271 branch. permit has no modifier, so neither pause nor recovery mode gates it. On success it calls _approve. approve (ERC20.sol, lines 148-151) sets the caller's own allowance with no signature. At block 26,438,999 the pool is not paused, is in recovery mode, getVault is the Balancer Vault and getPoolId encodes this address; totalSupply equals the Vault's balance and getVirtualSupply is 0, so no account outside the Vault holds pool tokens, and the Vault's pool balances of the two other tokens are 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: _isValidSignature has none (lines 69-92), and neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: an override of permit, approve or _isValidSignature in BalancerPoolToken, NewBasePool, LinearPool or SiloLinearPool: none in the verified source.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: getVault returns the Balancer Vault and getPoolId encodes this address; it is a registered pool of its own, though nobody outside the Vault holds its tokens.
- Ruled out: a rechecked signature: permit is checked in the same call that sets the allowance.
- Ruled out: a pause guard on permit: permit has no modifier (lines 38-46); getPausedState reports not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
