---
id: govtoken-d0a32f6d-signed-shortcut-lost
format: 2
title: SWAN holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve and delegate
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  name: GovToken
  code: verified
  code_url: https://etherscan.io/address/0xd513ef3fcfcd70713dd9ff0bb8529add9617905d#code
  proxy_of: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell SWAN holders whose accounts will take real code to approve and delegate by direct calls instead of
  signatures.
evidence_level: source
checks:
- id: clone-size
  code: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, an EIP-1167 clone's size
  for:
  - upgradeable
- id: clone
  bytecode: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  has: 363d3d373d3d3d363d73d513ef3fcfcd70713dd9ff0bb8529add9617905d5af43d82803e903d91602b57fd5bf3
  says: the clone's code fixes its implementation, GovToken 0xd513ef3f...905d, with no way to change it
  for:
  - upgradeable
  - what
- id: impl-no-dc
  bytecode: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  has: 5af4
  absent: true
  says: the implementation's code has no GAS DELEGATECALL sequence, so it hands off to no other code
  for:
  - upgradeable
- id: name
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  fn: name()(string)
  args: []
  is: SwanDAO
  says: the token's name at this address is SwanDAO
  for:
  - what
- id: symbol
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  fn: symbol()(string)
  args: []
  is: SWAN
  says: the token's symbol at this address is SWAN
  for:
  - action
  - what
- id: supply
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  fn: totalSupply()(uint256)
  args: []
  is: '10000000000000000000000000'
  says: the supply at this address is 10,000,000 tokens, so the clone is initialized
  for:
  - what
- id: gov-mint
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: src/GovToken.sol
  lines:
  - 20
  - 27
  has: _mint(initialHolder, GOV_TOKEN_SUPPLY);
  says: initialize, which runs once, mints the whole supply to the first holder
  for:
  - notes
- id: gov-supply
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: src/GovToken.sol
  line: 13
  has: uint256 constant GOV_TOKEN_SUPPLY = 10_000_000 * 1e18;
  says: the supply minted at initialization is 10,000,000 tokens of 18 decimals
  for:
  - notes
- id: permit-body
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: function permit(
  says: the whole of permit, with no pause, flag, cap or window on its path
  for:
  - what
- id: permit-deadline
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 58
  has: if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); }
  says: permit reverts after the deadline the signer chose
  for:
  - what
- id: permit-nonce
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 60
  has: _useNonce(owner)
  says: permit signs over and consumes the owner's next nonce
  for:
  - what
- id: recover
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: permit reverts unless the signer is the owner named in the call, then sets that owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 167
  - 186
  has: function delegateBySig(
  says: the whole of delegateBySig, with no pause, flag, cap or window on its path
  for:
  - what
- id: bysig-expiry
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 175
  - 177
  has: if (block.timestamp > expiry) { revert VotesExpiredSignature(expiry); }
  says: delegateBySig reverts after the expiry the signer chose
  for:
  - what
- id: bysig-recover
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 178
  - 183
  has: address signer = ECDSA.recover( _hashTypedDataV4(keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce,
    expiry))), v, r, s );
  says: delegateBySig recovers the signer with OpenZeppelin ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-nonce-src
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 184
  has: _useCheckedNonce(signer, nonce);
  says: delegateBySig checks and consumes the recovered signer's nonce
  for:
  - evidence-2
  - what
- id: bysig-acts
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 185
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 159
  - 162
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-version
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.6.0) (utils/cryptography/ECDSA.sol)
  says: the recovery library is OpenZeppelin's ECDSA, last updated in v5.6.0
  for:
  - notes
- id: ecrecover
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and asks no account
  for:
  - what
- id: ecdsa-zero
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 193
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns nothing is treated as an invalid signature
  for:
  - what
- id: ecdsa-throws
  source: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes recover revert with ECDSAInvalidSignature
  for:
  - notes
- id: no-1271
  bytecode: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-shifted
  bytecode: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: all-gas
  bytecode: '0xd513ef3fcfcd70713dd9ff0bb8529add9617905d'
  has: 60015afa
  says: the recovery is a static call to address 1 with all remaining gas, not a fixed amount
  for:
  - notes
- id: permit-wrong
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e46'
  says: at this address a permit signed by another key reaches the comparison and reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers nothing reverts with ECDSAInvalidSignature
  for:
  - what
- id: bysig-bad
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  data: '0xc3cda520000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0xf645eedf'
  says: a delegateBySig whose signature recovers nothing reverts with ECDSAInvalidSignature
  for:
  - what
