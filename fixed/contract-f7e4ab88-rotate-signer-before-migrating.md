---
id: contract-f7e4ab88-rotate-signer-before-migrating
format: 2
title: Signed withdrawals stop if the operator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the operator's account takes real code, and the owner can install a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  code: bytecode
  code_url: https://etherscan.io/address/0xf7e4ab8815accb837e9f52dbede0e9106832ab8c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x384f9b9fb575d73c50db77feab6893e9af92ba0c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Install a new operator key with setOperator before moving the signing account to real code.
evidence_level: bytecode
checks:
- id: operator
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  fn: operator()(address)
  is: '0xc82b4bf19be96b2a0a4b159dd29c9a2b3d9e3d25'
  says: the key the withdrawal signature is compared with is set
  for:
  - action
  - evidence-1
  - what
- id: slot2
  storage: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  slot: '0x2'
  is: '0x000000000000000000000003c82b4bf19be96b2a0a4b159dd29c9a2b3d9e3d25'
  says: the operator is stored in slot 2, with the deposit counter packed above it
  for:
  - evidence-1
  - what
- id: opcode-empty
  code: '0xc82b4bf19be96b2a0a4b159dd29c9a2b3d9e3d25'
  is: empty
  says: the operator's account holds no code today
  for:
  - notes
- id: owner
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  fn: owner()(address)
  is: '0x384f9b9fb575d73c50db77feab6893e9af92ba0c'
  says: the account that can call setOperator
  for:
  - action
  - justification
- id: paused
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: withdraw-sel
  selector: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  fn: withdraw(bytes32,address,address,uint256,bytes)
  says: the runtime code carries the withdrawal function that takes a signature
  for:
  - what
- id: recover
  bytecode: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the recovery is a STATICCALL to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector is in the runtime code, so a signer with real code is never asked
  for:
  - what
- id: cmp
  bytecode: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  has: '0x600254604080516020601f87018190048102820181019092528581529293506001600160a01b039091169161063b9184919087908790819084018382808284375f92019190915250610e3792505050565b6001600160a01b03161461066257604051632616a48960e11b81526004016040'
  says: the recovered address is masked, compared with slot 2, and a mismatch reverts
  for:
  - evidence-1
  - what
- id: setop
  bytecode: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  has: '0x5b610bbf610d90565b6001600160a01b038116610be65760405163ccea9e6f60e01b815260040160405180910390fd5b5f546001600160a01b0382811691161480610c0e57506001546001600160a01b038281169116145b15610c3757604051632bacaf5560e01b81526001600160a01b038216600482015260240161047b565b600280546001600160a01b038381166001600160a01b03198316811790935560'
  says: setOperator checks the caller is the owner and writes slot 2's low 160 bits
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sig-ok
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  data: '0x2729135f00000000000000000000000000000000067ec8518763f37a709f92d92d56fb300000000000000000000000004d7078ddd6ccfed2f85db5b7d3ff16828d378d48000000000000000000000000715c48f67fe9bf38b9ab977d14d0f28fe4f854550000000000000000000000000000000000000000000002722072fd7a31b8000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041d9954b5894a9f8b9b629b826ac85964d0cafc564410b3e524c16e8cf5f17a6bd759636c5c2c13ffc377067749a54d77b4013990f0a9b98bb9f1214b2e2da0b291c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c':
      stateDiff:
        '0xd44328e7aadcdd15cf8a941482433f703c289f24f661d4f90b9f35bc47f3836c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xa343d5e0'
  says: the operator-signed withdrawal passes the signature check once its id is unmarked
  for:
  - evidence-2
  - what
- id: sig-key
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  data: '0x2729135f00000000000000000000000000000000067ec8518763f37a709f92d92d56fb300000000000000000000000004d7078ddd6ccfed2f85db5b7d3ff16828d378d48000000000000000000000000715c48f67fe9bf38b9ab977d14d0f28fe4f854550000000000000000000000000000000000000000000002722072fd7a31b8000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041d9954b5894a9f8b9b629b826ac85964d0cafc564410b3e524c16e8cf5f17a6bd759636c5c2c13ffc377067749a54d77b4013990f0a9b98bb9f1214b2e2da0b291c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c':
      stateDiff:
        '0xd44328e7aadcdd15cf8a941482433f703c289f24f661d4f90b9f35bc47f3836c': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4c2d4912'
  says: the same call is refused at the signature check when slot 2 holds another address
  for:
  - evidence-2
  - justification
  - what
- id: sig-empty
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  data: '0x2729135f00000000000000000000000000000000067ec8518763f37a709f92d92d56fb300000000000000000000000004d7078ddd6ccfed2f85db5b7d3ff16828d378d48000000000000000000000000715c48f67fe9bf38b9ab977d14d0f28fe4f854550000000000000000000000000000000000000000000002722072fd7a31b8000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041d9954b5894a9f8b9b629b826ac85964d0cafc564410b3e524c16e8cf5f17a6bd759636c5c2c13ffc377067749a54d77b4013990f0a9b98bb9f1214b2e2da0b290000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c':
      stateDiff:
        '0xd44328e7aadcdd15cf8a941482433f703c289f24f661d4f90b9f35bc47f3836c': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers no address reverts, as an account with real code will
  for:
  - what
