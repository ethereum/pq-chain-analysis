---
id: dummytoken-93f45022-signed-shortcut-lost
format: 2
title: Dummy Token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  name: DummyToken
  code: verified
  code_url: https://etherscan.io/address/0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f#code
  proxy_of: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  copies: 2
  family: f04c7364ced1b7b86a8b36b4e639d5ad
  upgradeable: 'yes'
  admin: '0x34109de8cdacdefcabb8723af22a7e23913ad9b9'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders directly, not by permit, from any holder account before it takes real code.
evidence_level: source
checks:
- id: namesrc
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: src/DummyToken.sol
  line: 13
  has: contract DummyToken is
  says: the implementation the proxy runs is the contract DummyToken
  for:
  - name
- id: permit-recover
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 58
  - 62
  has: if (block.timestamp > deadline) {
  says: permit's only guards before the recovery are the deadline and the owner's nonce
  for:
  - notes
- id: zero-recovery
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: approve
  source: '0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 154
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  fn: name()(string)
  is: Dummy Token
  says: the token is named Dummy Token
  for:
  - what
- id: symbol
  call: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  fn: symbol()(string)
  is: DUMMY
  says: the token's symbol is DUMMY
  for:
  - what
- id: supply
  call: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: 10 billion tokens exist
  for:
  - what
  - whose
- id: owner
  call: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  fn: owner()(address)
  is: '0x2BFbDE003FDc887eBfFed8FF92147FA6b5926503'
  says: the token's owner is 0x2bfb...6503
  for:
  - what
  - whose
- id: owner-code
  code: '0x2bfbde003fdc887ebffed8ff92147fa6b5926503'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: bal-owner
  call: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2bfbde003fdc887ebffed8ff92147fa6b5926503'
  is: '7400000000000000000000000000'
  says: the owner holds 7.4 billion tokens
  for:
  - what
  - whose
- id: bal-dist
  call: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10a557ba43414488e1f31f6cc71f82bd356102b7'
  is: '2599790509000000000000000000'
  says: the token distributor holds 2,599,790,509 tokens
  for:
  - what
  - whose
- id: dist-code
  code: '0x10a557ba43414488e1f31f6cc71f82bd356102b7'
  is: empty
  says: the token distributor has no code at the block
  for:
  - notes
- id: mint-dist
  logs: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23899763
  to: 23899763
  count: 2
  has: 10a557ba43414488e1f31f6cc71f82bd356102b7
  says: initialization mints the supply to the owner and to the token distributor 0x10a5...02b7
  for:
  - what
  - whose
- id: initialized
  storage: '0x93f45022a0c85db0f67ecfc986c2ef1d3e28fa0a'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's Initializable state records initialize as done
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
- who: r-93f45022, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dummy Token (DUMMY) EIP-1967 proxy 0x93f45022 runs DummyToken 0xfe34f628 (verified, OZ 5.x ERC20PermitUpgradeable).
    permit recovers the signer with ECDSA.recover and sets the allowance only if it equals owner; a zero recovery
    reverts ECDSAInvalidSignature; no ERC-1271 branch. approve stays open by direct call. Live: proxy initialized,
    permit guarded only by deadline and nonce. Upgradeable via ProxyAdmin 0x3410...; token owner 0x2bfb...6503 (no
    code). Supply 1e28; owner holds 7.4e9 and distributor 0x10a5...02b7 (no code, minted 2.6e9 at block 23,899,763)
    holds 2,599,790,509; others hold 209,491. INFORMATIONAL migration notice, PQ-19 signed-shortcut-lost, whose=operator.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm live ECDSA-only permit, surviving direct approve, and stated balances; PQ-19 fits and no duplicate is listed."
  claims: "e77ab8779041ba676d521b62858aa433d7e2c017942a63f449a65be379810f69"
related: []
---

## What happens

The DUMMY token lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its owner and its token distributor hold 99.998% of the 10 billion tokens.

## Evidence

- [permit](https://etherscan.io/address/0xfe34f628c7e08f744b1e2d2c55f3d42a8646fc7f#code) sets an allowance only when ECDSA recovery returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs DummyToken. permit (ERC20PermitUpgradeable, lines 49-72) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover reports a zero recovery as InvalidSignature (ECDSA lines 148-151) and recover reverts with ECDSAInvalidSignature() (lines 172-173). There is no ERC-1271 branch. approve (ERC20Upgradeable, lines 150-154) sets the caller's allowance without a signature, so the act stays open by a direct call. permit has no pause or other guard besides the deadline and the nonce, so the path is live. At the block the proxy is initialized, totalSupply is 1e28 (10 billion DUMMY), the owner 0x2bfb...6503 holds 7.4 billion and the token distributor 0x10a5...02b7, which initialize minted 2.6 billion to in block 23,899,763, holds 2,599,790,509; other accounts hold the remaining 209,491 tokens. Both are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (ERC20PermitUpgradeable lines 66-69).
- Ruled out: a rated issue: the recovery forwards all gas through the precompile, and nobody holds a permit the token checks later; nothing breaks with nobody migrating.
- Ruled out: an unused implementation: this address is the proxy; it is initialized, its owner is set and the supply is minted.
- Ruled out: a closed path: permit has no pause or switch; only the deadline and the per-owner nonce guard it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
