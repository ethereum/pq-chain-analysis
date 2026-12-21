---
id: uniswapv2pair-2f29100f-signed-shortcut-lost
format: 2
title: UmbriaSwap LP permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses the signed permit only; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x2f29100f8098863cf5c8dd651d120d4b00d452a3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, before the LP holder's account takes real
  code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  file: contracts/UniswapV2ERC20.sol
  line: 91
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  file: contracts/UniswapV2ERC20.sol
  line: 92
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the recovered address must equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  file: contracts/UniswapV2ERC20.sol
  lines:
  - 64
  - 67
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - what
- id: approve-sel
  selector: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  fn: approve(address,uint256)
  says: the running code has approve
  for:
  - action
  - what
- id: permit-bad
  call: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1a56fA9dac5C1Ea50c4f481d8Cc75B27EB64d474'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: a signature that is not the holder's is refused by the running code
  for:
  - what
- id: token0
  call: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token0 is WETH
  for:
  - what
- id: token1
  call: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  fn: token1()(address)
  is: '0xd69DCDA0C110031394E3274B1846FDF118d9eFCF'
  says: token1 is the UMBR token
  for:
  - what
- id: holder-bal
  call: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a56fA9dac5C1Ea50c4f481d8Cc75B27EB64d474'
  is: 632455532033674866
  says: this account holds 632455532033674866 LP units
  for:
  - evidence-3
  - whose
- id: supply
  call: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  fn: totalSupply()(uint256)
  is: 632455532033675866
  says: total LP supply is 1,000 units above the holder's balance (the locked minimum liquidity)
  for:
  - evidence-3
  - whose
- id: holder-eoa
  code: '0x1a56fa9dac5c1ea50c4f481d8cc75b27eb64d474'
  is: empty
  says: the holder has no code today
  for:
  - evidence-3
  - whose
- id: add-liq
  tx: '0xfed3adf406515767049c45286f3a9aec366ea5fe24004b466dffc5aef983fa4f'
  to: '0xF72C6A24723924629f48E34a3858e8018e3083Ff'
  ok: true
  says: a liquidity addition to this pair (10 UMBR in, from the holder), by the router
  for:
  - evidence-3
  - whose
- id: token-creator
  logs: '0xd69dcda0c110031394e3274b1846fdf118d9efcf'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000001a56fa9dac5c1ea50c4f481d8cc75b27eb64d474'
  from: 10818318
  to: 10818318
  count: 1
  has: 84595161401484a000000
  says: the UMBR token minted its whole 10,000,000 supply to this account when it was created
  for:
  - whose
- id: name-src
  source: '0x2f29100f8098863cf5c8dd651d120d4b00d452a3'
  file: contracts/UniswapV2Pair.sol
  line: 17
  has: contract UniswapV2Pair is UniswapV2ERC20 {
  says: the code at this address is the UniswapV2Pair contract
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f29100f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UmbriaSwap WETH/UMBR pair (a UniswapV2Pair; the source checks use a partial match on Blockscout):
    permit recovers with ECDSA and requires the holder, no ERC-1271 path; approve does the same act by a direct
    call, so PQ-19, re-rated from the old LOW to INFORMATIONAL. whose is operator: one account holds all LP units
    but 1,000 and received the UMBR token''s whole supply (a logs check). A model reader''s brief showed the header
    name empty where the tool reads UniswapV2Pair; the reader added the name fact with a source check. The refuter
    agreed. The factory has one pair; no copies.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (UniswapV2ERC20.sol:91-92) ecrecovers and requires owner; approve (64-67) is the direct path; no ERC-1271, owner or pause path; checks pass at block; no other card."
  claims: "78530887e446ba8b51117ba9ad9a743db8a0f021685a18e88532d8e6d06774df"
related: []
---

## What happens

This UmbriaSwap WETH/UMBR pair lets an LP token holder approve a spender by signed permit or by a direct approve call. Permit recovers the signer with ecrecover and requires the holder. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://eth.blockscout.com/address/0x2f29100f8098863cf5c8dd651d120d4b00d452a3?tab=contract) recovers the signer with ecrecover and requires it to equal the holder.
- [approve](https://eth.blockscout.com/address/0x2f29100f8098863cf5c8dd651d120d4b00d452a3?tab=contract) sets an allowance from the caller with no signature.
- One account without real code holds all LP units but 1,000; it [added the liquidity](https://etherscan.io/tx/0xfed3adf406515767049c45286f3a9aec366ea5fe24004b466dffc5aef983fa4f).

## Reviewer notes

### Mechanism

UniswapV2ERC20.permit (lines 82-94) builds the EIP-712 digest, calls ecrecover and requires the result to be non-zero and equal to the owner argument; it then sets the allowance. approve (lines 64-67) sets the allowance for msg.sender with no signature. The running code has both selectors. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such an owner while approve works. No ERC-1271 path exists in the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: permit has none (lines 91-92), so a holder with real code gets no signed path.
- Ruled out: Fixed gas: ecrecover is a plain Solidity call, no gas amount is set.
- Ruled out: Unused implementation: the factory lists this contract as its only pair, with its own state and reserves.
- Ruled out: ETH exit: the pair holds only WETH and UMBR tokens, no ETH exit depends on a 2,300-gas send.
- Ruled out: Other copies: the dossier lists none; the factory has one pair.
- Ruled out: Use: 0 calls in the 90 days before the block; not claimed dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
