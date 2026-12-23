---
id: deepseekai-ef63c8d5-signed-shortcut-lost
format: 2
title: DeepSeekAI token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  name: DeepSeekAI
  code: verified
  code_url: https://etherscan.io/address/0xef63c8d5d9bb5dc854d5d11914a24dace04efe28#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc501264e3e18199406cbb7ee195f291a6bacccf6'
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
- id: name
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  fn: name()(string)
  is: DeepSeekAI
  says: the token's name is DeepSeekAI
  for:
  - what
- id: supply
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  fn: totalSupply()(uint256)
  is: '250000000000000000000000000'
  says: the supply is 250,000,000 tokens of 18 decimals
  for:
  - evidence-3
  - what
  - whose
- id: owner
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  fn: owner()(address)
  is: '0xc501264e3e18199406cbb7ee195f291a6bacccf6'
  says: the owner is 0xc501264e
  for:
  - evidence-3
  - what
  - whose
- id: owner-eoa
  code: '0xc501264e3e18199406cbb7ee195f291a6bacccf6'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: owner-bal
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc501264e3e18199406cbb7ee195f291a6bacccf6'
  is: '249995953598082839758902173'
  says: the owner holds 249,995,953.6 tokens, almost all of the supply
  for:
  - evidence-3
  - what
  - whose
- id: recover
  source: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  file: ERC20Permit.sol
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  file: ECDSA.sol
  lines:
  - 141
  - 143
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - what
- id: ecdsa-throw
  source: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  file: ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - what
- id: zero-permit
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  data: '0xd505accf000000000000000000000000e6222d442e0005e869ccb8fb26fb87f61b80538e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - what
- id: permit-ok
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  data: '0xd505accf000000000000000000000000e6222d442e0005e869ccb8fb26fb87f61b80538e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b3dbfb9c3930944f4cbf205a10410b0a3c9fd5299581db80aeef500eecd9b4dd916234ee5b2063bf81eddc53dd5ca4f31bbf10bd1726f0ecbf7bf7083884e4c48'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b3dbfb9c3930944f4cbf205a10410b0a3c9fd5299581db80aeef500eecd9b4dd916234ee5b2063bf81eddc53dd5ca4f31bbf10bd1726f0ecbf7bf7083884e4c48'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - action
  - evidence-1
  - what
- id: no1271-sel
  selector: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  file: ERC20.sol
  lines:
  - 132
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  source: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  file: Context.sol
  line: 18
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xc501264e3e18199406cbb7ee195f291a6bacccf6'
  is: true
  says: a holder approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
  for:
  - notes
- id: mint-ctor
  source: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  file: Token.sol
  line: 76
  has: _mint(supplyRecipient, 2500000000 * (10 ** decimals()) / 10);
  says: the constructor mints the supply to 0xc501264e
  for:
  - notes
- id: trading
  call: '0xef63c8d5d9bb5dc854d5d11914a24dace04efe28'
  fn: tradingEnabled()(bool)
  is: true
  says: trading is enabled at the block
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
- who: r-ef63c8d5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DeepSeekAI token (symbol DAI) 0xef63c8d5, standalone, not a proxy, verified. permit (OZ 5.0 ERC20Permit)
    recovers the signer with ECDSA.recover and requires it to equal the holder; a zero recovery reverts ECDSAInvalidSignature;
    there is no ERC-1271 path (both selectors are absent, and a stubbed 1271 holder is refused). A direct approve
    does the same act without a signature. At block 26438999 the owner is 0xc501264e (an EOA with no code), trading
    is enabled, the supply is 250,000,000, the owner holds 249,995,953.6 of it, and a fresh-key permit is accepted
    in an eth_call (live). Rated INFORMATIONAL, PQ-19 signed-shortcut-lost, whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks confirm live ECDSA-only permit, surviving direct approve, and the owner's balance; PQ-19 fits and no duplicate is listed."
  claims: "02bbd774ba8fdfdc041bc301ebf45021b3417849a0487e3484caaf41ee9d9e69"
related: []
---

## What happens

The DeepSeekAI token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; its owner, an account without code, holds almost all of the supply. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xef63c8d5d9bb5dc854d5d11914a24dace04efe28#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xef63c8d5d9bb5dc854d5d11914a24dace04efe28#code) sets the caller's own allowance without a signature.
- [The owner 0xc501264e](https://etherscan.io/address/0xef63c8d5d9bb5dc854d5d11914a24dace04efe28#readContract) holds 249,995,953.6 of the 250,000,000 tokens.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 61), requires it to equal the named owner (line 62) and then sets that owner's allowance (line 66). ECDSA.recover calls ecrecover with all remaining gas and reverts with ECDSAInvalidSignature() when it returns zero (ECDSA.sol lines 141-143, 166-167). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so that holder's permits revert; an account with an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 132-135) sets the caller's own allowance with no signature, so the holder keeps the same act by a direct call. The token (DeepSeek AI contract, Token.sol) adds no other signature check, and the owner holds almost all of the supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit a fresh key signed for its own address is accepted in an eth_call at the block.
- Ruled out: an unused implementation: this address is not a proxy and its constructor minted the supply to 0xc501264e; it is a standalone token with a supply of 250,000,000.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and no other function of the token recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
