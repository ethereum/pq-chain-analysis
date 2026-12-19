---
id: testoft-2669d0df-signed-shortcut-lost
format: 2
title: TestOFT accounts that take real code lose delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: An account loses only the signed way to delegate, and only by moving to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  name: TestOFT
  code: verified
  code_url: https://etherscan.io/address/0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58#code
  copies: 2
  family: 833402c30f0d89d8490c8d6c42e68fec
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell accounts that will take real code to call delegate directly; delegateBySig stops working for them.
evidence_level: source
checks:
- id: code
  code: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  is: contract
  bytes: 17376
  says: the address holds 17,376 bytes of contract code at the block
  for:
  - notes
- id: not-proxy
  storage: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so this address is not a proxy
  for:
  - notes
- id: delegate-bysig-sel
  selector: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the delegateBySig function
  for:
  - what
- id: delegate-sel
  selector: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: delegate(address)
  says: the deployed code has the direct delegate function
  for:
  - action
  - evidence-2
  - what
- id: no-permit
  selector: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the deployed code has no permit function
  for:
  - notes
- id: no-1271
  bytecode: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: token-name
  call: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: name()(string)
  is: TestOFT
  says: the token names itself TestOFT at the block
  for:
  - what
- id: token-symbol
  call: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: symbol()(string)
  is: TOFT
  says: the token's symbol is TOFT at the block
  for:
  - what
- id: supply
  call: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: totalSupply()(uint256)
  is: 0
  says: 'totalSupply() is zero at the block: no tokens exist'
  for:
  - evidence-3
  - what
- id: endpoint
  call: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: endpoint()(address)
  is: '0x1a44076050125825900e736c501f859c50fe728c'
  says: endpoint() is the LayerZero endpoint the constructor sets
  for:
  - notes