- id: bysig-nonce
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  data: '0xc3cda520000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x752d88c0'
  says: delegateBySig runs at this address and tests the recovered address's nonce (InvalidAccountNonce for nonce
    7)
  for:
  - evidence-2
  - what
- id: approve
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any account can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate
  call: '0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: any account can delegate its votes by a direct call with no signature
  for:
  - action
  - evidence-3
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
- who: r-d0a32f6d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SWAN token, a minimal clone of the verified GovToken 0xd513ef3f with its own name and a supply
    of 10,000,000: permit and delegateBySig are ECDSA only; approve and delegate stay by a direct call; no flag,
    pause or cap, so both signed paths are open at the block; the clone cannot be upgraded. PQ-19 INFORMATIONAL:
    a holder loses the signed calls only by moving its own account to real code. Fix: tell holders to use the direct
    calls. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with OpenZeppelin ECDSA only; approve and delegate act for the caller; no ERC-1271 in source or code; stated open: deadline and nonce are the only guards"
  claims: "fd040e2d6b38168d08c627b1246e1b24d8a1d544b562dad63013e4748307fa59"
related: []
---

## What happens

The SwanDAO token SWAN (10,000,000 supply) lets a holder approve a spender or delegate votes by ECDSA signature or direct call. Both signed paths are open, guarded by a deadline and a nonce. A holder whose account takes real code loses only the signed calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd513ef3fcfcd70713dd9ff0bb8529add9617905d#code) recovers the signer with OpenZeppelin ECDSA and reverts unless it equals the owner named in the call; nothing asks the owner's account.
- [delegateBySig](https://etherscan.io/address/0xd513ef3fcfcd70713dd9ff0bb8529add9617905d#code) recovers the signer with ECDSA and delegates the votes of the address that comes back; nothing asks that account.
- [approve and delegate](https://etherscan.io/address/0xd513ef3fcfcd70713dd9ff0bb8529add9617905d#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

0xd0a32f6d4850f9d6df7d4f8f84af1fcd3cf993cc is an EIP-1167 clone of the verified GovToken 0xd513ef3fcfcd70713dd9ff0bb8529add9617905d (src/GovToken.sol: OpenZeppelin upgradeable ERC20, ERC20Permit and ERC20Votes; initialize mints 10,000,000 tokens once). permit (ERC20PermitUpgradeable.sol, v5.5.0, lines 47-70) checks the deadline, takes the owner's nonce, recovers with ECDSA.recover (line 64), reverts with ERC2612InvalidSigner unless the signer is the owner named in the call (lines 65-67) and sets the allowance (line 69). delegateBySig (VotesUpgradeable.sol, v5.6.0, lines 167-186) checks the expiry, recovers the signer (line 178), checks that signer's nonce (line 184) and delegates its votes (line 185). ECDSA.sol (v5.6.0) calls ecrecover on line 190 and treats a zero answer as an invalid signature (lines 191-193). approve (ERC20Upgradeable.sol, lines 143-147) and delegate (VotesUpgradeable.sol, lines 159-162) act for the caller. Under EIP-8151 the precompile returns nothing for an account with real code, so both signed calls revert for that holder; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-first route for holders with real code: the source has no isValidSignature call and no SignatureChecker; 0x1626ba7e, 0x0b135d3f and 0x20c13b0b are absent from the implementation's code.
- Ruled out: A closed or dormant signed path: neither path has a flag, pause, cap or window, only the caller-given deadline and the nonce; a permit signed by another key reaches the signer comparison. Nothing can add a guard: the clone's target is fixed and the code has no owner and no upgrade function.
- Ruled out: An unused clone or a bare implementation: this address has its own name, symbol and supply.
- Ruled out: A stored-key or only-exit reading: the recovered address must be the owner named in the call (permit) or is itself the account that delegates, and approve and delegate do the same acts for the caller.
- Ruled out: A failure with nobody migrating: the recovery is a static call to address 1 with all remaining gas, not a fixed amount.
- Ruled out: The origin row's replay 0xfdf21502bdb08f064b3c771611b1aa79f975d42207b9218a8fe44208983027f4 is not cited: it is a CoW Protocol settlement that sells this token, and other steps signed by the same account cannot be excluded without its call tree.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: The origin row 0xb86905871affef6b12fcf964bfcd415f211894ff (the same GovToken code) was removed as a locked, empty implementation; this clone has its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
