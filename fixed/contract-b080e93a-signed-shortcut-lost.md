---
id: contract-b080e93a-signed-shortcut-lost
format: 2
title: This pair's LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  code: bytecode
  code_url: https://etherscan.io/address/0xb080e93a4df61928ed840c713cd5e5a013c96964#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set LP allowances with approve instead of permit before the holder's account takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-deadline
  bytecode: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  has: 42841015611e43576040805162461bcd60e51b815260206004820152601260248201527f556e697377617056323a2045585049524544
  says: permit reverts with EXPIRED when block.timestamp is past the deadline
  for:
  - what
- id: permit-nonce
  bytecode: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  has: 6003546001600160a01b03808916600081815260046020908152604080832080546001808201909255
  says: permit reads the domain separator and reads and increments the owner's nonce in mapping slot 4
  for:
  - what
- id: permit-recover
  bytecode: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  has: 855afa158015611f79573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590611faf5750886001600160a01b0316816001600160a01b0316145b612000576040805162461bcd60e51b815260206004820152601c60248201527f556e697377617056323a20494e56414c49445f5349474e4154555245
  says: permit staticcalls the recovery with all gas and reverts with INVALID_SIGNATURE unless the recovered address
    is nonzero and equals owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  has: 61200b898989612d25565b
  says: after the signature check, permit calls the internal approve routine at 0x2d25 with owner, spender and value
  for:
  - evidence-2
- id: approve-body
  bytecode: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  has: 6000610de0338484612d25565b
  says: approve calls the same internal approve routine with msg.sender as owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bf387a01084fdaf1a0e2cfda09a52c48ad1ce881c0ff665524b9a7166da9a27f20ccc910c3a5c7e7db0de5ed20e400cb84d21d8aac93b421383a421cc38f1d89c'
  is: 0x
  says: a permit signed with ECDSA by the key of 0x7e5f…5bdf for its own address is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  data: '0xd505accf000000000000000000000000b6d157abf8e5637b354ba0020612a56987f89b2e000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bf387a01084fdaf1a0e2cfda09a52c48ad1ce881c0ff665524b9a7166da9a27f20ccc910c3a5c7e7db0de5ed20e400cb84d21d8aac93b421383a421cc38f1d89c'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'the same signature naming another owner is refused: the recovered address must equal the owner'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: totalSupply()(uint256)
  args: []
  is: '100000000000000000000'
  says: the LP supply is 1e20 units
  for:
  - notes
- id: creator-lp
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6d157abf8e5637b354ba0020612a56987f89b2e'
  is: '99999999999999999000'
  says: the creator account holds all LP units but 1,000
  for:
  - action
- id: zero-lp
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 LP units sit at the zero address
  for:
  - notes
- id: creator-slot
  storage: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  slot: 7
  is: '0xb6d157abf8e5637b354ba0020612a56987f89b2e'
  says: slot 7 stores the creator account
  for:
  - notes
- id: creator-code
  code: '0xb6d157abf8e5637b354ba0020612a56987f89b2e'
  is: empty
  says: the creator account has no code at the block
  for:
  - notes
- id: creator-nonce
  nonce: '0xb6d157abf8e5637b354ba0020612a56987f89b2e'
  min: 260
  says: the creator account has sent transactions
  for:
  - notes
- id: not-factory-pair
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xA3df51C61D80b6003288E7c1C1331236074942Be'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0x0000000000000000000000000000000000000000'
  says: the factory the pair names has no pair registered for its two tokens
  for:
  - notes
- id: token0
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: token0()(address)
  args: []
  is: '0xA3df51C61D80b6003288E7c1C1331236074942Be'
  says: token0 of this pair
  for:
  - notes
- id: token1
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: token1()(address)
  args: []
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: token1 of this pair is WETH
  for:
  - notes
- id: factory
  call: '0xb080e93a4df61928ed840c713cd5e5a013c96964'
  fn: factory()(address)
  args: []
  is: '0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f'
  says: the factory address the pair names
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b080e93a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-recover and permit-ok/permit-wrong-owner show ECDSA-only permit, live at the block; approve-body shows approve sets the same allowance by direct call"
  claims: "33b063fd6e8ef2e8d378a9358cbbd5c527e8327eec91b28d2d4e80575bc66985"
related: []
---

## What happens

This unverified pair's LP token sets an allowance by permit when an ECDSA signature recovers to the holder; only a deadline and the holder's nonce guard it: the path is live. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve works by direct call.

## Evidence

- [permit](https://etherscan.io/address/0xb080e93a4df61928ed840c713cd5e5a013c96964#code) (unverified code) recovers the signer with ECDSA, requires it to be the holder and never asks ERC-1271.
- [approve](https://etherscan.io/address/0xb080e93a4df61928ed840c713cd5e5a013c96964#code) sets the caller's own allowance through the same internal function permit uses, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) reverts with EXPIRED when the deadline is past, reads and increments the holder's nonce in mapping slot 4, builds the EIP-712 Permit digest with the standard typehash, calls the recovery precompile with all remaining gas (GAS before STATICCALL), and reverts with INVALID_SIGNATURE unless the result is nonzero and equals owner; it then calls the internal approve routine, which writes allowance[owner][spender] in mapping slot 2. approve (0x095ea7b3) calls the same routine with msg.sender as owner. A signature made by a fresh key for its own address is accepted at the block; the same signature with another owner reverts. Of the LP supply of 1e20, the creator account (stored in slot 7, an account without code that has sent transactions) holds all but the 1,000 units at the zero address, so it is the holder this concerns.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code; a holder with real code has no signed path.
- Ruled out: a rated issue: the recovery forwards all gas, so no fixed gas amount; no signature is stored or rechecked later.
- Ruled out: path closed: permit's guards are the deadline, the per-holder nonce and the signature; no flag or owner switch sits on it.
- Ruled out: a factory pair: the factory the pair names returns the zero address for its two tokens, so it registered no such pair.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
