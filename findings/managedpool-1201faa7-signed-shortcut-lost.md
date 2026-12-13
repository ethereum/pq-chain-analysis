---
id: managedpool-1201faa7-signed-shortcut-lost
format: 2
title: ManagedPool permit stops for holders whose accounts take real code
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
  address: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  name: ManagedPool
  code: verified
  code_url: https://etherscan.io/address/0x1201faa7258a48b820619dd57cd8fdeb25d49b2c#code
  copies: 2
  family: be64b81fa85dc7bc14552f0711ba8d1a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  lines:
  - 51
  - 53
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
    _approve(owner, spender, value);
  says: permit checks the owner's signature and then sets the allowance
  for:
  - justification
  - what
- id: ecrecover-src
  source: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover builtin, not asked through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: owner-match-src
  source: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the recovered address must be non-zero and equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-length-src
  source: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 74
  has: _require(signature.length == 65, Errors.MALFORMED_SIGNATURE);
  says: the signature must be 65 bytes, so only an ECDSA (v, r, s) signature is accepted
  for:
  - notes
- id: deadline-src
  source: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 61
  has: _require(deadline >= block.timestamp, Errors.EXPIRED_SIGNATURE);
  says: the permit deadline must not have passed
  for:
  - notes
- id: nonce-src
  source: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 66
  has: _nextNonce[account] += 1;
  says: a used signature is cancelled by bumping the owner's nonce
  for:
  - notes
- id: approve-fn
  selector: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - evidence-2
  - what
- id: approve-src
  source: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  line: 149
  has: _approve(msg.sender, spender, amount);
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: paused
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: getPausedState()(bool,uint256,uint256)
  is:
  - false
  - 1674420911
  - 1677012911
  says: the pool is not paused and its pause window ended in January 2023
  for:
  - what
- id: supply
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool token exists at the block, so there is no holder
  for:
  - what
- id: recovery
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: inRecoveryMode()(bool)
  is: 'true'
  says: the pool is in recovery mode at the block
  for:
  - what
- id: swaps
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: getSwapEnabled()(bool)
  is: 'false'
  says: swaps are disabled at the block
  for:
  - notes
- id: allowlist
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: getMustAllowlistLPs()(bool)
  is: 'true'
  says: the LP allowlist is enabled
  for:
  - notes
- id: owner
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: getOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool's owner is the zero address
  for:
  - notes
- id: impl-slot
  storage: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - upgradeable
- id: no-upgrade
  bytecode: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  has: 3659cfe6
  absent: true
  says: no upgradeTo(address) selector is in the code
  for:
  - upgradeable
- id: vault-bpt
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  is: '0'
  says: the Vault holds none of the pool token
  for:
  - notes
- id: domain
  call: '0x1201faa7258a48b820619dd57cd8fdeb25d49b2c'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4154c3ba11b16513a53c784ea75ed560b393c2f828ffa2ac82a02570159872b2'
  says: the EIP-712 domain separator the permit signature is checked against is live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1201faa7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ManagedPool''s BPT permit recovers with ecrecover and compares with the named owner, with no
    ERC-1271 call, beside a direct approve that stays open: a holder loses only the signed way, and only by moving
    its own account to real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-19). The pool is dormant at
    the block (supply 0, recovery mode on, owner 0x0) but the permit path is ungated, so the card says both and
    is filed under the file-everything rule. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit 38-54) recovers with ecrecover and compares with the named owner (EOASignaturesValidator 91), no 1271 selector; approve (ERC20 148-151) stays; pool dormant at supply 0, recovery mode on"
  claims: "0465ce122dbf71a7bf344294ef233951dd0de9b70dc04a6d52074ec3052baef2"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: permit recovers with ecrecover, requires equality with the owner, its _approve has no pause or recovery gate, and supply 0 with recovery mode states the dormant pool."
  claims: "0465ce122dbf71a7bf344294ef233951dd0de9b70dc04a6d52074ec3052baef2"
related: []
---

## What happens

The pool's token lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Permit is live and ungated; the pool is dormant: no supply at the block, recovery mode on, no holder today.

## Evidence

- [permit](https://etherscan.io/address/0x1201faa7258a48b820619dd57cd8fdeb25d49b2c#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x1201faa7258a48b820619dd57cd8fdeb25d49b2c#code) sits beside permit, so a holder can still set an allowance by calling it directly.

## Reviewer notes

### Mechanism

permit is ERC20Permit's (ERC20Permit.sol:38-54), inherited through BalancerPoolToken into BasePool and so into ManagedPool. It hashes the EIP-2612 Permit struct with the owner's nonce and calls _ensureValidSignature (EOASignaturesValidator.sol:46-67), whose guards are: the signature is 65 bytes long (line 74), the recovered address is non-zero and equals the owner argument (line 91), the deadline has not passed (line 61), and the nonce is bumped (line 66). The recovery is the ecrecover builtin; there is no ERC-1271 call anywhere in the verified source, so an account with real code is never asked. permit then calls _approve (ERC20.sol:300-307), which only writes _allowances[owner][spender] and emits Approval: no pause, allowlist or recovery-mode check on the way, so the signed path is live whatever the pool's state. approve (ERC20.sol:148-151) sets the same allowance for msg.sender, so the direct path stays open. State at block 26,438,999: getPausedState() false with the pause window ended at 1674420911, totalSupply() 0, inRecoveryMode() true, getSwapEnabled() false, getMustAllowlistLPs() true, getOwner() 0x0, and the Vault holds 0 of the pool token, so no BPT exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and the verified source has no isValidSignature call.
- Ruled out: a pause, allowlist or recovery-mode gate on permit: it reaches _approve directly, the pool's whenNotPaused modifiers sit on its settings functions, getPausedState() is false and the pause window ended in January 2023.
- Ruled out: a fixed gas amount for the recovery: the source calls the ecrecover builtin, and the runtime code passes GAS to the STATICCALL that follows the 32-byte return check, so no 3,000-gas cap.
- Ruled out: a second signed path in this code: the study's scanner counts one ecrecover call, the permit's, and the source has a single _isValidSignature.
- Ruled out: a proxy or an upgrade: both EIP-1967 slots are zero, no upgradeTo selector is in the code, and the address holds real code, so the permit path cannot be removed by an upgrade.
- Ruled out: a holder who loses something else: totalSupply() is 0 at the block and the Vault holds no BPT, so no holder exists today; the notice is filed anyway, as the registry files an address that holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
