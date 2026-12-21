---
id: oraclevault-3e5936ef-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals fail for holders with real code; approve and setOperator still do the same by a
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  name: OracleVault
  code: verified
  code_url: https://etherscan.io/address/0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ee773d8ebbfc53ee25521d255f475c2a5816bfd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and signed operator approvals stop for accounts with real code; approve and setOperator
  still work.
evidence_level: source
checks:
- id: authop-recover
  source: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  line: 180
  has: address recoveredAddress = ecrecover(
  says: authorizeOperator recovers the signer of the AuthorizeOperator message with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: authop-match
  source: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  line: 205
  has: recoveredAddress != address(0) && recoveredAddress == controller
  says: the recovered address must be nonzero and equal the controller named in the call
  for:
  - evidence-1
  - justification
  - what
- id: setop
  source: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  line: 123
  has: isOperator[msg.sender][operator] = approved;
  says: setOperator sets the same operator approval for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-match
  source: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts only a signature that recovers the share owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authop-reject
  call: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  fn: authorizeOperator(address,address,bool,bytes32,uint256,bytes)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - true
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a signature that does not recover the controller is refused with INVALID_SIGNER
  for:
  - what
- id: asset
  call: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  fn: asset()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the vault's asset is WETH
  for:
  - what
- id: supply
  call: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  fn: totalSupply()(uint256)
  is: '0'
  says: the vault has no shares outstanding at the block
  for:
  - what
- id: no-proxy
  storage: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: not-paused
  call: '0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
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
- who: r-3e5936ef1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OracleVault (WETH): permit and authorizeOperator accept only an ecrecover match, approve and setOperator
    stay open: PQ-19 INFORMATIONAL notice. No shares, 0 WETH and ETH at the block. Refuter agreed. No correction
    by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorizeOperator (BaseERC7540.sol:180,205) and solmate permit (ERC20.sol:154) need ecrecover == holder; setOperator (123) and approve (69) stay direct; no pause check on either, paused() false"
  claims: "cdd1271bccbcedcf15834d2a4781f315943f9f9ded2169e8da902a5395339630"
related: []
---

## What happens

This WETH vault lets a share holder approve a spender or an operator by ECDSA signature (permit, authorizeOperator) or by a direct call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. At the block it has issued no shares.

## Evidence

- [authorizeOperator](https://etherscan.io/address/0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1#code) and permit accept only an ECDSA signature that recovers the holder named in the call.
- [setOperator and approve](https://etherscan.io/address/0x3e5936efe69cbf837fde12fbbe43f00c8c0660a1#code) set the same approvals for the caller with no signature.

## Reviewer notes

### Mechanism

authorizeOperator (BaseERC7540.sol, lines 145-214) checks the deadline and a per-controller nonce, recovers an EIP-712 AuthorizeOperator digest with ecrecover (line 180) and requires the result to be nonzero and equal to controller (line 205), then sets isOperator[controller][operator]. An operator may request redeems, withdraw, redeem and cancel for its controller (BaseControlledAsyncRedeem.sol, line 404 and the similar checks). setOperator (line 123) sets the same mapping for msg.sender with no signature. permit (solmate ERC20.sol, lines 116-160) recovers an EIP-2612 digest and requires it to equal owner (line 154); approve (line 69) sets the same allowance by a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so both signed paths revert INVALID_SIGNER for such a holder, as a call with a non-matching signature does at the block. Nothing is locked: the direct calls stay open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: authorizeOperator and permit have none (lines 145-214; ERC20.sol lines 116-160).
- Ruled out: a fixed gas amount: both recoveries use Solidity's ecrecover, which forwards all gas.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty at the block.
- Ruled out: other copies: the review's copies table lists this address alone for its code (1 copy).
- Ruled out: the vault being paused: paused() is false; neither signed function checks the pause flag.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
