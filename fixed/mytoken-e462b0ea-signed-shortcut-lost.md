---
id: mytoken-e462b0ea-signed-shortcut-lost
format: 2
title: Token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only signed approvals; approve still works for it and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f#code
  copies: 20
  family: 665c8c5c9b1f1bdf1a17244a6e4392df
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires the address ecrecover returns to be non-zero and to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's other guard is the deadline the caller passes
  for:
  - notes
- id: zero-recovery
  call: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature recovers zero reverts with INVALID_SIGNER
  for:
  - justification
  - what
- id: approve
  source: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve succeeds
  for:
  - justification
  - what
- id: name
  call: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  fn: name()(string)
  is: Tether USD
  says: the token's name on chain is Tether USD
  for:
  - what
- id: symbol
  call: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol on chain is USDT
  for:
  - what
- id: supply
  call: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  fn: totalSupply()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the supply is 2^256-1 units at the block
  for:
  - what
  - whose
- id: holder-bal
  call: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca0dfea910cd4e8ff3511f48c45fe3e62208734b'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: 0xca0d...734b holds the whole supply at the block
  for:
  - what
  - whose
- id: mint-sender
  source: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  file: src/MyContract.sol
  line: 13
  has: _mint(msg.sender, initialSupply);
  says: the constructor mints the initial supply to the account that creates the token
  for:
  - what
  - whose
- id: mint-log
  logs: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000ca0dfea910cd4e8ff3511f48c45fe3e62208734b'
  from: 24988312
  to: 24988312
  count: 1
  has: ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
  says: in its creation block 24,988,312 the token minted 2^256-1 units to 0xca0d...734b
  for:
  - what
  - whose
- id: deployed-before
  code: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  at: 24988311
  is: empty
  says: the token had no code at block 24,988,311
  for:
  - what
- id: deployed-at
  code: '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  at: 24988312
  is: contract
  says: the token has code from block 24,988,312
  for:
  - what
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f'
  is: '0'
  says: the token contract holds 0 ETH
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
- who: r-e462b0ea, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyToken 0xe462b0ea is a solmate ERC20 named Tether USD (USDT) on chain. permit recovers the EIP-712
    signature with plain ecrecover and requires a non-zero recovery equal to owner (line 154). Under EIP-8151 a
    holder whose account has real code gets a zero recovery, so its permit reverts with INVALID_SIGNER. approve
    (lines 68-74) sets the same allowance by a direct call. There is no owner, pause or upgrade path, so both paths
    are live and nobody can change them. Created at block 24,988,312, it minted 2^256-1 units to its creator 0xca0d...734b,
    and that account holds the whole supply at block 26,438,999. The contract holds 0 ETH. Rated INFORMATIONAL,
    PQ-19 signed-shortcut-lost, migration notice, impact liveness, whose operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code plus pinned-block checks establish live signed approvals lost under migration while direct approvals survive; supply and deployment claims match; no duplicate."
  claims: "d5d5fc53941c224e6f9a60f38ed221680b693658be8251dd5098e91ad52e9e55"
related: []
---

## What happens

This token, named Tether USD (USDT) on chain, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The account that created it holds its whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xe462b0eac5cd0940a12e0e3509a654ebe4b3f76f#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

MyToken is solmate ERC20 with only a constructor that mints the initial supply to msg.sender (MyContract.sol line 13); it overrides nothing. permit (ERC20.sol lines 116-160) checks the caller's deadline (line 125), builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires the recovered address to be non-zero and equal to owner (line 154) before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts with INVALID_SIGNER, the same revert a call with an empty signature gets at the block. approve (lines 68-74) sets the caller's allowance with no signature; a direct call returns true at the block. The contract has no owner, pause or other guard, so both paths are live. It was created at block 24,988,312 and minted 2^256-1 units to its creator 0xca0d...734b, which holds the whole supply at block 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 116-160).
- Ruled out: a closed or dormant path: permit and approve have no owner, flag or pause; their only guards are the caller's deadline and the signature (lines 125, 154).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and permit is checked in the same call that uses it; nothing breaks with nobody migrating.
- Ruled out: an upgrade path: the scaffold read no proxy slots, and the source has no delegatecall or upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
