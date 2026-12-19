---
id: candle-a7f75b22-signed-shortcut-lost
format: 2
title: Candle holders with real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  name: Candle
  code: verified
  code_url: https://etherscan.io/address/0xccd80e2373da4348f235875352577e73522e0a2e#code
  proxy_of: '0xccd80e2373da4348f235875352577e73522e0a2e'
  copies: 2
  family: 49367959edb583221d20c762ef654b13
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xccd80e2373da4348f235875352577e73522e0a2e'
  says: the proxy's EIP-1967 implementation slot holds the Candle implementation
  for:
  - what
- id: proxy-source
  source: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  file: ERC1967Proxy.sol
  line: 633
  has: return ERC1967Upgrade._getImplementation();
  says: the proxy reads its implementation address from the EIP-1967 slot
  for:
  - what
- id: upgrade
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: contract-c92498c4f1.sol
  lines:
  - 39
  - 43
  has: onlyRole(UPGRADER_ROLE)
  says: _authorizeUpgrade is gated by UPGRADER_ROLE, so the implementation is upgradeable
  for:
  - what
- id: permit-recover
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the permit
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance once the signer matches
  for:
  - evidence-1
- id: permit-deadline
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit rejects a signature past its deadline
  for:
  - notes
- id: dbs-recover
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 153
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dbs-delegate
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 155
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes go to the delegatee
  for:
  - evidence-2
- id: dbs-nonce
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 154
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: the signed delegation is guarded by a per-signer nonce
  for:
  - notes
- id: dbs-expiry
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 147
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: delegateBySig rejects a signature past its expiry
  for:
  - notes
- id: ecrecover
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xccd80e2373da4348f235875352577e73522e0a2e'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xccd80e2373da4348f235875352577e73522e0a2e'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xccd80e2373da4348f235875352577e73522e0a2e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: dbs-fn
  selector: '0xccd80e2373da4348f235875352577e73522e0a2e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the delegateBySig function
  for:
  - evidence-2
  - what
- id: approve-fn
  selector: '0xccd80e2373da4348f235875352577e73522e0a2e'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - action
  - evidence-3
  - what
- id: delegate-fn
  selector: '0xccd80e2373da4348f235875352577e73522e0a2e'
  fn: delegate(address)
  says: the implementation has a direct delegate function
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: approve-direct
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  source: '0xccd80e2373da4348f235875352577e73522e0a2e'
  file: '@openzeppelin/contracts-upgradeable@4.7.3/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 134
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: approve-call
  call: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 1
  from: '0x00000000000000000000000000000000000000aa'
  is: true
  says: a simulated approve from an arbitrary address returns true through the proxy
  for:
  - evidence-3
  - what
- id: name
  call: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  fn: name()(string)
  is: Candle
  says: the proxy token's name is Candle
  for:
  - what
- id: symbol
  call: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  fn: symbol()(string)
  is: CNDL
  says: the proxy token's symbol is CNDL
  for:
  - what
- id: supply
  call: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  fn: totalSupply()(uint256)
  is: 10000000000000000000
  says: the token has 10 CNDL outstanding at the block
  for:
  - what
- id: initialized
  storage: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  slot: '0x0'
  is: 1
  says: the proxy's initializer counter is 1, so the token is initialized
  for:
  - what
- id: permit-reverts
  call: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 2000000000
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit on the proxy recovers a different signer and reverts as invalid
  for:
  - evidence-1
  - what
