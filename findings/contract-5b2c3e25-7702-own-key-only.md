---
id: contract-5b2c3e25-7702-own-key-only
format: 2
title: Solver account locks its ETH if it replaces its delegation with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account real code; the EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b2c3e25243634732ee94525ae98aec404c82506'
  code: verified
  code_url: https://etherscan.io/address/0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3#code
  copies: 3
  family: '0xff07562107a558b15ad0b490b8f57879a62edf5a8b005c3d5b8b63990d4d7909'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the ETH out, or switch to logic that checks another key, before replacing this account's EIP-7702 delegation
  with real code.
evidence_level: source
checks:
- id: deleg
  code: '0x5b2c3e25243634732ee94525ae98aec404c82506'
  is: delegation
  target: '0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3'
  says: the account holds an EIP-7702 delegation to the SolverAccount logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5b2c3e25243634732ee94525ae98aec404c82506'
  is: '1717708205467052'
  says: the account holds about 0.0017 ETH
  for:
  - action
  - evidence-2
  - what
  - whose
- id: team
  source: '0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 1
  has: Copyright (C) Polytope Labs Ltd.
  says: the logic is Polytope Labs' code
  for:
  - what
- id: rawsig
  source: '0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 176
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature counts only if it recovers to the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: userop
  source: '0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 134
  has: if (!_rawSignatureValidation(userOpHash, solverSignature)) return ERC4337Utils.SIG_VALIDATION_FAILED;
  says: intent selection operations are also checked against the account's own key
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 188
  has: 'return _rawSignatureValidation(hash, signature) ? bytes4(0x1626ba7e) : bytes4(0xffffffff);'
  says: ERC-1271 signatures pass the same own-address test
  for:
  - evidence-1
  - what
- id: exec
  source: '0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3'
  file: src/apps/intentsv2/SolverAccount.sol
  line: 205
  has: return caller == address(entryPoint()) || super._erc7821AuthorizedExecutor(caller, mode, executionData);
  says: batches run only for the entry point or the account itself
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b2c3e25, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegated to Polytope Labs'' SolverAccount, whose checks accept only a signature
    recovering to the account itself and whose execute only the EntryPoint or the account may call: INFORMATIONAL
    under PQ-20 (was LOW), funds-locked if it took real code. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation and 0.0017 ETH confirmed on node; SolverAccount.sol:176 and :188 accept only signatures recovering to address(this), and execute is limited to the entry point or self (:205)."
  claims: "8e8649a1522667914ca95a529abaa0a6c6aece5834e3ff8fc48880e4d6a55065"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "abb52731b476348ca4040c7fb99c9c41a338ae1fd828e839343548cf3e850669"
related: []
---

## What happens

This account runs Polytope Labs' solver account logic by EIP-7702, which accepts operations and signatures only when they recover to the account's own address. As real code, its key's signatures stop counting and its ETH is locked.

## Evidence

- The [verified logic](https://etherscan.io/address/0xfcd233b937d7622aac63ced3c9a1a12f4a6b64e3#code) accepts a signature only if it recovers to the account's own address, for operations and ERC-1271 alike.
- The [account](https://etherscan.io/address/0x5b2c3e25243634732ee94525ae98aec404c82506) holds an EIP-7702 delegation to that logic and 0.0017 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to SolverAccount. validateUserOp (lines 103-140, entry point only) accepts a 65-byte signature through Account._validateUserOp, or a 162-byte intent selection whose solver signature is also checked by _rawSignatureValidation (line 134). _rawSignatureValidation (line 176) requires ECDSA.recover(hash, signature) == address(this); isValidSignature (line 188) uses the same test. execute (ERC-7821) runs batches only for the entry point or the account itself (line 205 and the base's line 68). There is no stored key, owner or second signer. Under EIP-8151 the delegation still recovers. If the account takes this logic as real code, recovery of its own address returns nothing, so no operation or ERC-1271 signature passes, and EIP-3607 stops it sending transactions itself, so the ETH it holds stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: a stored key or owner beside the account's own key: the logic has no storage-based signer; _rawSignatureValidation compares only with address(this) (line 176).
- Ruled out: an ERC-1271 path that asks another key: isValidSignature uses the same own-address test (line 188).
- Ruled out: a failure under EIP-8151 with nobody migrating: the account holds a delegation, which still recovers, and the dossier lists no replays for this code.
- Ruled out: a team that must act: the key holder is the solver that delegated this account; the logic's author, Polytope Labs, holds no key here, so no project is set.
- Ruled out: other copies: the dossier counts 4 addresses with this code; this card covers only this address's own state (0.0017 ETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
