---
id: token-534d1f5e-signed-shortcut-lost
format: 2
title: BSN holders whose accounts take real code lose permit and signed delegation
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
  address: '0x534d1f5e617e0f72a6b06a04aa599839af776a5e'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x0b7f582492224fea76b91ae202c6bb56cd156406#code
  proxy_of: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: name
  call: '0x534d1f5e617e0f72a6b06a04aa599839af776a5e'
  fn: name()(string)
  is: Blockswap Network
  says: the token's name is Blockswap Network
  for:
  - what
- id: symbol
  call: '0x534d1f5e617e0f72a6b06a04aa599839af776a5e'
  fn: symbol()(string)
  is: BSN
  says: the token's symbol is BSN
  for:
  - what
- id: supply
  call: '0x534d1f5e617e0f72a6b06a04aa599839af776a5e'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000000000'
  says: the token has a supply held by its holders
  for:
  - what
  - whose
- id: owner-zero
  call: '0x534d1f5e617e0f72a6b06a04aa599839af776a5e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - upgradeable
  - what
- id: auth-upgrade
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: contracts/Token.sol
  lines:
  - 40
  - 44
  has: onlyOwner
  says: an upgrade needs the owner
  for:
  - upgradeable
  - what
- id: only-owner
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 48
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - upgradeable
- id: permit-recover
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 155
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 141
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delegate-body
  source: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 133
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x0b7f582492224fea76b91ae202c6bb56cd156406'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-534d1f5e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Blockswap Network (BSN) proxy running 0x0b7f5824: permit and delegateBySig check ECDSA only (no ERC-1271);
    a holder whose account takes real code loses them but can still approve and delegate directly. Not upgradeable:
    owner() is zero, _authorizeUpgrade is owner-only, the initializer has run and there is no other admin or pending
    owner (checks for upgradeable). PQ-19, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:62-63) and delegateBySig (ERC20VotesUpgradeable.sol:148-155) recover ECDSA only; approve (141) and delegate (132-133) stay direct."
  claims: "f53d9250c4270f0a4f9fc530302ebc633bdc5f5740ac5b7a1cd4d4f01ddd2ef5"
related: []
---

## What happens

The Blockswap Network (BSN) token lets a holder approve by ECDSA-signed permit or by approve, and delegate votes by signature or by delegate. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working. The owner is the zero address, so nobody can upgrade it.

## Evidence

- [permit](https://etherscan.io/address/0x0b7f582492224fea76b91ae202c6bb56cd156406#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x0b7f582492224fea76b91ae202c6bb56cd156406#code) recovers the signer with ECDSA; approve and delegate act for the caller without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation (Token, OpenZeppelin upgradeable ERC20 with Permit and Votes) is 0x0b7f5824. permit (draft-ERC20PermitUpgradeable.sol, lines 47-66) recovers the signer with ECDSAUpgradeable.recover (line 62) and requires it to equal the holder (line 63). delegateBySig (ERC20VotesUpgradeable.sol, lines 139-156) recovers the signer (line 148) and delegates that address's votes. Neither asks the account through ERC-1271. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts and delegateBySig cannot act for it; a delegated account still recovers. approve (ERC20Upgradeable.sol, line 141) and delegate (ERC20VotesUpgradeable.sol, line 132) act for the caller. Upgrades go through UUPS upgradeTo, gated by _authorizeUpgrade with onlyOwner (Token.sol, lines 40-44); owner() reads the zero address at the block, so nobody can upgrade, and the tool's 'yes' for upgradeable does not hold in practice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f is in the implementation's runtime code, and the OpenZeppelin ECDSA library used has no such branch.
- Ruled out: an unused address: the proxy is initialized (slot 0 reads 1) and totalSupply() is 5,000,000,000 BSN.
- Ruled out: a rated issue: the recovery goes through the OpenZeppelin ECDSA library with no gas amount in the source, and no signature another party holds is rechecked later.
- Ruled out: a live upgrade path: _authorizeUpgrade is onlyOwner and owner() is the zero address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
