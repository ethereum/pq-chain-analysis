---
id: tokenerc20-b5e93767-signed-shortcut-lost
format: 2
title: DRAGON holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by taking real code; approve and delegate by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0x303a41300baeb37a1028af017b17b8a6edc3066a#code
  proxy_of: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  copies: 504
  family: 196f17ea53ed3e58691deed0fbd7b934
  upgradeable: 'no'
  admin: '0xce0e58880faecd0176f9c790386277c5e83c3339'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  directly.
evidence_level: source
checks:
- id: clone-code
  code: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  is: contract
  bytes: 45
  says: the address runs 45 bytes of code, an EIP-1167 clone
  for:
  - upgradeable
- id: clone-target
  bytecode: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  has: 363d3d373d3d3d363d73303a41300baeb37a1028af017b17b8a6edc3066a5af4
  says: the clone fixes 0x303a41300baeb37a1028af017b17b8a6edc3066a as its delegate target
  for:
  - upgradeable
- id: impl-slot
  storage: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - upgradeable
- id: permit-fn
  selector: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-guard
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  lines:
  - 56
  - 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline"); bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH,
    owner, spender, value, _useNonce(owner), deadline));'
  says: permit checks a deadline and consumes the owner's nonce
  for:
  - what
- id: permit-recover
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of its EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the allowance's owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol
  line: 65
  has: _approve(owner, spender, value);
  says: after the check, permit sets the owner's allowance
  for:
  - what
- id: ecrecover
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 169
  - 170
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the recovery is the ecrecover precompile and an empty answer is refused
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: bysig-guard
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 147
  - 154
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: delegateBySig checks an expiry and then the signer's nonce
  for:
  - what
- id: bysig-recover
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 148
  - 153
  has: address signer = ECDSAUpgradeable.recover( _hashTypedDataV4(keccak256(abi.encode(_DELEGATION_TYPEHASH, delegatee,
    nonce, expiry))), v, r, s );
  says: delegateBySig recovers the signer of its EIP-712 digest with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-delegate
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 155
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate-direct
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 132
  - 133
  has: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee);
  says: delegate is a direct call that needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  fn: approve(address,uint256)
  says: the code has the ERC-20 approve function
  for:
  - evidence-3
- id: approve-direct
  source: '0x303a41300baeb37a1028af017b17b8a6edc3066a'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: symbol
  call: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  fn: symbol()(string)
  is: DRAGON
  says: the clone answers with its own token's symbol
  for:
  - what
- id: supply
  call: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  fn: totalSupply()(uint256)
  is: 106942000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: holder-bal
  call: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5102c28c52b35770312c5e66f41dd62cf35cc1bb'
  is: 532953827457240098211775383537
  says: an account other than the admin holds tokens at the block
  for:
  - what
  - whose
- id: holder-eoa
  code: '0x5102c28c52b35770312c5e66f41dd62cf35cc1bb'
  is: empty
  says: that holder is an account with no code
  for:
  - whose
- id: admin-bal
  call: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce0e58880faecd0176f9c790386277c5e83c3339'
  is: 0
  says: the admin holds no tokens
  for:
  - whose
- id: admin
  call: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xce0e58880faecd0176f9c790386277c5e83c3339'
  says: the default admin is 0xce0e58880faecd0176f9c790386277c5e83c3339
  for:
  - admin
  - whose
- id: admin-count
  call: '0xb5e937676acdc6fd8585443b1c5b9b6eec6269d4'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: there is one default admin
  for:
  - admin
- id: admin-eoa
  code: '0xce0e58880faecd0176f9c790386277c5e83c3339'
  is: empty
  says: the admin is an account with no code
  for:
  - whose
- id: eip-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5e93767, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DRAGON token, a 45-byte clone of thirdweb TokenERC20: permit and delegateBySig accept ECDSA only,
    with no ERC-1271 path, guarded by deadline and nonce; approve and delegate still work directly. Confirmed INFORMATIONAL
    PQ-19, live. Not upgradeable (fixed clone target, empty EIP-1967 slot, no upgradeTo). whose users: a no-code
    holder holds DRAGON and the only admin holds none. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:62-63) and delegateBySig (ERC20VotesUpgradeable.sol:148-155) are ECDSA-only beside approve and delegate; only deadline/nonce guards, no pause"
  claims: "6b707ba6bf825f84dbcc528d0d24180c82488bf97a4cc04b4a0b2f065429c1ce"
related: []
---

## What happens

This token lets a holder approve a spender or delegate votes with an ECDSA signature, or by direct calls. The signed ways check only a deadline and a nonce, and holders own tokens at the block, so they are live. A holder whose account takes real code loses them; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x303a41300baeb37a1028af017b17b8a6edc3066a#code) recovers the signer with ecrecover and requires it to equal the owner; nothing asks the owner's account.
- [delegateBySig](https://etherscan.io/address/0x303a41300baeb37a1028af017b17b8a6edc3066a#code) recovers the signer and delegates that signer's votes; delegate does the same for the caller.
- [approve](https://etherscan.io/address/0x303a41300baeb37a1028af017b17b8a6edc3066a#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 47-66) checks the deadline (line 56), hashes the EIP-2612 struct with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (line 62), requires it to equal the owner (line 63) and sets the allowance (line 65). recover calls the ecrecover precompile (ECDSAUpgradeable.sol, line 169) and reverts on a zero answer. delegateBySig (ERC20VotesUpgradeable.sol, lines 139-156) checks the expiry, recovers the signer (line 148), consumes its nonce and delegates its votes (line 155); delegate (lines 132-133) does the same for the caller. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's allowance. This address is a 45-byte EIP-1167 clone of 0x303a41300baeb37a1028af017b17b8a6edc3066a, whose target is fixed in its code; the implementation has no upgradeTo. At the block the token has a supply; the single default admin, an account with no code, holds none, and other accounts with no code hold tokens. No ERC-1271 selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 504 addresses run this code.
- Ruled out: an ERC-1271 or account-code path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit and delegateBySig have no branch on the signer's code; the check is ECDSA only, with no ERC-1271 fallback.
- Ruled out: another signed function: mintWithSignature recovers a minter's signed mint request; that is a separate issue on this address (its own card), not a holder acting for itself.
- Ruled out: a pause or cap on the signed ways: permit's only guards are its deadline and nonce, delegateBySig's its expiry and nonce; the contract has no pause.
- Ruled out: the ERC2771 meta-transaction path: it trusts forwarders set at initialization and recovers no signature in this contract.
- Ruled out: a change of the code that runs: the clone fixes its delegate target, the EIP-1967 implementation slot is empty, and the implementation has no upgradeTo selector.
- Ruled out: a replay: the dossier holds none for this code family, so the card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