- id: spent
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  fn: processedWithdrawals(bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000067ec8518763f37a709f92d92d56fb30'
  is: true
  says: the id of the real withdrawal is marked spent
  for:
  - notes
- id: tx
  tx: '0x590d723c6cbe870d6aca947eb39594377bb597504e6e19e37a3620a1a8c644c7'
  to: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  ok: true
  says: the operator-signed withdrawal transaction succeeded
  for:
  - evidence-2
- id: setop-nonowner
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  data: '0xb3ab15fb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: any caller but the owner is refused by setOperator
  for:
  - evidence-3
- id: setop-owner
  call: '0xf7e4ab8815accb837e9f52dbede0e9106832ab8c'
  data: '0xb3ab15fb0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x384f9b9fb575d73c50db77feab6893e9af92ba0c'
  is: 0x
  says: the owner's setOperator call does not revert
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7e4ab88, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The vault pays a withdrawal only on a signature that recovers the operator key in storage slot 2,
    and setOperator is owner-only (owner an account without code). INFORMATIONAL, PQ-17: nothing fails unless that
    key''s account takes real code, and the owner can replace it first. Candidate: the code is unverified and the
    card rests on bytecode and on replaying a real withdrawal with slot 2 overridden; no replay exists for this
    code, which the card says. An owner-only payout is a separate admin path, not the depositor''s. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A withdrawal needs a signature recovering the operator key in slot 2, which setOperator replaces for the owner; the card proves the comparison by replaying a real withdrawal with slot 2 overridden. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code."
  claims: "d8955ba2865023b6e74aa315c8e716074947bd3e3d3e569c925acf54f1fcf004"
related: []
---

## What happens

The vault pays out deposited tokens on a withdrawal signed by the operator key it stores. If the operator's account takes real code, the recovery returns nothing and every withdrawal it signs reverts until the owner installs another key. An EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xf7e4ab8815accb837e9f52dbede0e9106832ab8c#code) recovers the signer with the ecrecover precompile and refuses any address but the stored operator.
- [This withdrawal](https://etherscan.io/tx/0x590d723c6cbe870d6aca947eb39594377bb597504e6e19e37a3620a1a8c644c7) was signed by the operator and went through.
- [setOperator](https://etherscan.io/address/0xf7e4ab8815accb837e9f52dbede0e9106832ab8c#code), owner-only, installs the key the next withdrawals must be signed with.

## Reviewer notes

### Mechanism

withdraw(bytes32 depositId, address token, address to, uint256 amount, bytes signature), selector 0x2729135f, enters the reentrancy guard, requires the vault not paused (slot 1, byte at bit 160), a non-zero deposit id, token and amount, and depositId unspent (mapping at slot 5), then builds the Ethereum-signed digest of (chainId, this, depositId, token, to, amount) (0x0c88, then the eth_sign prefix at 0x05b8), loads slot 2 (0x5eb: PUSH1 0x02 SLOAD), recovers with OpenZeppelin's ECDSA.recover (0x0e37 to 0x1355: STATICCALL to 0x01 with GAS, reverting 0xf645eedf when nothing is recovered) and requires the masked address to equal the low 160 bits of slot 2 (0x63c-0x646), reverting 0x4c2d4912 otherwise. It then requires the vault's balance of the token to cover the amount (0xa343d5e0 otherwise), pays it out with SafeERC20, marks the id spent and emits the withdrawal event. setOperator(address) (0xb3ab15fb) requires msg.sender to be the owner in slot 0, a non-zero new address different from owner and pendingOwner, and writes slot 2's low 160 bits. deposit (0xb1cccca2) pulls tokens in with transferFrom and bumps the uint64 counter packed above the operator in slot 2. The runtime code's only two CALLs are that transferFrom and the SafeERC20 transfer, so no other function moves tokens out. Neither ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and the single STATICCALL to address 0x01 is the recovery, so a signer whose account has real code is never asked for a contract signature.
- Ruled out: A fixed gas amount: the precompile gets GAS, all remaining gas, so the higher price cannot exhaust it; the dossier holds no replay of this address, and the settled sender-gas-limits question on this address is a different issue, not repeated here.
- Ruled out: The key being unset or a contract: operator() is 0xc82b4bf19be96b2a0a4b159dd29c9a2b3d9e3d25, an account with no code and no outgoing transaction.
- Ruled out: The path being closed: paused() is false at the block, and the operator's signed withdrawal succeeded at block 26,342,871.
- Ruled out: A second exit that skips the signature: the only CALLs are the deposit's transferFrom and the withdrawal's transfer; the owner's functions (setOperator, setDailyCap, pause, the caps flag) move no tokens.
- Ruled out: Other copies: the study's family holds this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
