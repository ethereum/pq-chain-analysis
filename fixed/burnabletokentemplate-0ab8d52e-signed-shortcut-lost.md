---
id: burnabletokentemplate-0ab8d52e-signed-shortcut-lost
format: 2
title: BurnableTokenTemplate holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; calling approve directly keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  name: BurnableTokenTemplate
  code: verified
  code_url: https://etherscan.io/address/0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb#code
  copies: 2
  family: 9e6cc2e3c15bcae1552bf3c2ce532eeb
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: code
  code: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  is: contract
  bytes: 6090
  says: this address runs its own 6,090-byte token code
  for:
  - notes
- id: proxy-slot
  storage: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: admin-slot
  storage: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: init-slot
  storage: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  says: 'the initializer version at this address is 0: it was never initialized'
  for:
  - evidence-2
  - what
- id: owner-unset
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner
  for:
  - evidence-2
  - what
- id: no-supply
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: 'no tokens exist: the total supply is zero'
  for:
  - evidence-2
  - what
- id: name-empty
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  fn: name()(string)
  args: []
  is: ''
  says: the token has no name
  for:
  - evidence-2
  - what
- id: init-open
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: BurnableTokenTemplate.sol
  lines:
  - 21
  - 27
  has: ) external initializer {
  says: initialize is external and guarded only by the one-time initializer modifier
  for:
  - evidence-2
  - what
- id: init-first
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: Initializable.sol
  line: 117
  has: bool initialSetup = initialized == 0 && isTopLevelCall;
  says: the first initialization is allowed while the version is 0
  for:
  - evidence-2
  - what
- id: init-call
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  data: '0x4dc556e600000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000004546573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: 'initialize succeeds from an arbitrary address at the block: anyone can still set it up'
  for:
  - evidence-2
  - what
- id: permit-fn
  selector: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: function permit(
  says: permit is the EIP-2612 signed approval entry point
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the holder named in the call
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly
  for:
  - what
- id: empty-recovery
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ECDSA.sol
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: an empty recovery answer is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes the call revert
  for:
  - what
- id: no-1271
  bytecode: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the code
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - what
- id: approve-fn
  selector: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-1
  - what
- id: approve-body
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ERC20Upgradeable.sol
  lines:
  - 150
  - 154
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-write
  source: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  file: ERC20Upgradeable.sol
  line: 312
  has: $._allowances[owner][spender] = value;
  says: the allowance is written for the owner and spender
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a direct approve call succeeds at the block
  for:
  - action
  - justification
  - what
- id: valid-sig
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  data: '0xd505accf00000000000000000000000017bfc0ad9295a472276fd2aca6cc41b278eaa0cd000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c15080bb5d38b8105448481362eafbf4b0b9134cd39f6fad1db6cef7854aaa643127f31fb9977db94ccd715e7d5dfa8a7cf34e680586fe7f6353531cbd9ec5557'
  from: '0x00000000000000000000000000000000000dEaD0'
  is: 0x
  says: a permit signed off chain with a fresh holder key over the contract's own domain succeeds from an unrelated
    sender
  for:
  - evidence-3
  - justification
  - what
- id: mismatch
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c15080bb5d38b8105448481362eafbf4b0b9134cd39f6fad1db6cef7854aaa643127f31fb9977db94ccd715e7d5dfa8a7cf34e680586fe7f6353531cbd9ec5557'
  from: '0x00000000000000000000000000000000000dEaD0'
  reverts_with: '0x4b800e46'
  says: a permit whose recovered address is not the named holder reverts with the invalid-signer error
  for:
  - evidence-3
- id: erc1271-absent
  call: '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  data: '0x1626ba7edd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f202500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'calling ERC-1271 isValidSignature on the contract reverts: the code has no contract-wallet path'
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: copy-code
  code: '0x5b0561caf66d8deae655ee9d6b3da2b0a1cb6793'
  is: contract
  bytes: 6090
  says: the other address in this code family holds 6,090 bytes of code
  for:
  - notes
- id: copy-typehash
  bytecode: '0x5b0561caf66d8deae655ee9d6b3da2b0a1cb6793'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: 'the other address''s code holds the EIP-2612 permit typehash: it runs the same token code'
  for:
  - notes
- id: copy-init-slot
  storage: '0x5b0561caf66d8deae655ee9d6b3da2b0a1cb6793'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  says: 'the other copy was never initialized either: its initializer version is 0'
  for:
  - notes
- id: copy-owner
  call: '0x5b0561caf66d8deae655ee9d6b3da2b0a1cb6793'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the other copy has no owner
  for:
  - notes
- id: copy-supply
  call: '0x5b0561caf66d8deae655ee9d6b3da2b0a1cb6793'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the other copy has no supply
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
- who: r-0ab8d52e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: BurnableTokenTemplate never-initialized standalone token (initializer
    still open, no name/supply/owner; other copy 0x5b0561ca also uninitialized); permit uses ECDSA against holder
    with no ERC-1271, direct approve stays open; valid permit succeeds at block'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSA.recover against owner with no ERC-1271 selectors, approve is direct; template never initialized (initializer open), valid permit succeeds at block."
  claims: "994becf4af33013a3a496d388652d8be8ae6d8ab4ef3694fd3344758efc17124"
related: []
---

## What happens

This token lets a holder set an allowance with an ECDSA permit signature or a direct approve call. It was never set up: it has no name, supply or owner, and anyone can still initialize it. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's allowance directly.
- The [contract](https://etherscan.io/address/0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb#code) was never initialized: its initializer version, owner and supply are zero, and anyone can still call initialize.
- [A valid permit](https://etherscan.io/address/0x0ab8d52e2f554e5605de8968af4bd4686dfd90cb#code) signed with a fresh key succeeds at the block, a wrong holder reverts, and calling ERC-1271 on the contract reverts.

## Reviewer notes

### Mechanism

BurnableTokenTemplate is an OpenZeppelin ERC-20 token with EIP-2612 permit. permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline, hashes the permit over owner, spender, value, the owner's nonce and the deadline with the domain separator, and recovers the signer with ECDSA.recover (line 66). The recovered address must equal the owner named in the call (line 67); on a match permit sets that owner's allowance (line 71). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 148) and reverts on an empty answer (lines 149-151 and 173). The code has no ERC-1271 path (both isValidSignature selectors are absent). approve (ERC20Upgradeable.sol lines 150-154) sets the caller's own allowance with no signature (line 312 writes it). The contract is not a proxy (EIP-1967 implementation and admin slots empty) and was never initialized: the Initializable slot is 0, owner() is zero, totalSupply() is 0 and name() is empty. initialize (BurnableTokenTemplate.sol lines 21-37) has no caller check and the initializer modifier allows the first call while the version is 0 (Initializable.sol line 117); an eth_call of initialize from an arbitrary address succeeds at the block. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers and approve keeps working. The other address running this code, 0x5b0561caf66d8deae655ee9d6b3da2b0a1cb6793, is also never initialized.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a holder with real code: the code has neither isValidSignature selector and permit calls no other contract, so a holder with real code is never asked.
- Ruled out: A fixed gas amount on the recovery: ECDSA.recover calls the ecrecover builtin (ECDSA.sol line 148) and no gas literal is set, so all remaining gas is forwarded.
- Ruled out: A signature checked later after another party relied on it: permit is checked in the same call that uses it; no party holds a signature for a later recheck.
- Ruled out: A closed or dead signed path: a permit signed with a fresh key succeeds at the block, so the signed path is live today.
- Ruled out: No direct path: approve exists and a direct approve call succeeds at the block.
- Ruled out: Proxies, clones or dependents in use: the study's runner table lists no proxy, clone, delegate or 7702 runner for this code; its other direct copy, 0x5b0561caf66d8deae655ee9d6b3da2b0a1cb6793, is also never initialized (initializer slot 0, owner zero, supply 0).
- Ruled out: A set-up token with holders: the contract was never initialized (initializer slot 0, owner zero, supply 0, name empty), so this is a dormant notice; anyone can still initialize it (an eth_call of initialize from an arbitrary address succeeds).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
