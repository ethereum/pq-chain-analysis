---
id: ushtoken-cf843905-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: The permit signature is recovered with ECDSA; the holder keeps the direct approve call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  name: USHToken
  code: verified
  code_url: https://etherscan.io/address/0x418554ce1e27c251fafbd85a7ff688b7cb06b46a#code
  proxy_of: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-fn
  source: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 175
  has: function permit(
  says: the permit function header
  for:
  - justification
  - what
- id: ecrecover
  source: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 175
  - 211
  has: ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 207
  has: recoveredAddress != owner
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 209
  has: $.allowance[owner][spender] = value;
  says: permit writes the allowance
  for:
  - what
- id: approve-fn
  source: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 91
  has: function approve(
  says: the direct approve header
  for:
  - justification
  - what
- id: approve-act
  source: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 93
  has: $.allowance[msg.sender][spender] = amount;
  says: approve writes the allowance for the caller
  for:
  - justification
  - what
- id: name
  source: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  file: contracts/ush/USHToken.sol
  line: 31
  has: contract USHToken is
  says: the implementation contract declaration
  for:
  - name
- id: slot
  storage: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  says: the EIP-1967 implementation slot holds the implementation
  for:
  - proxy_of
- id: selector-absent
  bytecode: '0x418554ce1e27c251fafbd85a7ff688b7cb06b46a'
  has: 1626ba7e
  absent: true
  says: the implementation code lacks the ERC-1271 selector bytes
  for:
  - notes
- id: supply
  call: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  fn: totalSupply()(uint256)
  is: '1093000000'
  says: total supply
  for:
  - what
- id: paused
  call: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  fn: paused()(bool)
  is: false
  says: paused flag
  for:
  - what
- id: permit-ok
  call: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  says: a valid permit signature of a throwaway key passes
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b02db3bab12baa7ea62d219f3b12b85b3f5a8133c435576d6efd91bcad3878b966a975c5283e07541fc955a0e20ad9b9db60c72e2461a5d2792c3227c6bcce2b5'
  is: 0x
  for:
  - what
- id: permit-bad
  call: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '2'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x02db3bab12baa7ea62d219f3b12b85b3f5a8133c435576d6efd91bcad3878b96'
  - '0x6a975c5283e07541fc955a0e20ad9b9db60c72e2461a5d2792c3227c6bcce2b5'
  reverts_with: '0xa4654144'
  says: the same call with a changed value reverts
  for:
  - what
- id: stub-bad
  call: '0xcf843905aa524a019cbea3ae766f3733fe6ca683'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x02db3bab12baa7ea62d219f3b12b85b3f5a8133c435576d6efd91bcad3878b96'
  - '0x6a975c5283e07541fc955a0e20ad9b9db60c72e2461a5d2792c3227c6bcce2b5'
  reverts_with: '0xa4654144'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner address holding code that returns the magic value still reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xcf843905, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The permit signature is recovered with ECDSA; the holder keeps the direct
    approve call. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (SolmateERC20Upgradeable.sol:175-211) ecrecovers and requires owner (line 207), writes allowance (209); direct approve (91-93) does the same act; permit-ok passes live."
  claims: "dec41e15181f2a0d0b9c48ca5b938754e98d1cdf3b20619b68f9e366155c2f03"
related: []
---

## What happens

The token recovers a permit signature with ECDSA and requires the result to equal the owner. The permit sets the allowance; the holder's direct approve call is declared too. Total supply reads 1,093,000,000 and paused() reads false; a valid permit signature passes the call.

## Evidence

- [permit](https://etherscan.io/address/0x418554ce1e27c251fafbd85a7ff688b7cb06b46a#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

permit-fn and ecrecover show the signature recovered by ECDSA; compare reverts unless it equals the owner; permit-act writes the allowance. approve-fn and approve-act show the direct call. permit-ok passes for a signature of a throwaway key and permit-bad fails for a changed value. stub-bad fails for an owner address that holds code returning the ERC-1271 magic value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: selector-absent shows the implementation code has no 1626ba7e byte sequence; stub-bad shows an owner address with code returning the magic value is not asked.

### Questions

- Whether another path reaches the same signature check is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
