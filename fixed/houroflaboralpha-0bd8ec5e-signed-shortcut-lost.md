---
id: houroflaboralpha-0bd8ec5e-signed-shortcut-lost
format: 2
title: 'Unsold HLABA: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays, and no HLABA exists today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  name: HourOfLaborAlpha
  code: verified
  code_url: https://etherscan.io/address/0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27#code
  copies: 7
  family: 22a873925a5c3e84be4cb15afb101503
  upgradeable: 'no'
  admin: '0xd71fb2a7338f48c2db4b9eed6340abc084260eb8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell HLABA buyers to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: name()(string)
  is: HourOfLaborAlpha
  says: the token's name is HourOfLaborAlpha
  for:
  - what
- id: symbol
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: symbol()(string)
  is: HLABA
  says: the token's symbol is HLABA
  for:
  - what
- id: supply
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the supply is 0: no HLABA exists at the block'
  for:
  - evidence-3
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  is: '0'
  says: the token holds no ETH
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  is: '0'
  says: the token holds no DAI
  for:
  - evidence-3
- id: paused
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: isPaused()(bool)
  is: false
  says: buying is not paused at the block
  for:
  - evidence-3
  - what
- id: buy-src
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  lines:
  - 4264
  - 4278
  has: _mint(msg.sender, sendAmount);
  says: buyTokenWithDAI takes the caller's DAI and mints HLABA to the caller while buying is not paused
  for:
  - what
- id: buy-ok
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  data: '0x30fc68bb0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0xb19dC579c8F1695034892Ea6633c350c6aD06969'
  override:
    '0x6b175474e89094c44da98b954eedeac495271d0f':
      stateDiff:
        '0x7b679af29511ca52d5dc51a086dc02478d8619d9ce8bc7a083cc7902b38a8c2b': '0x0000000000000000000000000000000000000000000000056bc75e2d63100000'
        '0xb6345bab87e5a2cfd554709348fe625645b22d44cda545722b541fcf42b6d53e': '0x0000000000000000000000000000000000000000000000056bc75e2d63100000'
  is: 0x
  says: an account given 100 DAI and an allowance buys HLABA with 1 DAI at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: owner()(address)
  is: '0xd71fb2a7338f48c2db4b9eed6340abc084260eb8'
  says: the owner is 0xd71fb2a7
  for:
  - evidence-3
- id: owner-eoa
  code: '0xd71fb2a7338f48c2db4b9eed6340abc084260eb8'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
- id: pause-src
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  lines:
  - 4335
  - 4341
  has: isPaused = true;
  says: the owner can pause and resume buying
  for:
  - evidence-3
- id: pause-other
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: support_end()
  from: '0xb19dC579c8F1695034892Ea6633c350c6aD06969'
  reverts_with: '0x118cdaa7'
  says: an account other than the owner cannot pause buying
  for:
  - evidence-3
- id: permit-recover
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  line: 4100
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  lines:
  - 4101
  - 4105
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the named owner, then sets that owner's allowance
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  lines:
  - 856
  - 857
  has: if (signer == address(0)) {
  says: the library calls ecrecover and flags a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  line: 881
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - justification
  - what
- id: zero-permit
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  data: '0xd505accf000000000000000000000000b19dc579c8f1695034892ea6633c350c6ad06969000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero reverts with ECDSAInvalidSignature() at the block
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  data: '0xd505accf000000000000000000000000b19dc579c8f1695034892ea6633c350c6ad06969000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c173663826bff8785f1116d7b5f1163128127932622bfd6ef382a60b0e0202b9561f43ddb653951c397fc782f36ca92c2fdd6490a82e9c6ad0a9620580dfcfefd'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is open'
  for:
  - evidence-1
- id: no1271
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c173663826bff8785f1116d7b5f1163128127932622bfd6ef382a60b0e0202b9561f43ddb653951c397fc782f36ca92c2fdd6490a82e9c6ad0a9620580dfcfefd'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    the account'
  for:
  - evidence-1
  - what
- id: no1271-sel
  selector: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: no1271-byte
  bytecode: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks a holder's account
  for:
  - what
- id: approve
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  lines:
  - 427
  - 430
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  lines:
  - 406
  - 409
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - evidence-2
- id: sender
  source: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  file: HourOfLaborAlpha.sol
  line: 131
  has: return msg.sender;
  says: the caller is msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xb19dC579c8F1695034892Ea6633c350c6aD06969'
  is: true
  says: an account approves a spender by a direct call at the block
  for:
  - action
  - evidence-2
  - what
- id: transfer-direct
  call: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0'
  from: '0xb19dC579c8F1695034892Ea6633c350c6aD06969'
  is: true
  says: an account transfers by a direct call at the block
  for:
  - evidence-2
- id: no-proxy
  storage: '0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot of this address is empty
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
- who: r-0bd8ec5e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HourOfLaborAlpha (HLABA) at 0x0bd8ec5e, a standalone OZ ERC20Permit token (not a proxy). Its
    permit uses ECDSA.recover, requires the result to equal the named owner, and reverts with ECDSAInvalidSignature
    on a zero recovery. It has no ERC-1271 path: a holder whose code returns the magic value is still refused in
    an eth_call. approve and transfer act for msg.sender with no signature. At block 26438999 the supply is 0 and
    the token holds no ETH and no DAI. Buying is live: isPaused is false, and an eth_call with DAI overridden mints
    HLABA for any caller. Owner 0xd71fb2a7 has no code and can only pause or resume buying. Rated INFORMATIONAL
    PQ-19 signed-shortcut-lost, whose=null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only permit, zero-recovery rejection, surviving direct approve, and the stated supply and balances; no duplicate exists."
  claims: "3ee698663e0177e580134a9010bcce99667b67cf341b835334323f8612607598"
related: []
---

## What happens

The HourOfLaborAlpha (HLABA) token has a supply of 0; anyone can buy it with DAI while buying is open, and a holder approves a spender by signature (permit) or by a direct call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27#code) accepts only an ECDSA signature of the named holder; a zero recovery reverts.
- [approve and transfer](https://etherscan.io/address/0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0x0bd8ec5ed1bcbdbc5b2c6957e09b07cb5c820f27#readContract) has a supply of 0 and holds no ETH and no DAI; buying is not paused, and its owner 0xd71fb2a7 can pause it.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 4083-4106) builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 4100) and requires it to equal the named owner (line 4101) before _approve. ECDSA.recover calls ecrecover with all remaining gas and flags a zero result (lines 856-857), then reverts with ECDSAInvalidSignature() (line 881). Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve and transfer act for msg.sender with no signature, so the same allowance stays open by a direct call. buyTokenWithDAI (lines 4264-4278) mints HLABA to any caller that pays DAI while isPaused is false; the owner, an account without code, can pause and resume it. sellTokenForDAI burns and pays DAI back. At the block the supply is 0 and the token holds no ETH and no DAI.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: neither the code nor a selector asks the holder's account, and a holder whose code answers every call with the ERC-1271 magic value is refused by permit.
- Ruled out: a closed path: a permit signed by a fresh key succeeds in an eth_call at the block, and an account with DAI can buy HLABA at the block.
- Ruled out: an unused implementation: this address is not a proxy and its constructor set its name, owner and rates; it is a standalone token.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and permit is the only signed function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