- id: testoft-inherits
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: src/tokens/TestOFT.sol
  line: 12
  has: contract TestOFT is ERC20Burnable, ERC20Votes, OFTCore {
  says: TestOFT inherits ERC20Votes, which supplies delegate and delegateBySig
  for:
  - what
- id: testoft-constructor
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: src/tokens/TestOFT.sol
  lines:
  - 16
  - 21
  has: ERC20("TestOFT", "TOFT")
  says: the constructor names the token TestOFT with symbol TOFT
  for:
  - notes
- id: bysig-body
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 143
  - 162
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and then delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-guards
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 151
  - 161
  has: if (block.timestamp > expiry) { revert VotesExpiredSignature(expiry); } address signer = ECDSA.recover( _hashTypedDataV4(keccak256(abi.encode(DELEGATION_TYPEHASH,
    delegatee, nonce, expiry))), v, r, s ); _useCheckedNonce(signer, nonce); _delegate(signer, delegatee);
  says: delegateBySig has only an expiry check and a nonce check before it delegates
  for:
  - evidence-1
- id: bysig-acts
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's voting units
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 135
  - 138
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate sets the caller's own delegate directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-shared
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 169
  - 175
  has: _delegatee[account] = delegatee;
  says: both delegate and delegateBySig write the same delegatee for the account they act for
  for:
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all remaining gas, no fixed amount
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - action
  - justification
  - what
- id: ecdsa-revert
  source: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature when the recovery returns no address
  for:
  - action
  - justification
  - what
- id: bysig-live
  call: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 0
  - 2000000000
  - 27
  - '0x2389653ac07145c792612864ce1d05552797142a0dc145f5269baed2954186bb'
  - '0x79f289c6910e25a947e3fee8735554b8231ff53ab3937e893812b0edd7d6b247'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  reverts: false
  says: a valid ECDSA delegateBySig call succeeds at the block, so the signed path is live
  for:
  - notes
- id: delegate-live
  call: '0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  reverts: false
  says: a direct delegate call succeeds at the block without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2669d0df, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestOFT at 0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58: ERC20Votes token whose delegateBySig recovers
    the signer with ECDSA/ecrecover (ECDSA.sol line 148, zero treated as invalid) and delegates that signer''s voting
    units; delegate(address) sets the caller''s own delegate directly. No permit, no ERC-1271 path and no fixed
    gas cap. A holder whose account takes real code loses delegateBySig, while an EIP-7702 delegation keeps working
    and the direct delegate call still works. LOW -> INFORMATIONAL PQ-19, liveness. At the block the contract is
    a non-proxy, 17,376 bytes, named TestOFT (TOFT), totalSupply 0, holds no ETH; valid delegateBySig and direct
    delegate calls succeed. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ECDSA and delegates the signer's votes, direct delegate sets the caller's delegate, no ERC-1271 or permit selector exists, and supply/name facts match the node."
  claims: "96cfe431371d623158dc1d6c2466f9c6a1b69b6f62d8e8a90dd9b75c8f2b78d2"
related: []
---

## What happens

TestOFT lets an account set its delegate by calling delegate, or through delegateBySig with an ECDSA signature. An account that takes real code loses delegateBySig; a direct delegate call still works and an EIP-7702 delegation keeps working. The token has zero total supply at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58#code) sets the caller's own delegate directly, with no signature.
- [The token](https://etherscan.io/address/0x2669d0dff481eef5b769b8d4b2923e6e43ed6e58#readContract) has zero total supply at the block.

## Reviewer notes

### Mechanism

TestOFT (src/tokens/TestOFT.sol line 12) inherits ERC20Votes, whose Votes base declares delegate (Votes.sol lines 135-138) and delegateBySig (lines 143-162). delegate calls _delegate(_msgSender(), delegatee) (lines 136-137, 169-175), writing _delegatee[account] = delegatee. delegateBySig checks block.timestamp <= expiry (lines 151-153), recovers signer = ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce, expiry))), v, r, s) (lines 154-159), checks the nonce (line 160) and calls _delegate(signer, delegatee) (line 161). ECDSA.recover calls tryRecover, which calls the ecrecover builtin with all remaining gas (ECDSA.sol line 148), treats address(0) as InvalidSignature (lines 149-151) and reverts ECDSAInvalidSignature (line 173). The source never calls the signer; neither ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns nothing for an account with real code, so delegateBySig reverts for it; a 7702 delegation still recovers and delegate still works. At block 26,438,999 name is TestOFT, symbol TOFT, totalSupply is 0, and a valid delegateBySig call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy), and delegateBySig calls ECDSA.recover without asking the signer (bysig-body, ecdsa).
- Ruled out: Another signed function: TestOFT overrides nothing (testoft-inherits); only delegateBySig and the ECDSA library recover, and there is no permit selector (no-permit).
- Ruled out: Failure with nobody migrating: ecrecover is the builtin at ECDSA.sol line 148 with all remaining gas, not a fixed amount (ecdsa); the dossier lists no replay.
- Ruled out: Signature checked later: delegateBySig recovers, checks the nonce and delegates in the same call (bysig-body, bysig-guards, bysig-acts); it is not re-checked later.
- Ruled out: Path closed: delegateBySig has only an expiry check and a nonce check (bysig-guards), and a valid ECDSA signature succeeds at the block (bysig-live).
- Ruled out: Unused implementation: the EIP-1967 slot is zero (not-proxy), the constructor names the token and sets its endpoint (testoft-constructor, endpoint), and name, symbol, endpoint and supply answer here (token-name, token-symbol, endpoint, supply).
- Ruled out: Not shown retired: the signed path has no pause (bysig-guards) and a valid call succeeds (bysig-live); supply is zero (supply) but the path is open and the source names no successor.
- Ruled out: A copy: the row counts 2 addresses running this code; this card states this address's own state only.
- Ruled out: No lost exit: the direct delegate call sets the same delegation (delegate-body, delegate-shared, delegate-live), so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
