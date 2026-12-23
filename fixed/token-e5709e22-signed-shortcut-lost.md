---
id: token-e5709e22-signed-shortcut-lost
format: 2
title: Starz token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only after moving its account to real code, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d#code
  copies: 35
  family: 1d1eabad9a3ae6c18e4278484606b18c
  upgradeable: 'no'
  admin: '0x45950dbe17e98ec83dab94c500320b57ef1c24de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with a direct approve call instead of
  permit.
evidence_level: source
checks:
- id: recover
  source: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  file: __Token__.sol
  lines:
  - 1414
  - 1416
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner unless it equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  file: __Token__.sol
  line: 894
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin
  for:
  - what
- id: zero
  source: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  file: __Token__.sol
  lines:
  - 895
  - 896
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is returned as InvalidSignature, which _throwError turns into a revert
  for:
  - evidence-1
  - justification
  - what
- id: zero-call
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x45950dbe17e98ec83dab94c500320b57ef1c24de'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 29
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose recovery returns zero reverts with ECDSAInvalidSignature
  for:
  - evidence-1
  - what
- id: live
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x45950dbe17e98ec83dab94c500320b57ef1c24de'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e4600000000000000000000000079f8b25e324d4e981eabd3e3bffca4124e63fded00000000000000000000000045950dbe17e98ec83dab94c500320b57ef1c24de'
  says: a permit with a wrong signature reverts at the owner comparison (ERC2612InvalidSigner), so the path is live
  for:
  - what
- id: approve
  source: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  file: __Token__.sol
  lines:
  - 1161
  - 1165
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of msg.sender for a spender without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-int
  source: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  file: __Token__.sol
  lines:
  - 1339
  - 1346
  has: _allowances[owner][spender] = amount;
  says: _approve writes the allowance with no list or context check
  for:
  - evidence-2
  - what
- id: approve-code
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x7e0dcdb5c619f879cf12df58bd8a7853ff59d7de'
  is: true
  says: approve called from an account with real code (the token's pair) succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pair-code
  code: '0x7e0dcdb5c619f879cf12df58bd8a7853ff59d7de'
  is: contract
  says: the pair is an account with real code
  for:
  - notes
- id: no1271
  selector: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-proxy
  storage: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: deploy-before
  code: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  at: 21914069
  is: empty
  says: no code at the address at block 21,914,069
  for:
  - notes
- id: deploy-at
  code: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  at: 21914070
  is: contract
  says: the code is there from block 21,914,070
  for:
  - notes
- id: name
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: name()(string)
  is: Starz
  says: the token's name is Starz
  for:
  - what
- id: symbol
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: symbol()(string)
  is: Starz
  says: the token's symbol is Starz
  for:
  - what
- id: supply
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the total supply is 1e24 raw units
  for:
  - notes
- id: owner
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: owner()(address)
  is: '0x45950dbe17e98ec83dab94c500320b57ef1c24de'
  says: owner() at the block
  for:
  - notes
- id: ownerbal
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x45950dbe17e98ec83dab94c500320b57ef1c24de'
  is: '0'
  says: the owner holds none of the token
  for:
  - notes
- id: pairbal
  call: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7e0dcdb5c619f879cf12df58bd8a7853ff59d7de'
  is: '86237694609905236164509'
  says: the pair holds 86237694609905236164509 raw units
  for:
  - notes
- id: pair-token1
  call: '0x7e0dcdb5c619f879cf12df58bd8a7853ff59d7de'
  fn: token1()(address)
  is: '0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d'
  says: the pair trades this token
  for:
  - notes
- id: pair-token0
  call: '0x7e0dcdb5c619f879cf12df58bd8a7853ff59d7de'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: against WETH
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
- who: r-e5709e22, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Starz token 0xe570: permit is ECDSA only (ECDSAInvalidSignature on a zero recovery; ERC2612InvalidSigner
    on a mismatch); approve stays open; the transfer restrictions do not touch _approve, so permit is live. The
    owner holds none of the 1e24 supply; EOAs and the WETH pair (about 8.6e22) hold it. whose empty. LOW -> INFORMATIONAL
    PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm live ECDSA-only permit and surviving direct approve, matching PQ-19; no other finding covers this issue."
  claims: "ac434b25191596e86a1a491e85195e8984ef1bc9e8614909bba594f1509bec5e"
related: []
---

## What happens

The Starz token lets a holder set an allowance by a direct approve call or by an ECDSA-signed permit, which is open today. A holder whose account takes real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d#code) recovers the signer with ECDSA, reverts on a zero recovery or any address but the owner, and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xe5709e22a2dafe4c4021c9c2daf2e65e2cbbf12d#code) sets the caller's allowance for a spender with no signature.

## Reviewer notes

### Mechanism

permit (lines 1397-1420) rejects a passed deadline, builds the EIP-712 Permit hash with the owner's nonce, and recovers the signer with ECDSA.recover, whose tryRecover calls the ecrecover builtin with all gas (line 894). A zero result returns InvalidSignature (lines 895-896), and _throwError reverts with ECDSAInvalidSignature (lines 913-914); a non-zero result other than the owner argument reverts with ERC2612InvalidSigner (lines 1415-1416). Under EIP-8151 ecrecover returns zero for an owner with real code, so that owner's permit reverts with ECDSAInvalidSignature. The runtime code holds no isValidSignature selector. _approve (lines 1339-1346) writes the allowance with no list or context check, and approve (lines 1161-1165) sets the same allowance for msg.sender; a call of approve from an account with real code returns true at the block. At block 26,438,999 a permit call with a wrong signature reaches the owner comparison and reverts with ERC2612InvalidSigner, and one whose recovery is zero reverts with ECDSAInvalidSignature, so the signed path is live. The address is a standalone token: code appears at block 21,914,070, the EIP-1967 implementation slot is empty and there is no upgradeTo function.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no isValidSignature(bytes32,bytes) selector and permit compares the recovered address only (lines 1414-1416).
- Ruled out: a closed signed path: permit has no pause, phase or list guard, and calls at the block reach the recovery and the owner comparison.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover builtin (line 894), not a call with a constant gas amount.
- Ruled out: an unused implementation: the constructor sets its name and mints its supply at deployment, the EIP-1967 implementation slot is empty and the code has no upgradeTo function.
- Ruled out: who holds the supply: totalSupply() is 1e24 raw units and owner() holds none; its WETH pair 0x7e0dcdb5c619f879cf12df58bd8a7853ff59d7de holds 86,237,694,609,905,236,164,509 of them. The other holders were not listed, so whose stays open.
- Ruled out: copies: the row counts 35 addresses with this code; the dossier lists none, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
