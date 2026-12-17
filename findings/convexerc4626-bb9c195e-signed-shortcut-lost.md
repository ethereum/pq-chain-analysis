---
id: convexerc4626-bb9c195e-signed-shortcut-lost
format: 2
title: steCRVCVX vault share holders whose accounts take real code lose permit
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
  address: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  name: ConvexERC4626
  code: verified
  code_url: https://etherscan.io/address/0xbb9c195e85b097aa485691194cab59d1d646ff70#code
  copies: 1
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
  bytecode: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  file: ConvexERC4626.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  file: ConvexERC4626.sol
  line: 149
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  file: ConvexERC4626.sol
  line: 151
  has: recoveredAddress == owner, "INVALID_SIGNER"
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  file: ConvexERC4626.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  file: ConvexERC4626.sol
  lines:
  - 599
  - 606
  has: _mint(to, shares);
  says: deposit mints shares to any caller that pays the asset, with no access check
  for:
  - what
- id: symbol
  call: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  fn: symbol()(string)
  is: steCRVCVX
  says: the vault's share symbol is steCRVCVX
  for:
  - what
- id: supply
  call: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - what
- id: pool-open
  call: '0xf403c135812408bfbe8713b5a23a04b3d48aae31'
  fn: isShutdown()(bool)
  is: false
  says: the booster the vault deposits into is not shut down
  for:
  - what
- id: booster
  call: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  fn: convexBooster()(address)
  is: '0xf403c135812408bfbe8713b5a23a04b3d48aae31'
  says: the vault deposits into this booster
  for:
  - what
- id: pool-25
  call: '0xf403c135812408bfbe8713b5a23a04b3d48aae31'
  fn: poolInfo(uint256)(address,address,address,address,address,bool)
  args:
  - 25
  is:
  - '0x06325440d014e39736583c165c2963ba99faf14e'
  - '0x9518c9063eb0262d791f38d8d6eb0aca33c63ed0'
  - '0x182b723a58739a9c974cfdb385ceadb237453c28'
  - '0x0a760466e1b4621579a82a39cb56dda2f4e70f03'
  - '0x9710fd4e5ca524f1049ebed8936c07c81b5eab9f'
  - false
  says: pool 25 of the booster is not shut down
  for:
  - what
- id: pid
  call: '0xbb9c195e85b097aa485691194cab59d1d646ff70'
  fn: pid()(uint256)
  is: 25
  says: the vault uses pool 25
  for:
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
- who: r-bb9c195e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ae3ac1885e927ba9c293d5fdd2564cf58146655748df4d9e18ee6070449f5e0f"
related: []
---

## What happens

This steCRVCVX vault lets a share holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares exist at the block, and deposits are open to anyone.

## Evidence

- [permit](https://etherscan.io/address/0xbb9c195e85b097aa485691194cab59d1d646ff70#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbb9c195e85b097aa485691194cab59d1d646ff70#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ConvexERC4626.sol, line 116) requires the deadline not to have passed (line 125), builds an EIP-712 digest with the holder's nonce, recovers the signer with ecrecover on line 149 and requires it to be non-zero and equal to the holder (line 151) before it sets the allowance. No other guard (pause, role) sits on the path. approve (line 68) sets the caller's own allowance with no signature. The allowance permit or approve sets lets a spender move shares with transferFrom or burn them with withdraw and redeem. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The contract is not a proxy and has no owner; totalSupply is 0 at the block, while deposit has no guard and the underlying pool is not shut down, so shares can be minted again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and permit has no such branch (lines 116-157).
- Ruled out: another signed function: permit is the only function in the source that calls ecrecover.
- Ruled out: a closed path: totalSupply is 0, but deposit (line 599) has no access check, and the booster the vault uses reports itself and pool 25 not shut down, so anyone can mint shares and use permit again.
- Ruled out: a rated issue: ecrecover is called by Solidity with all the gas, so no gas amount is fixed in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
