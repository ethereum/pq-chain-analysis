---
id: maintoken-a279ca69-signed-shortcut-lost
format: 2
title: Cypher Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their own account to real code lose permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa279ca693d66fe65ba0062d0218578f424249dfd'
  name: MainToken
  code: verified
  code_url: https://etherscan.io/address/0x8fb54a452e5b279eca1c8bf1edabda3df5af0773#code
  proxy_of: '0x8fb54a452e5b279eca1c8bf1edabda3df5af0773'
  copies: 1
  upgradeable: 'yes'
  admin: '0x443355cc33c01bcbab75be553acbf5c7278296f2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call once their accounts take real code; permit then fails
  for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x8fb54a452e5b279eca1c8bf1edabda3df5af0773'
  file: '@openzeppelin-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x8fb54a452e5b279eca1c8bf1edabda3df5af0773'
  file: '@openzeppelin-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder, then sets the allowance
  for:
  - evidence-1
- id: approve
  source: '0x8fb54a452e5b279eca1c8bf1edabda3df5af0773'
  file: '@openzeppelin-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0xa279ca693d66fe65ba0062d0218578f424249dfd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008fb54a452e5b279eca1c8bf1edabda3df5af0773'
  says: the proxy runs MainToken at 0x8fb54a45
  for:
  - notes
- id: symbol
  call: '0xa279ca693d66fe65ba0062d0218578f424249dfd'
  fn: symbol()(string)
  is: CYPH
  says: the token's symbol is CYPH
  for:
  - what
- id: supply
  call: '0xa279ca693d66fe65ba0062d0218578f424249dfd'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token is initialized with a supply of 1e27 units
  for:
  - whose
- id: owner-balance
  call: '0xa279ca693d66fe65ba0062d0218578f424249dfd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x443355cc33c01bcbab75be553acbf5c7278296f2'
  is: '0'
  says: the owner holds none of the supply; it is held by others
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-a279ca69, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cypher Token (CYPH) proxy running MainToken 0x8fb54a45: OpenZeppelin ECDSA permit, no ERC-1271
    path, beside a direct approve; supply 1e27, owner Safe holds none (whose: users); owner-only UUPS upgrade. Re-rated
    LOW to INFORMATIONAL, PQ-19; project empty (source says Camelot, token named Cypher). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MainToken permit ECDSA.recover only, no 1271; approve direct; initialized proxy, supply 1e27"
  claims: "652ba9106253d15d6405fef9c8378720f8904b57b185b835e4a679dd6e2e66d7"
related: []
---

## What happens

Cypher Token (CYPH) lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit and must call approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x8fb54a452e5b279eca1c8bf1edabda3df5af0773#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes the caller as the holder.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation is MainToken (implementation slot read at the block). MainToken inherits OpenZeppelin ERC20PermitUpgradeable: permit (lines 49-72) hashes the EIP-712 permit, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder. ERC20Upgradeable.approve (lines 149-153) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token owner (a Safe at the block) can upgrade the implementation through UUPS (_authorizeUpgrade is onlyOwner), which could add an ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 49-72) and the implementation source has no isValidSignature.
- Ruled out: an unused implementation: this address is the proxy, initialized, with a total supply of 1e27 CYPH at the block.
- Ruled out: a rated issue: permit forwards all gas to the recovery and no signature is rechecked later, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
