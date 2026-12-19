---
id: contract-a459b5b1-rotate-signer-before-migrating
format: 2
title: Bridge validator must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The one validator stops counting once its account takes real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  code: bytecode
  code_url: https://etherscan.io/address/0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94c1bc442cbab71209e54747c853f41c4e5a7b15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the validator with setValidator before its account moves to real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  has: 60015afa15
  says: the code calls address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent
  for:
  - evidence-1
  - what
- id: bridgein
  selector: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  fn: bridgeIn(uint256,uint256,address,uint256,bytes[])
  says: bridgeIn(uint256,uint256,address,uint256,bytes[]) exists
  for:
  - what
- id: setval
  selector: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  fn: setValidator(address,bool)
  says: setValidator(address,bool) exists
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-gate
  bytecode: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  has: 5f546001600160a01b0316330361128d57565b63118cdaa760e01b
  says: the owner check compares the caller with slot 0 and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  fn: owner()(address)
  is: '0x94C1bC442cBAb71209e54747c853f41c4e5a7B15'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x94c1bc442cbab71209e54747c853f41c4e5a7b15'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
- id: valcount
  call: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  fn: validatorCount()(uint256)
  is: '1'
  says: one validator
  for:
  - justification
  - what
- id: threshold
  call: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  fn: threshold()(uint256)
  is: '1'
  says: threshold is 1
  for:
  - what
- id: validator
  call: '0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4'
  fn: isValidator(address)(bool)
  args:
  - '0xFd69370dA2FE9A324F54539b8A8B4EBb47110c0E'
  is: 'true'
  says: this address is the validator
  for:
  - justification
  - what
- id: val-code
  code: '0xfd69370da2fe9a324f54539b8a8b4ebb47110c0e'
  is: empty
  says: the validator account has no code yet
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a459b5b1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: whose: the card omits what bridgeIn gives out (the bridge has MINTER_ROLE on PLANES and a mint call
    in its code; holds $0); minor omission, not wrong'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge validator must rotate its key before its account takes real code. This token bridge takes
    validator signatures in bridgeIn and recovers them with ECDSA. It has one validator at threshold 1; the owner
    can replace validators with setValidator. A validator whose account takes real code stops counting; an EIP-7702
    delegation keeps working. Replace the validator with setValidator before its account moves to real code; an
    EIP-7702 delegation keeps INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This token bridge takes validator signatures in bridgeIn and recovers them with ECDSA. It has one validator at threshold 1; the owner can replace validators with setValidator. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4#code) calls the ecrecover precompile once and has no ERC-1271 selector.
- [setValidator](https://etherscan.io/address/0xa459b5b1dc71a9cc7cd84ff898919b7b44a39db4#code) is guarded by an owner check; the owner is an ordinary account.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. bridgeIn(uint256,uint256,address,uint256,bytes[]) is present. The only STATICCALL in the code is to address 1 (ecrecover) with all remaining gas at 0x170c, and neither ERC-1271 selector appears, so a validator with real code is not asked. A bool mapping at slot 8 (isValidator) is written by setValidator(address,bool), which runs the owner check at 0x127a (slot 0 owner, caller must match, else OwnableUnauthorizedAccount). State at the block: not paused, validatorCount 1, threshold 1, validator 0xFd69..0c0E has no code and has sent nothing, owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector (0x1626ba7e, 0x20c13b0b) in the code.
- Ruled out: Not a gas finding: the recovery forwards all gas.
- Ruled out: Owner can act without a signature: setValidator is a direct owner call.
- Ruled out: Last two calls (blocks 26237908, 26237912) were the owner's setSupportedChain, not signature paths.

### Questions

- Bytecode only: that bridgeIn compares each recovered address with the isValidator mapping and counts them against threshold is read from jump flow, not shown by a check.
- Who holds the validator key 0xFd69... and whose funds the bridge releases are not established; the bridge holds no PLANES and no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
