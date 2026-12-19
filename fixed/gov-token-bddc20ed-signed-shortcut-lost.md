---
id: gov-token-bddc20ed-signed-shortcut-lost
format: 2
title: CAGA holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose permit; a direct approve call still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  name: Gov_Token
  code: verified
  code_url: https://etherscan.io/address/0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9#code
  proxy_of: '0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call from any CAGA account that moves to real code; permit stops
  working for it.
evidence_level: source
checks:
- id: token-name
  call: '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  fn: symbol()(string)
  is: CAGA
  says: the proxy is the CAGA token
  for:
  - what
- id: permit-recover
  source: '0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the holder, whose allowance is then set
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - justification
  - what
- id: auth
  source: '0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9'
  file: contracts/governance/gov_token.sol
  line: 32
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner can upgrade the token
  for:
  - evidence-2
  - upgradeable
  - what
- id: owner-zero
  call: '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token's owner is the zero address, so nobody can call owner-only functions
  for:
  - evidence-2
  - upgradeable
  - what
- id: impl
  storage: '0xbddc20ed7978b7d59ef190962f441cd18c14e19f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9'
  says: the proxy runs Gov_Token at 0x975bd2ab
  for:
  - evidence-2
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bddc20ed, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CAGA token proxy: ECDSA-only permit; approve stays open. owner() is zero, so nobody can upgrade (upgradeable
    no, backed by a check). INFORMATIONAL PQ-19. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:71-72), approve (ERC20Upgradeable.sol:141) remains; owner() is zero so UUPS upgrade is closed"
  claims: "dac0f559475a2ea2c4cb6490890312a3583bbf0e67bbc77fbf806daa30d3ff30"
related: []
---

## What happens

The CAGA token lets a holder approve a spender by an ECDSA-signed permit that must recover to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. A direct approve still works. The owner is the zero address, so nobody can upgrade it.

## Evidence

- [permit](https://etherscan.io/address/0x975bd2ab5fa5929d07b0c82c7b5b06df5287bff9#code) recovers the signer with ECDSA and requires it to equal the holder.
- The [token](https://etherscan.io/address/0xbddc20ed7978b7d59ef190962f441cd18c14e19f#readProxyContract) has owner() equal to the zero address, and upgrades need the owner.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot holds Gov_Token (0x975bd2ab). Gov_Token inherits OpenZeppelin ERC20PermitUpgradeable: permit (lines 56-75) builds the EIP-712 hash, calls ECDSAUpgradeable.recover (line 71), requires signer == owner (line 72) and then approves. There is no ERC-1271 path. ERC20Upgradeable.approve (line 141) sets the same allowance for msg.sender with no signature. Upgrades go through UUPS upgradeTo, gated by _authorizeUpgrade with onlyOwner (gov_token.sol line 32); owner() reads the zero address at block 26,438,999, so no upgrade and no owner setter (antisnipe address, antisnipe disable) can be called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch in permit: none in lines 56-75 of ERC20PermitUpgradeable.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin's ECDSA uses the ecrecover builtin, which forwards all gas.
- Ruled out: a locked asset: approve and transferFrom work by direct call, so a holder with real code keeps every act permit offers.
- Ruled out: the antisnipe hook (0x3e78f37b, set and not disabled) is called on transfers, not on permit; it is not part of the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
