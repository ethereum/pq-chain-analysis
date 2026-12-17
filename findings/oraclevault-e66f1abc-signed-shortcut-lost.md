---
id: oraclevault-e66f1abc-signed-shortcut-lost
format: 2
title: sbvUSD holders with real-code accounts lose permit and signed operator setup
status: confirmed
severity: INFORMATIONAL
justification: Users lose only the signed way, and only by moving their account to real code; the direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  name: OracleVault
  project: bitvault
  code: verified
  code_url: https://etherscan.io/address/0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd#code
  copies: 3
  family: b2e9d690d5dc7ff68e4a2e97aaf306ba
  upgradeable: 'no'
  admin: '0x452dc676b4e377a76b4b3048eb3b511a0f1ec057'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sbvUSD holders that permit and authorizeOperator stop once their account takes real code; approve and
  setOperator keep working.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - what
- id: permit-match
  source: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: permit accepts only the signature of the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - justification
  - what
- id: auth-ecrecover
  source: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  line: 180
  has: address recoveredAddress = ecrecover(
  says: authorizeOperator recovers the signer with ecrecover
  for:
  - action
  - evidence-2
  - what
- id: auth-match
  source: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  lines:
  - 204
  - 205
  has: recoveredAddress != address(0) && recoveredAddress == controller
  says: authorizeOperator accepts only the controller's own signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-effect
  source: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  line: 209
  has: isOperator[controller][operator] = approved;
  says: the signature sets the same operator approval the direct call sets
  for:
  - evidence-2
- id: setop-body
  source: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  file: src/vaults/multisig/phase1/BaseERC7540.sol
  line: 123
  has: isOperator[msg.sender][operator] = approved;
  says: setOperator sets the caller's own operator approval without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - notes
- id: auth-fn
  selector: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  fn: authorizeOperator(address,address,bool,bytes32,uint256,bytes)
  says: the deployed code has authorizeOperator
  for:
  - notes
- id: approve-fn
  selector: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - notes
- id: setop-fn
  selector: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  fn: setOperator(address,bool)
  says: the deployed code has a direct setOperator
  for:
  - notes
- id: no-1271
  bytecode: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  fn: totalSupply()(uint256)
  is: 5255740481741731036132943
  says: 'about 5.26M sbvUSD shares exist at the block: the vault is in use here'
  for:
  - evidence-3
- id: not-paused
  call: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - evidence-3
- id: symbol
  call: '0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd'
  fn: symbol()(string)
  is: sbvUSD
  says: the vault's share token symbol is sbvUSD
  for:
  - evidence-3
  - what
- id: safe-balance
  call: '0x9bc2f611fa2196e097496b722f1cbcdfe2303855'
  fn: balanceOf(address)(uint256)
  args:
  - '0x452DC676b4E377a76B4b3048eB3b511A0F1ec057'
  is: 5349998001000000000000000
  says: the vault's Safe holds about 5.35M bvUSD deposited by users
  for:
  - evidence-3
- id: asset-name
  call: '0x9bc2f611fa2196e097496b722f1cbcdfe2303855'
  fn: name()(string)
  is: BitVault USD
  says: the underlying token's name names the BitVault project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe66f1abc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An OracleVault (Staked bvUSD / sbvUSD, an ERC-7540 vault) whose signed paths are permit and authorizeOperator:
    each recovers with ECDSA and requires the recovered address to equal the holder or controller named in the call,
    with no ERC-1271 fallback in the deployed code, so a holder or controller whose account takes real code loses
    the two signed paths while direct approve and setOperator keep working and an EIP-7702 delegation still recovers;
    the signature effects apply in the same call as the check, so it is a PQ-19 (signed-shortcut-lost) migration
    notice, re-rated LOW to INFORMATIONAL. The vault is live: 5.26M shares outstanding, not paused at the block;
    it holds $0 itself because deposits forward to its Safe (also the vault''s owner), so whose stays empty per
    the value rule. The bitvault project name rests on the underlying token''s on-chain name only. The row''s 3
    copies are named nowhere in the dossier, so the card covers this address alone. Author and refuter agree; no
    correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: cited lines match; permit and authorizeOperator recover only the holder's or controller's own signature; direct approve and setOperator remain; vault live, in use, not paused."
  claims: "c8902cdb9ef2e786da4baa1070ba512cf5ed0e1dd91d1f97ac99777fe90770cb"
related: []
---

## What happens

sbvUSD holders approve spenders by a signed permit or a direct approve call. A controller appoints an operator to redeem for it by signature or a direct setOperator call. An account that takes real code loses both signed paths; the direct calls and an EIP-7702 delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd#code) recovers the signer and requires it to equal the holder named in the call.
- [authorizeOperator](https://etherscan.io/address/0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd#code) requires the signer to be the controller; setOperator sets the same approval without a signature.
- The vault is live and not paused, with about 5.26M sbvUSD shares and about 5.35M bvUSD in its Safe. [code](https://etherscan.io/address/0xe66f1abc862f2730d5cdc3c780da2052c7aa4cbd#code)

## Reviewer notes

### Mechanism

permit (solmate ERC20.sol, lines 116-160) builds the EIP-2612 digest over DOMAIN_SEPARATOR, recovers the signer with ecrecover (line 130) and requires the recovered address to be non-zero and equal to the holder named in the call (line 154) before setting allowance[holder][spender] (line 156). approve (line 68) sets the caller's own allowance with no signature. authorizeOperator (BaseERC7540.sol, lines 145-214) recovers the signer (line 180) and requires it to equal the controller named in the call (lines 204-205) before setting isOperator[controller][operator] (line 209), the same mapping setOperator writes (lines 115-126). The operator can then request redeems and withdraw or redeem for the controller. Under EIP-8151, ecrecover returns nothing for an account that holds real code, so both signed paths stop for such accounts; an EIP-7702 delegation still recovers. The vault's other entry points (deposit, mint, requestRedeem, withdraw, redeem, fulfillRedeem) take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: both signed functions use raw ecrecover, and the code holds neither ERC-1271 isValidSignature selector.
- Ruled out: another signed path: the only ecrecover calls in the verified source are permit (ERC20.sol line 130) and authorizeOperator (BaseERC7540.sol line 180).
- Ruled out: a missing direct path: approve (ERC20.sol line 68) and setOperator (BaseERC7540.sol line 115) do the same acts without a signature.
- Ruled out: an unused contract: totalSupply() at this address is 5,255,740.48 sbvUSD and its Safe holds 5,349,998.01 bvUSD at block 26,438,999.
- Ruled out: the tool's $0 holding for this address: deposits are forwarded to the Safe (OracleVault lines 46-50), and the Safe holds the users' bvUSD.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
