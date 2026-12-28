---
id: kftoken-351b1da2-signed-shortcut-lost
format: 2
title: KF token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  name: KFToken
  code: verified
  code_url: https://etherscan.io/address/0x351b1da209978a48e3190090a018166a6f6f43ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb21756c8aadc2b91b6259a1155fc3c9641275627'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: source
checks:
- id: permit
  source: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  file: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.0.2/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  file: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.0.2/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all gas
  for:
  - notes
- id: approve
  source: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  file: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.0.2/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  fn: name()(string)
  is: Kriptofoni Token
  says: the token's name is Kriptofoni Token
  for:
  - what
- id: owner
  call: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  fn: owner()(address)
  is: '0xb21756c8aadc2b91b6259a1155fc3c9641275627'
  says: the token's owner
  for:
  - what
  - whose
- id: owner-balance
  call: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb21756c8aadc2b91b6259a1155fc3c9641275627'
  is: '1000000000000000000000000000'
  says: the owner holds 1 billion KF
  for:
  - what
  - whose
- id: supply
  call: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the whole supply is 1 billion KF, all the owner's
  for:
  - what
  - whose
- id: safe
  call: '0xb21756c8aadc2b91b6259a1155fc3c9641275627'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - what
- id: safe-owners
  call: '0xb21756c8aadc2b91b6259a1155fc3c9641275627'
  fn: getOwners()(address[])
  is:
  - '0x59cbd3162c5072ba01f56e13d8b0fc598104b663'
  says: the Safe has one owner
  for:
  - notes
- id: approve-tx
  tx: '0x7955178a94ee49c65c9d79046577274d5ec6ca9e67139555604b14b2b3899c6f'
  to: '0xb21756c8aadc2b91b6259a1155fc3c9641275627'
  ok: true
  says: the transaction behind the token's only Approval log went to the owner Safe and succeeded
  for:
  - notes
- id: no-proxy
  storage: '0x351b1da209978a48e3190090a018166a6f6f43ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: safe-threshold
  call: '0xb21756c8aadc2b91b6259a1155fc3c9641275627'
  fn: getThreshold()(uint256)
  is: '1'
  says: one owner signature runs the Safe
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
- who: r-351b1da2, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KFToken, an ERC-20 token with an ECDSA-only permit. PQ-19, INFORMATIONAL. Its one approval, which
    the reader took for a permit, was a call of the Safe that owns it. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. The Safe that owns it holds all of it."
  claims: "03e9b2c8a2d93f924517551650018a2a59c11edbaf27ee44376e2e40a0891718"
related: []
---

## What happens

Kriptofoni Token (KF) lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps working. The whole supply sits with the owner, a Safe multisig.

## Evidence

- [permit](https://etherscan.io/address/0x351b1da209978a48e3190090a018166a6f6f43ab#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

permit (OpenZeppelin v5.0.2 ERC20Permit, lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover (the ecrecover precompile with all gas, ECDSA.sol line 142) and reverts unless it equals owner; then it sets the allowance. approve (ERC20.sol lines 132-136) sets the same allowance for the caller with no signature. KFToken itself (lines 9-18) adds only a fixed 1B supply minted once in the constructor and Ownable; owner() is a Safe 1.4.1 proxy (1-of-1, owner 0x59cbd3162c5072ba01f56e13d8b0fc598104b663) that holds the whole supply at the block. The token's only Approval log to block 26,720,000 (block 23,261,125) comes from transaction 0x7955178a…c6f, which the Safe's owner sent to the Safe (execTransaction calling approve), not a permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit asks ECDSA only (lines 61-64); no isValidSignature in the source.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 142).
- Ruled out: a proxy or an upgrade: the EIP-1967 implementation slot is empty and the tool found no upgrade selector.
- Ruled out: a permit in use: the one Approval at block 23,261,125 is a direct approve sent through the owner Safe; the Safe has real code and could never sign a permit with ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