- id: dbs-reverts
  call: '0xa7f75b22384ff06b1228ef82e075e30f047455c7'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 2000000000
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature ''v'' value'
  says: delegateBySig on the proxy reaches the ECDSA check and reverts on a bad v
  for:
  - evidence-2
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
- who: r-a7f75b22, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Candle is a UUPS proxy token (implementation 0xccd80e2373da4348f235875352577e73522e0a2e, initialized,
    10 CNDL supply): permit recovers the holder with ECDSA and delegateBySig recovers the signer with ECDSA, while
    approve and delegate set the caller''s own allowance and delegation directly; under EIP-8151 both signed paths
    stop for holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19,
    INFORMATIONAL: nothing is locked, the contract holds /bin/bash. Neither ERC-1271 selector is in the implementation
    code; both signed paths were reached through the proxy and revert on a bad signature. Refuter agreed; no correction
    made.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candle's permit and delegateBySig are ECDSA-only through an initialized proxy, with direct approve and delegate beside them; no ERC-1271 selector is in the code."
  claims: "72c690673780d6ddcf9909f9c0b6c1497f04baa69d757149efd65c769122c69a"
related: []
---

## What happens

Candle is an upgradeable proxy token; permit and delegateBySig take a holder's ECDSA signature and never ask the holder's account. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working. The token has 10 CNDL outstanding; approve and delegate work as direct calls.

## Evidence

- [permit](https://etherscan.io/address/0xccd80e2373da4348f235875352577e73522e0a2e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xccd80e2373da4348f235875352577e73522e0a2e#code) recovers the signer with ECDSA; delegate does the same for the caller.
- The [verified source](https://etherscan.io/address/0xccd80e2373da4348f235875352577e73522e0a2e#code) also has approve and delegate, which set the caller's own allowance and delegation without a signature.

## Reviewer notes

### Mechanism

The proxy 0xa7f75b22384ff06b1228ef82e075e30f047455c7 stores 0xccd80e2373da4348f235875352577e73522e0a2e in its EIP-1967 implementation slot and delegates calls to it (ERC1967Proxy.sol, lines 617-633). Candle (contract-c92498c4f1.sol, line 13) inherits OpenZeppelin 4.7.3 ERC20PermitUpgradeable and ERC20VotesUpgradeable. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) recovers the signer with ECDSAUpgradeable.recover (71), requires signer == owner (72) and calls _approve (74). delegateBySig (ERC20VotesUpgradeable.sol, lines 139-156) recovers the signer (148-153), requires nonce == _useNonce(signer) (154) and calls _delegate(signer, delegatee) (155). ECDSAUpgradeable.tryRecover checks s and v and calls the ecrecover precompile (ECDSAUpgradeable.sol, line 157); it never reads the signer's account code, and nothing calls ERC-1271. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance; delegate (ERC20VotesUpgradeable.sol, lines 132-134) delegates the caller's own votes. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so permit and delegateBySig revert for such holders, while an EIP-7702 delegation still recovers. _authorizeUpgrade (contract-c92498c4f1.sol, lines 39-43) is gated by UPGRADER_ROLE, so the implementation is UUPS-upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: neither isValidSignature selector is in the 24,502-byte code, and permit and delegateBySig only call ECDSAUpgradeable.recover.
- Ruled out: a fixed gas amount: ECDSAUpgradeable.tryRecover calls the Solidity ecrecover builtin (line 157), which forwards the remaining gas; no replay or fixed-gas lead is listed.
- Ruled out: a signature another party re-checks later: permit and delegateBySig recover and use the signature in the same call, with a per-holder nonce and a deadline or expiry (lines 65, 67, 147, 154).
- Ruled out: a stored signer key: none; the recovered address is compared with the named owner (line 72) or used as the delegator (line 155).
- Ruled out: an unused address: the proxy is initialized (slot 0 is 1), name Candle, symbol CNDL, total supply 10 CNDL; the implementation is disabled by its constructor (lines 18-20).
- Ruled out: other copies: the row counts 2 addresses running this code; this card reads this proxy's state only.
- Ruled out: a closed path: no pause or allowlist; permit and delegateBySig are open at the block.
- Ruled out: what this address holds: the tool reads 0 ETH and no priced tokens at the block; no claim about unpriced tokens.
- Ruled out: a missing direct call: approve and delegate are in the code and a simulated approve call from an arbitrary address returns true through the proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
