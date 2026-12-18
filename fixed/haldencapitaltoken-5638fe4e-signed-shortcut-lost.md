---
id: haldencapitaltoken-5638fe4e-signed-shortcut-lost
format: 2
title: HCT holders whose accounts take real code lose permit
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
  address: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  name: HaldenCapitalToken
  code: verified
  code_url: https://etherscan.io/address/0x5638fe4ef4581d3825a0a58f239f6337ca8921e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d69189cc7e01e17ba45121171e463c046efab0c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  fn: symbol()(string)
  is: HCT
  says: the token's symbol is HCT
  for:
  - what
- id: supply
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the supply is 1,000,000 HCT at the block
  for:
  - what
  - whose
- id: owner
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  fn: owner()(address)
  is: '0x9d69189cc7e01e17ba45121171e463c046efab0c'
  says: the owner is 0x9d69189c at the block
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x9d69189cc7e01e17ba45121171e463c046efab0c'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: owner-bal
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d69189cc7e01e17ba45121171e463c046efab0c'
  is: '1000000000000000000000000'
  says: the owner holds the whole supply at the block
  for:
  - what
  - whose
- id: permit-fn
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  line: 4963
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  line: 4980
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  lines:
  - 4981
  - 4985
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  lines:
  - 1149
  - 1150
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - what
- id: ecdsa-throw
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  line: 1236
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - what
- id: zero-permit
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b38dd2f389ecb6bcc6fdb4bc3a387e56b03c764d24b18f71a32c1698421603e0b1e356df434a32cf30368223dd600b5b7fb787983c2b54e10e05b38f550d9682a'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  bytecode: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  lines:
  - 529
  - 531
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  line: 20
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x9d69189cc7e01e17ba45121171e463c046efab0c'
  is: true
  says: the holder approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
- id: paused
  call: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: mint
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  lines:
  - 5027
  - 5029
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint
  for:
  - notes
- id: pause-gate
  source: '0x5638fe4ef4581d3825a0a58f239f6337ca8921e8'
  file: HaldenCapitalToken.sol
  line: 860
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause switch gates balance changes through _update
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5638fe4e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HaldenCapitalToken (HCT) 0x5638fe4e is a standalone OpenZeppelin ERC20Permit token, not a proxy.
    Its permit recovers the signer with ECDSA.recover and reverts unless the signer is the named holder. A zero
    recovery reverts with ECDSAInvalidSignature, and the token never asks a holder through ERC-1271. Any holder
    can still call approve directly. At block 26438999 the token is not paused, and a permit from a fresh key succeeds
    in an eth_call, so the path is live. Supply is 1,000,000 HCT. The owner 0x9d69189c, an account with no code,
    holds all of it and can mint more. Rated INFORMATIONAL as a migration notice (signed shortcut lost, PQ-19),
    whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live ECDSA-only permit, zero-recovery rejection and surviving direct approve, matching PQ-19; ownership and pause claims hold, with no duplicate."
  claims: "7b63e9afcc8749d559b03b19776400736c0d508beb47048bd5574946c4c87771"
related: []
---

## What happens

The HCT token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call; its owner, an account without code, holds the whole supply. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5638fe4ef4581d3825a0a58f239f6337ca8921e8#code) recovers the signer with ECDSA and requires it to be the holder; a zero recovery reverts.
- [approve](https://etherscan.io/address/0x5638fe4ef4581d3825a0a58f239f6337ca8921e8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, flattened source lines 4963-4986) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 4980) and reverts unless it equals the named owner (line 4981) before _approve. ECDSA.tryRecover calls ecrecover with all remaining gas and returns InvalidSignature for a zero result (lines 1149-1150); recover then reverts with ECDSAInvalidSignature() (line 1236). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so its permits revert; an EIP-7702 delegated account still recovers. approve (ERC20, lines 529-531) sets the caller's own allowance with no signature. The pause switch gates transfers through _update, not permit or approve; paused() is false at the block. The owner, an account without code, holds the whole supply and can mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the bytecode, and permit has no code-size branch.
- Ruled out: a closed path: a permit signed by a fresh key for its own address succeeds in an eth_call at the block.
- Ruled out: an unused implementation: this address is not a proxy and holds its own supply of 1,000,000 HCT.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and no other function recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
