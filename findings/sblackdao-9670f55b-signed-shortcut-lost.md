---
id: sblackdao-9670f55b-signed-shortcut-lost
format: 2
title: sBLKD holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  name: sBlackDAO
  code: verified
  code_url: https://etherscan.io/address/0x9670f55b4edd10c590c3de3511d47e847be776cd#code
  copies: 2
  family: 0cdca86edf3268b098978be905235a99
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly, not by permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: contracts/types/ERC20Permit.sol
  line: 54
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: contracts/types/ERC20Permit.sol
  lines:
  - 55
  - 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call, then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: contracts/types/ERC20Permit.sol
  line: 48
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only time guard on permit is the signer's own deadline
  for:
  - what
- id: permit-nonce
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: contracts/types/ERC20Permit.sol
  line: 50
  has: _useNonce(owner)
  says: permit consumes the owner's own nonce
  for:
  - what
- id: ecrecover
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: contracts/cryptography/ECDSA.sol
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile, whose answer EIP-8151 changes for accounts with real code
  for:
  - action
  - what
- id: approve-direct
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: 'contracts/6_sBlackDAO

    .sol'
  lines:
  - 203
  - 206
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: 'contracts/6_sBlackDAO

    .sol'
  line: 74
  has: ERC20("Staked BLKD", "sBLKD", 9)
  says: the token is Staked BLKD, symbol sBLKD
  for:
  - what
- id: init-clear
  source: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  file: 'contracts/6_sBlackDAO

    .sol'
  lines:
  - 96
  - 110
  has: initializer = address(0);
  says: initialize sets the staking contract and clears the initializer, so it runs once
  for:
  - evidence-2
  - what
- id: setup-staking
  call: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  fn: stakingContract()(address)
  args: []
  is: '0xf9fcb8a88f05b3caeec873394058fc54a98c2070'
  says: 'the staking contract is set: initialize has run'
  for:
  - evidence-2
  - what
- id: setup-done
  storage: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  slot: '0x6'
  is: 0
  says: the initializer slot is cleared, so setup cannot run again
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
- id: no1271-shl
  bytecode: '0x9670f55b4edd10c590c3de3511d47e847be776cd'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted left one bit
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9670f55b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): sBLKD''s permit checks ECDSA only against
    the owner; approve does the same directly. Live: set up, with no pause or cap on permit. The refuter agreed;
    the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA/ecrecover and needs signer == owner (ERC20Permit.sol 48-57, ECDSA.sol 170); approve (6_sBlackDAO.sol 203-206) stays; initializer slot 6 is 0, stakingContract set"
  claims: "2886bd89a366bf67254da020af5bd2b9877cd334ca3ea7063364cea7ed804b39"
related: []
---

## What happens

sBLKD lets a holder approve a spender by an ECDSA-signed permit or by calling approve. It is set up, and permit checks only the deadline, nonce and signature, so it is live. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x9670f55b4edd10c590c3de3511d47e847be776cd#code) recovers the owner with ECDSA and asks no contract; approve needs no signature.
- [initialize](https://etherscan.io/address/0x9670f55b4edd10c590c3de3511d47e847be776cd#code) has run: the staking contract is set and the one-time initializer is cleared.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 39-58) requires the deadline not passed (48), consumes the owner's nonce (50), recovers the signer with the ECDSA library (54; plain ecrecover, ECDSA.sol 170) and requires it to equal the owner named in the call (55), then calls _approve (57), which sBlackDAO overrides to write the allowance transferFrom spends (242-249). approve (203-206) sets the same allowance for msg.sender without a signature. initialize (96-110), callable once by the deployer, credits all gons to the staking contract and clears the initializer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 54-55); neither 1626ba7e nor its shifted form 2c4d74fc is in the runtime code.
- Ruled out: a contract-level guard on permit (pause, window, cap, role): none on lines 39-58 or in _approve (242-249).
- Ruled out: a proxy or delegate running this code: the study's runs table lists none; the address is set up by its own constructor and initialize.
- Ruled out: debtBalances limits transferFrom per holder (line 198), set by the treasury; it does not gate permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
