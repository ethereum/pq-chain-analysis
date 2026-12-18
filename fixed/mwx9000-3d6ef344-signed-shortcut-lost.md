---
id: mwx9000-3d6ef344-signed-shortcut-lost
format: 2
title: MWX9000 permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  name: MWX9000
  code: verified
  code_url: https://etherscan.io/address/0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8#code
  copies: 2
  family: 70b8699de4668cfcd8a29481857dd9c7
  upgradeable: 'no'
  admin: '0xfc0c11aa9574628edd4c2d95c29c4d210fdeea48'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, from any MWX holder account that moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  file: MWX9000.sol
  lines:
  - 3883
  - 3888
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the named holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  file: MWX9000.sol
  lines:
  - 859
  - 862
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is mapped to InvalidSignature, which recover turns into the ECDSAInvalidSignature revert
  for:
  - justification
  - what
- id: approve-src
  source: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  file: MWX9000.sol
  lines:
  - 3782
  - 3785
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xfc0c11aa9574628edd4c2d95c29c4d210fdeea48'
  is: true
  says: an account can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: open-trading
  source: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  file: MWX9000.sol
  lines:
  - 3826
  - 3855
  has: function openTrading() external payable onlyOwner returns (address) {
  says: 'only the owner opens trading: it pools the token''s balance and ETH on Uniswap V2 and sets tradingOpen'
  for:
  - what
  - whose
- id: lp-owner
  source: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  file: MWX9000.sol
  lines:
  - 3838
  - 3845
  has: owner(),
  says: the liquidity tokens from openTrading go to the owner
  for:
  - whose
- id: recover-gas
  bytecode: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  has: 5f6001888888886040515f815260200160405260405161173d94939291906127e7565b6020604051602081039080840390855afa
  says: the recovery calls the precompile at address 1 with all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: no1271-sel
  bytecode: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: name
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: name()(string)
  is: MWX9000
  says: the token's name is MWX9000
  for:
  - what
- id: symbol
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: symbol()(string)
  is: MWX
  says: the token's symbol is MWX
  for:
  - what
- id: supply
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: totalSupply()(uint256)
  is: '10500000000000000000000000'
  says: 10,500,000 MWX exist
  for:
  - evidence-2
  - what
  - whose
- id: bal-self
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  is: '10500000000000000000000000'
  says: the token itself holds the whole supply
  for:
  - evidence-2
  - what
  - whose
- id: bal-owner
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc0c11aa9574628edd4c2d95c29c4d210fdeea48'
  is: '0'
  says: the owner holds no MWX
  for:
  - notes
- id: trading-closed
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: tradingOpen()(bool)
  is: false
  says: trading has not been opened
  for:
  - evidence-2
  - what
- id: no-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0x0000000000000000000000000000000000000000'
  says: no Uniswap V2 MWX/WETH pair exists
  for:
  - what
- id: owner
  call: '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  fn: owner()(address)
  is: '0xfc0c11aa9574628edd4c2d95c29c4d210fdeea48'
  says: the token's owner
  for:
  - what
  - whose
- id: owner-eoa
  code: '0xfc0c11aa9574628edd4c2d95c29c4d210fdeea48'
  is: empty
  says: the owner is an account without code, so a live key
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8'
  is: '0'
  says: the token holds no ETH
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
- who: r-3d6ef344, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MWX9000 (0x3d6ef344) is a standalone, non-upgradeable ERC-20. Its permit recovers the signer
    with OZ 5.1 ECDSA.recover and reverts unless the result equals the named holder. It has no ERC-1271 branch.
    A zero recovery reverts ECDSAInvalidSignature. approve does the same act by direct call, and the recovery gets
    all remaining gas. At block 26438999 the state is dormant: the token holds all 10,500,000 MWX itself, the owner
    0xfc0c (an account without code) holds none, tradingOpen is false and there is no Uniswap V2 pair. Only the
    owner can call openTrading, which pools the supply and sends the LP tokens to the owner. Rated INFORMATIONAL
    PQ-19 (signed-shortcut-lost); whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only permit, surviving direct approve, and unopened trading that the live owner can open; no duplicate exists."
  claims: "0ab170e76bc4d611164f89febbb4a2dd1c5386e51d0a7d907857be0518bcacf3"
related: []
---

## What happens

MWX9000 (MWX) holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Trading is not open: the token holds its whole supply itself until its owner opens trading.

## Evidence

- [permit](https://etherscan.io/address/0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8#code) recovers the signer with ECDSA and reverts unless it is the named holder; approve sets the caller's allowance with no signature.
- [The token](https://etherscan.io/address/0x3d6ef34484a7f87272fb41fb9ff6aa6691d118c8#readContract) holds all 10,500,000 MWX itself and tradingOpen is false.

## Reviewer notes

### Mechanism

MWX9000 is a standalone ERC-20 with Ownable, no proxy. permit (lines 3857-3889) checks the deadline, hashes the request with the holder's nonce, recovers the signer with OpenZeppelin 5.1 ECDSA.recover and reverts ERC2612InvalidSigner unless it equals the named holder, then sets the allowance. Under EIP-8151 ecrecover returns zero for a holder whose account has real code; tryRecover maps zero to InvalidSignature and recover reverts ECDSAInvalidSignature, so that holder's permits fail. There is no ERC-1271 branch. approve (lines 3782-3785) sets the same allowance for the caller with no signature. The recovery calls the precompile with all remaining gas. At the block the token itself holds the whole 10,500,000 MWX, its owner holds none, tradingOpen is false and no Uniswap V2 pair exists for it. openTrading (lines 3826-3855), callable only by the owner, an account without code, approves the router, creates the pair, adds the token's whole balance and the ETH it holds as liquidity with the LP tokens going to the owner, and sets tradingOpen. Until then no account but the token holds MWX, and the token cannot sign a permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 3881-3886) and the runtime code holds no isValidSignature selector.
- Ruled out: a rated issue: the recovery calls the precompile with all remaining gas and no party holds a signature the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or owner guard, and the owner, an account without code, can still call openTrading and put the supply in holders' reach.
- Ruled out: an implementation behind a proxy: the constructor sets everything and the supply sits at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
