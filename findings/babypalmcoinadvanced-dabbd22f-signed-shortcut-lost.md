---
id: babypalmcoinadvanced-dabbd22f-signed-shortcut-lost
format: 2
title: Baby Palm Coin holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdabbd22f8a9ac958b654e3e861efdba9b6fd45f9'
  name: BabyPalmCoinAdvanced
  code: verified
  code_url: https://etherscan.io/address/0xb019702b166643878020eb8c228dd96d10932384#code
  proxy_of: '0xb019702b166643878020eb8c228dd96d10932384'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdf7e29cca31c0a700a609cdcc41f7fa919ad9cb5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed vote delegation stop once their account takes real code; direct approve
  and delegate calls keep working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xdabbd22f8a9ac958b654e3e861efdba9b6fd45f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb019702b166643878020eb8c228dd96d10932384'
  says: the proxy's implementation slot points at 0xb019702b166643878020eb8c228dd96d10932384
  for:
  - what
- id: no-1271
  bytecode: '0xb019702b166643878020eb8c228dd96d10932384'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb019702b166643878020eb8c228dd96d10932384'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xb019702b166643878020eb8c228dd96d10932384'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xb019702b166643878020eb8c228dd96d10932384'
  fn: approve(address,uint256)
  says: the implementation's code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: delegate-sig-fn
  selector: '0xb019702b166643878020eb8c228dd96d10932384'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has delegateBySig
  for:
  - evidence-3
  - what
- id: delegate-fn
  selector: '0xb019702b166643878020eb8c228dd96d10932384'
  fn: delegate(address)
  says: the implementation's code has a direct delegate
  for:
  - evidence-3
  - what
- id: permit-body
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-sig
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-3
  - what
- id: delegate-sig-call
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 184
  has: _delegate(signer, delegatee);
  says: delegateBySig sets the recovered signer's delegate
  for:
  - evidence-3
  - what
- id: delegate-direct
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 161
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate sets the caller's own delegate directly
  for:
  - action
  - evidence-3
  - what
- id: ecdsa-ecrecover
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: ecdsa-zero
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xb019702b166643878020eb8c228dd96d10932384'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes ECDSA.recover revert
  for:
  - what
- id: supply
  call: '0xdabbd22f8a9ac958b654e3e861efdba9b6fd45f9'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has its supply at this address: it is in use here'
  for:
  - what
- id: name
  call: '0xdabbd22f8a9ac958b654e3e861efdba9b6fd45f9'
  fn: name()(string)
  is: Baby Palm Coin
  says: the token's name is Baby Palm Coin
  for:
  - what
- id: symbol
  call: '0xdabbd22f8a9ac958b654e3e861efdba9b6fd45f9'
  fn: symbol()(string)
  is: BPC
  says: the token's symbol is BPC
  for:
  - notes
- id: paused
  call: '0xdabbd22f8a9ac958b654e3e861efdba9b6fd45f9'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0xdabbd22f8a9ac958b654e3e861efdba9b6fd45f9'
  fn: owner()(address)
  is: '0xdf7e29cca31c0a700a609cdcc41f7fa919ad9cb5'
  says: owner() is set at the block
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
- who: r-dabbd22f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Baby Palm Coin proxy 0xdabbd22f (implementation 0xb019702b, verified BabyPalmCoinAdvanced; proxy
    initialized and live: name Baby Palm Coin, symbol BPC, totalSupply 1,000,000,000e18, owner set, not paused):
    ERC20PermitUpgradeable permit recovers the signer with ECDSA and requires it to equal the holder, and ERC20VotesUpgradeable
    delegateBySig recovers the signer with ECDSA and sets its delegate, while approve and delegate act for the caller
    directly; under EIP-8151 both signed paths stop for holders whose accounts take real code (an EIP-7702 delegation
    keeps working). Migration notice, PQ-19, INFORMATIONAL: nothing is locked, the proxy holds $0. Neither ERC-1271
    selector is in the implementation and ECDSA.recover reverts on a zero recovery. Refuter agreed; no correction
    made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Baby Palm Coin proxy's permit and delegateBySig recover ECDSA signers with no ERC-1271 branch, with direct approve and delegate beside them; the proxy is live with supply 1e27."
  claims: "ff061006eaebba5e395d2cadb528ce67c00a2d37e8f186a76f436dde406c3935"
related: []
---

## What happens

The Baby Palm Coin token lets a holder approve a spender with an ECDSA-signed permit or set its delegate with a signed delegation, beside direct approve and delegate calls. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb019702b166643878020eb8c228dd96d10932384#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb019702b166643878020eb8c228dd96d10932384#code) sets the caller's own allowance without a signature.
- [delegateBySig](https://etherscan.io/address/0xb019702b166643878020eb8c228dd96d10932384#code) recovers the signer with ECDSA and sets its delegate; delegate does the same for the caller directly.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy (verified ERC1967Proxy) whose implementation slot points at BabyPalmCoinAdvanced, 0xb019702b166643878020eb8c228dd96d10932384. The token is live at this address: name() is "Baby Palm Coin", symbol() is "BPC", totalSupply() is 1,000,000,000e18, owner() is set and paused() is false. permit (ERC20PermitUpgradeable.sol, lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 64 and requires signer == owner on line 65, then calls _approve(owner, spender, value) on line 69. ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148) and treats a zero return as an invalid signature (lines 149-150), reverting with ECDSAInvalidSignature (lines 172-173). Under EIP-8151 ecrecover returns nothing when the recovered address has real code, so permit reverts for a holder whose account has real code, while an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol, lines 143-147) sets _msgSender()'s own allowance without a signature. delegateBySig (VotesUpgradeable.sol, lines 166-185) recovers the signer with ECDSA.recover on line 177 and calls _delegate(signer, delegatee) on line 184; delegate (lines 158-161) does the same for _msgSender(). Neither ERC-1271 selector is in the implementation's runtime code, and neither signed function asks the holder's account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's runtime code, and permit and delegateBySig have no branch calling the holder's account.
- Ruled out: A second signed function left out of the card: delegateBySig (VotesUpgradeable.sol, lines 166-185) is the only other ECDSA.recover call site in the verified source, and it is covered beside permit; no other function recovers a signature.
- Ruled out: An unused address: this address is an ERC-1967 proxy with initialized state (name, symbol, totalSupply 1e27, owner set); the implementation 0xb019702b166643878020eb8c228dd96d10932384 has initializers disabled and is not used alone. This card is about the proxy only.
- Ruled out: Transfer gates: permit only calls _approve, which does not call _update, so pause, whitelist and blacklist do not block it; at the block paused() is false and the token is live.
- Ruled out: No real transaction or replay is recorded for this row (the dossier has no scan or use leads), so no sender-gas-limits issue is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
