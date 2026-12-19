---
id: stabilitypool-v3-0d3af830-signed-shortcut-lost
format: 2
title: Harbor pool's permit stops for depositors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving their account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  name: StabilityPool_v3
  code: verified
  code_url: https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code
  proxy_of: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  copies: 4
  family: 8f452167ea7c9832e969c35391ce3455
  upgradeable: 'yes'
  admin: '0x9babfc1a1952a6ed2cac1922bffe80c0506364a2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell depositors that permit stops for accounts that take real code; a direct approve call keeps working,
  as does an EIP-7702 delegation.
evidence_level: source
checks:
- id: surface
  source: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  file: src/minter/StabilityPool_v3.sol
  line: 848
  has: allowance, approve, permit, nonces, DOMAIN_SEPARATOR
  says: the pool's approve, permit, nonces and domain separator come from Solady's ERC20
  for:
  - what
- id: permit-ec
  source: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signature with the ecrecover precompile, giving it all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve is a public function on the share token
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 202
  - 203
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the allowance it computes from the caller's own address
  for:
  - evidence-2
- id: permit-sel
  selector: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: approve-sel
  selector: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - what
- id: no-1271
  bytecode: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-1271-shifted
  bytecode: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  has: 0b135d3f
  absent: true
  says: the deployed code holds no shifted-form ERC-1271 selector constant either
  for:
  - notes
- id: deposit-in
  source: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  file: src/minter/StabilityPool_v3.sol
  line: 453
  has: IERC20(ASSET_TOKEN).safeTransferFrom(sender, address(this), assetsDeposited);
  says: a deposit pulls the pool's asset token from the sender
  for:
  - notes
- id: mint-out
  source: '0x5cd7484902341a8c1404469e27c94ce185c3cfc9'
  file: src/minter/StabilityPool_v3.sol
  line: 482
  has: emit Transfer(address(0), receiver, assetsDeposited);
  says: the deposit credits the receiver's balance as a mint of the share token
  for:
  - notes
- id: supply
  call: '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  fn: totalSupply()(uint256)
  is: 0
  says: the share token had no supply at this address
  for:
  - evidence-3
  - what
- id: floor
  call: '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  fn: MIN_TOTAL_ASSET_SUPPLY()(uint256)
  is: 1000000000000000000
  says: 'the pool''s minimum supply: one deposit of this size reopens the pool'
  for:
  - notes
- id: ds
  call: '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x93161baed28abe630b27a3c36c9e798e2335644bd0e989dbdc51066955bfdbc2'
  says: the deployed pool computes permit's domain separator
  for:
  - notes
- id: name
  call: '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  fn: name()(string)
  is: 'Harbor stability pool: haEUR (hsSTETH)'
  says: the pool names itself a Harbor stability pool
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  is: 0
  says: the pool holds no ETH at the block
  for:
  - notes
- id: asset-token
  call: '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  fn: ASSET_TOKEN()(address)
  is: '0x8415371e36bee02b99059c30049f4bbfe8e55785'
  says: the address of the asset token the pool's deposits pull in
  for:
  - notes
- id: asset-balance
  call: '0x8415371e36bee02b99059c30049f4bbfe8e55785'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d3af830c0ac64047a69950fd7be543d89d3b2dd'
  is: 0
  says: the pool held none of its asset token at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d3af830-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StabilityPool v3 (verified implementation behind this proxy): the pool''s share token (a Solady
    ERC20) takes approvals by EIP-2612-style permit beside a direct approve call, so a holder loses only the signed
    path, and only by moving their own account to real code (an EIP-7702 delegation still recovers) — PQ-19, INFORMATIONAL
    (the row was LOW): the migration-notice shape, nothing locked. The share token''s supply is 0 at the block (call
    check), so no depositor is affected today; deposit has no pause and one deposit reaching the 1e18 minimum-supply
    floor reopens the pool — the card states this state. No ERC-1271 selector (final, legacy, or OZ-5.6 shifted
    form) is in the deployed implementation, and permit gives the precompile all remaining gas, so nothing fails
    with nobody migrating; the study lists no replay for this family. The card rests on code, not usage: no signature
    recovery is on record for this family and the token''s event logs were unreadable through the gateway, so whether
    any permit ever ran here is unknown — the card says so. Refuters: both agreed with no objections (the first
    re-running the bare ecrecover with all gas, the owner comparison, the absent ERC-1271 selector, the direct approve
    through the proxy and the 0 supply/ETH; the second re-checking the single ecrecover + owner-compare, the absent
    ERC-1271 branch, the signature-free approve, the EIP-1967 slot and the DOMAIN_SEPARATOR computing correctly
    at the block); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with the ecrecover precompile and reverts unless it returns the owner (ERC20.sol:448,454); approve stores the caller's allowance (202-203); no 1271 path; every check re-ran ok"
  claims: "2f4acbbf5a55d244768f40ca259125d1cf95be80ee1f1f956468607fd0702e29"
related: []
---

## What happens

The pool is an ERC20 token: a holder approves a spender by signed permit or direct approve call. Permit recovers the owner's signature and reverts unless it returns the owner. A holder whose account takes real code loses permit and keeps the direct approve; the token had no supply at the block.

## Evidence

- [Permit](https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code) recovers the signature with the precompile and reverts unless the result is the owner's address.
- [approve](https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code) sets the caller's own allowance without a signature.
- The pool's [supply](https://etherscan.io/address/0x0d3af830c0ac64047a69950fd7be543d89d3b2dd) was zero at the block: no shares were outstanding.

## Reviewer notes

### Mechanism

permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest, recovers the signature with the ecrecover precompile at line 448 with all remaining gas, and reverts InvalidPermit unless the recovered address equals the owner argument (line 454); it then stores the allowance for the owner-spender pair (line 463). approve (line 186) stores the caller's own allowance (lines 202-203). The pool overrides only the rebasing balance functions; allowance, approve, permit, nonces and DOMAIN_SEPARATOR come from Solady's ERC20 (src/minter/StabilityPool_v3.sol, line 848). A deposit (line 431) pulls the pool's asset token from the sender and credits the receiver's balance, emitting a mint Transfer (line 482). Under the change the precompile returns nothing for an account with real code, so that owner's permit reverts; a 7702 delegation still recovers. At block 26,438,999 the share token's supply is 0 and the pool's minimum supply is 1,000,000,000,000,000,000 base units, so one deposit reopens the pool; deposit has no pause. The pool names itself a Harbor stability pool (haEUR, hsSTETH). At the block the pool held no ETH and none of its asset token.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 or code-test path for holders with code: neither isValidSignature selector (final, legacy, or the shifted compiled form) is in the deployed code, and permit's assembly has no such branch.
- Ruled out: Another signed function: no function in the verified source recovers a signature except permit, which matches the single call to the precompile the scan counts in this code.
- Ruled out: A closed path: deposit has no pause and a first deposit reaching the 1,000,000,000,000,000,000-unit minimum supply reopens the pool, so the zero supply is the pool's state, not an end.
- Ruled out: Other copies of this code: the study groups 4 addresses on it; this card covers this proxy alone, whose state was read here.
- Ruled out: A fixed-gas angle: permit gives the precompile all remaining gas, not a constant, and the study lists no replay for this code family, so nothing is shown failing with nobody migrating.
- Ruled out: What the pool holds: its ETH, its asset token and its share supply were all zero at the block, so no depositor's money sits there today.
- Ruled out: Whether any permit ever ran here: the token's events were not read (a log read over the study's last-activity window did not return in time), so the card rests on the code, not on usage.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
