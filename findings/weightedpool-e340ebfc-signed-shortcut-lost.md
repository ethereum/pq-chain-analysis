---
id: weightedpool-e340ebfc-signed-shortcut-lost
format: 2
title: Balancer pool token holders who take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit stops only for a holder whose account takes real code; a direct approve does the same act
  and still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  name: WeightedPool
  project: balancer
  code: verified
  code_url: https://etherscan.io/address/0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e#code
  copies: 9
  family: 7c98bb6f348c4b9d09e44e66662b5568
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that a direct approve still works.
evidence_level: source
checks:
- id: name
  call: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  fn: name()(string)
  is: Balancer 50BADGER-50rETH
  says: the token's name on chain names Balancer
  for:
  - project
- id: author
  source: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  file: '@balancer-labs/v2-pool-utils/contracts/BalancerPoolToken.sol'
  line: 23
  has: '@author Balancer Labs'
  says: the verified source names Balancer Labs as the author
  for:
  - project
- id: supply
  call: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  fn: totalSupply()(uint256)
  is: '8858118747538846078'
  says: '8.86 pool tokens are outstanding at the block: the token is in use'
  for:
  - evidence-3
  - what
  - whose
- id: vault
  call: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  fn: getVault()(address)
  is: '0xBA12222222228d8Ba445958a75a0704d566BF2C8'
  says: the pool token's vault is Balancer's Vault
  for:
  - evidence-3
- id: pool-tokens
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPoolTokens(bytes32)(address[],uint256[],uint256)
  args:
  - '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e000200000000000000000396'
  is:
  - - '0x3472a5a71965499acd81997a54bba8d852c6e53d'
    - '0xae78736cd615f374d3085123a210448e74fc6393'
  - - '417356304425170795906'
    - '48050497561549301'
  - '26390840'
  says: the Vault holds 417.36 BADGER and 0.048 rETH for this pool, last changed in block 26,390,840
  for:
  - evidence-3
  - what
  - whose
- id: permit-sel
  selector: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code carries permit
  for:
  - what
- id: approve-sel
  selector: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  fn: approve(address,uint256)
  says: the deployed code carries approve
  for:
  - evidence-2
  - what
- id: permit-check
  source: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the signature of the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - notes
- id: recover
  source: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with plain ecrecover
  for:
  - evidence-1
  - what
- id: recover-owner
  source: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the recovered address must be the owner named, or the check fails
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 149
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: full-gas
  bytecode: '0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e'
  has: 6020604051602081039080840390855afa15
  says: the precompile is called with all gas, not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe340ebfc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A live Balancer weighted-pool token (not a proxy; both EIP-1967 slots zero): its permit recovers
    the holder with ECDSA and reverts unless it equals the owner named in the call, and approve sets the same allowance
    for any caller with no signature; neither ERC-1271 selector is in the runtime code. PQ-19, INFORMATIONAL from
    LOW: only the signed shortcut is lost, by the holder moving its own account to real code. It is in use: 8.86
    pool tokens outstanding, registered in Balancer''s Vault, which holds 417.36 BADGER and 0.048 rETH for it. The
    study records no replay for this code, so nothing on the card rests on one. Refuter agreed with no objection,
    having confirmed a real permit succeeds and the same signature naming another owner reverts BAL#504.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with plain ecrecover and requires the recovered address to equal the owner named in the call (EOASignaturesValidator.sol 88-91), approve sets the caller's own allowance (ERC20.sol 148-151), no ERC-1271 branch exists, and the pool is live with 8.86 tokens outstanding"
  claims: "0a80c8c0439ca15ef72a99749d3af4300e2da1c047cbf5595ce4d27582decb5f"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-ran clean: permit recovers with plain ecrecover and must equal the owner named (EOASignaturesValidator.sol:88,91), no 1626ba7e selector, and direct approve (ERC20.sol:148) survives real code"
  claims: "0a80c8c0439ca15ef72a99749d3af4300e2da1c047cbf5595ce4d27582decb5f"
related: []
---

## What happens

This live Balancer pool token lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code can no longer recover to itself, so permit fails; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e#code) recovers the signer with ecrecover and requires it to be the owner named in the call.
- [approve](https://etherscan.io/address/0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e#code) sets the caller's own allowance and takes no signature.
- [The pool](https://etherscan.io/address/0xe340ebfcaa544da8bb1ee9005f1a346d50ec422e#code) is live: 8.86 tokens outstanding, and the Balancer Vault holds 417 BADGER and 0.05 rETH for it.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 38-54) builds the EIP-712 Permit digest with the owner's nonce, calls _ensureValidSignature for the owner named in the call (line 51) and, when it passes, sets that owner's allowance for the spender (line 53). _ensureValidSignature (EOASignaturesValidator.sol lines 46-67) hashes the struct, requires _isValidSignature (line 54), checks the deadline and advances the owner's nonce. _isValidSignature (lines 69-92) requires a 65-byte signature, splits it into v, r and s, calls plain ecrecover (line 88) and returns true only when the result is not zero and equals the account (line 91). No branch asks a contract account through ERC-1271. approve (ERC20.sol lines 148-151) sets the caller's own allowance with no signature, and BalancerPoolToken does not override it, so a holder with real code keeps the same act by a direct call. The token is a live Balancer weighted pool: 8.86 pool tokens are outstanding, the pool is registered in Balancer's Vault, and the Vault holds 417.36 BADGER and 0.048 rETH for it, last changed in block 26,390,840. The contract is not a proxy, not upgradeable and has no admin; it was not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and the signature check takes 65 bytes and calls ecrecover directly.
- Ruled out: a fixed gas amount on the way to the recovery: the runtime code reaches the precompile through Solidity's plain sequence (GAS, STATICCALL), which forwards all gas.
- Ruled out: another signed function on this contract: the source calls ecrecover once, in the shared signature helper, and only permit uses it here; the Vault's signed swaps are the Vault's own contract, not this one.
- Ruled out: a loss for the holder: approve sets the same allowance by a direct call, so nothing is locked and the notice is liveness only.
- Ruled out: a signature checked again after another party relied on it: a permit sets the allowance in the same call that checks the signature.
- Ruled out: the address not being in use: it is a live pool with 8.86 tokens outstanding, registered in the Vault, whose balances last changed in block 26,390,840; the other addresses that run this code are their own rows, not this card's.
- Ruled out: a replay: the study recorded no replay for this code, so nothing here is claimed from one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
