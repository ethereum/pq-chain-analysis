---
id: tokenerc20-b6537979-signed-shortcut-lost
format: 2
title: Permit and signed delegation stop for accounts that take real code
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
  address: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0xb653797907a17e29c38be0cf09de4f7dcc1bfde9#code
  copies: 861
  family: dda37296f4df2b8ced2887924907383f
  upgradeable: 'no'
  admin: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop working once their account takes real code; approve and
  delegate directly.
evidence_level: source
checks:
- id: clone-code
  code: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  is: contract
  bytes: 44
  says: the address runs 44 bytes of code, a fixed-target clone
  for:
  - upgradeable
- id: clone-target
  bytecode: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  has: 3d3d3d3d363d3d37363d73071b36bce6a1e1693a864b933275fc3775fc7cc9
  says: the 44 bytes fix 0x071b36bce6a1e1693a864b933275fc3775fc7cc9 as the delegate target
  for:
  - upgradeable
- id: impl-slot
  storage: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so no stored target can be changed
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - upgradeable
- id: impl-name
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 42
  has: contract TokenERC20 is
  says: the verified implementation's source declares contract TokenERC20
  for:
  - name
- id: permit-fn
  selector: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-recover
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of its EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: permit-match
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the allowance's owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 74
  has: _approve(owner, spender, value);
  says: after the check, permit sets the owner's allowance
  for:
  - what
- id: ecrecover
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-zero
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 140
  - 141
  has: if (signer == address(0)) {
  says: an empty answer from the precompile is turned into a revert
  for:
  - what
- id: no-1271
  bytecode: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: bysig-recover
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 182
  - 187
  has: address signer = ECDSAUpgradeable.recover( _hashTypedDataV4(keccak256(abi.encode(_DELEGATION_TYPEHASH, delegatee,
    nonce, expiry))), v, r, s );
  says: delegateBySig recovers the signer of its EIP-712 digest with ECDSA
  for:
  - action
  - evidence-2
  - what
- id: bysig-delegate
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 189
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate-direct
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 168
  has: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee); }
  says: delegate is a direct call that needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  fn: approve(address,uint256)
  says: the code has the ERC-20 approve function
  for:
  - evidence-3
  - what
- id: approve-direct
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: token-name
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: name()(string)
  is: 'Robinhood CEO: Tokenization Solves Liquidity Problem Token'
  says: the clone answers with this token's own state, so the implementation's code runs here
  for:
  - what
- id: supply
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: admin
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  says: the only default admin is 0xadae07eddb2d754bb43f6734561501e85f91b78e
  for:
  - admin
- id: minter
  call: '0xb653797907a17e29c38be0cf09de4f7dcc1bfde9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  is: true
  says: the admin holds the minter role
  for:
  - notes
- id: mintto
  source: '0x071b36bce6a1e1693a864b933275fc3775fc7cc9'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 167
  - 168
  has: require(hasRole(MINTER_ROLE, _msgSender()), "not minter.");
  says: minting with mintTo needs only the minter role
  for:
  - notes
- id: admin-live
  nonce: '0xadae07eddb2d754bb43f6734561501e85f91b78e'
  is: 49
  says: the admin account has sent 49 transactions, so its key is live
  for:
  - notes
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
- who: r-b6537979b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header (contract.proxy_of, contract.code, contract.code_url): the address is a 44-byte clone
    whose delegate target 0x071b36bce6a1e1693a864b933275fc3775fc7cc9 is verified source, so the card should carry
    proxy_of: ''0x071b36bce6a1e1693a864b933275fc3775fc7cc9'', code: verified and code_url https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code,
    as the confirmed card on this same implementation does (contract-0128cc02, History ''#1114''); as filed, ''Code:
    bytecode'' sends the reade (the card was edited after this answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A thirdweb TokenERC20 EIP-1167 clone at this address (44 bytes, target 0x071b36bc…, verified implementation),
    with its own state: totalSupply 0 at the block. Its permit and delegateBySig recover the signer with ECDSA and
    never ask the account, and approve and delegate are open to a direct call, so a holder whose account takes real
    code loses the signed ways and keeps the direct ones. An EIP-7702 delegation still recovers. PQ-19, INFORMATIONAL,
    liveness: a way of signing is lost, no right. The clone is unverified, so the tool reads code bytecode and the
    source lines are the implementation''s; proxy_of cannot be stated because submit needs a call or storage read
    whose result is the implementation and a clone has neither, so the implementation is named in the mechanism
    and evidence. Corrections after the refuter: what-3 no longer says the admin can mint (the minter role is this
    address''s separate PQ-17 card); the EIP-7702 sentence now carries a ref check to EIP-8151. The refuter''s proxy_of/code
    objection is answered above, not applied.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit and delegateBySig recover with ecrecover and compare to the holder, no ERC-1271 selector exists, and approve/delegate work by direct call; the card states the zero supply and the tool's bytecode code for the unverified clone."
  claims: "245ba2587768dfdcb20f9fb65a961723524ae2390a280f320d1768dceb57c8ad"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with the precompile in the verified implementation, the direct approve and delegate need no signature, and the empty supply is checked"
  claims: "b75334858f56f86252abdbe79346efa7eb5245d0ae448ed72a6bbaac24fcc81a"
related: [tokenerc20-b6537979-rotate-signer-before-migrating]
---

## What happens

This token lets a holder approve a spender or delegate votes by signature, or by direct calls. A holder whose account takes real code loses the signed ways; an EIP-7702 delegation still works. No tokens exist at the block, so the paths are dormant.

## Evidence

- [permit](https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code) recovers the signer with ecrecover and requires it to equal the owner; nothing asks the owner's account.
- [delegateBySig](https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code) recovers the signer and delegates that signer's votes; delegate does the same for the caller.
- [approve](https://etherscan.io/address/0x071b36bce6a1e1693a864b933275fc3775fc7cc9#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 56-75) hashes the EIP-2612 struct with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71) and requires it to equal the owner (line 72) before it sets the allowance (line 74). That recover calls the ecrecover precompile (ECDSAUpgradeable.sol, line 139) and turns a zero answer into a revert (lines 140-141). delegateBySig (ERC20VotesUpgradeable.sol, lines 173-190) recovers the signer on lines 182-187 and delegates that signer's votes on line 189; delegate (lines 166-168) does the same for the caller. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance with no signature. This address is a 44-byte clone whose delegate target, 0x071b36bce6a1e1693a864b933275fc3775fc7cc9, is fixed in its code; the implementation has no upgradeTo and the EIP-1967 slot is empty. At the block totalSupply() is 0 and the admin 0xadae07eddb2d754bb43f6734561501e85f91b78e, an account with no code, holds the minter role, so minting can start. No ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 861 addresses run this code.
- Ruled out: an ERC-1271 or account-code path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit and delegateBySig have no branch on the signer's code.
- Ruled out: another signed function left out: the only other recovery here is the mint request (mintWithSignature), which authorises a role holder's mint rather than letting a holder act for itself; that is a separate issue on this address, named in related.
- Ruled out: an uninitialized or retired copy: the clone answers with its own token name and EIP-712 domain, and its admin is a live account with no code holding the minter role; no tokens exist at the block, so nothing is locked today.
- Ruled out: a change of the code that runs: the 44 bytes fix the delegate target, the EIP-1967 implementation slot is empty, and the implementation has no upgradeTo selector.
- Ruled out: the ERC2771 meta-transaction path: it takes the sender from a forwarder chosen at initialization and recovers no signature here, so it is not this contract's own signature check.
- Ruled out: a replay or a real transaction: the dossier holds no replay for this code family and the 90-day read found no call to this address, so the card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
