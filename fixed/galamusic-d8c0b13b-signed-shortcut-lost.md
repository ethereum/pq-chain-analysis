---
id: galamusic-d8c0b13b-signed-shortcut-lost
format: 2
title: Gala Music holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: The signed approval stops for a holder that moves its account to real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  name: GalaMusic
  code: verified
  code_url: https://etherscan.io/address/0x38397007f883d444e7d4165e0028aec8d643e245#code
  proxy_of: '0x38397007f883d444e7d4165e0028aec8d643e245'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve still works while the
  token is unpaused.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x38397007f883d444e7d4165e0028aec8d643e245'
  says: the proxy's EIP-1967 implementation slot names 0x38397007, the code it runs
  for:
  - evidence-3
- id: proxy-code
  code: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  is: contract
  bytes: 708
  says: 'the address is a contract of 708 bytes: the proxy, not the token code itself'
  for:
  - evidence-3
- id: impl-code
  code: '0x38397007f883d444e7d4165e0028aec8d643e245'
  is: contract
  bytes: 15028
  says: the implementation holds 15,028 bytes of verified token code
  for:
  - evidence-3
- id: permit-selector
  selector: '0x38397007f883d444e7d4165e0028aec8d643e245'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the proxy runs has the permit function
  for:
  - what
- id: approve-selector
  selector: '0x38397007f883d444e7d4165e0028aec8d643e245'
  fn: approve(address,uint256)
  says: the code the proxy runs has a direct approve function
  for:
  - what
- id: permit-src
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer from the holder's signature with ECDSA
  for:
  - evidence-1
  - what
- id: match-src
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the permit
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-src
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, whose answer the change alters
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x38397007f883d444e7d4165e0028aec8d643e245'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38397007f883d444e7d4165e0028aec8d643e245'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector either
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: contracts/GalaMusic.sol
  line: 102
  has: function approve(address _spender, uint256 _value)
  says: the token overrides approve as a public call by the holder
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance and needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: an account with no code can approve a spender through the proxy at this block
  for:
  - evidence-2
  - justification
  - what
- id: caller-empty
  code: '0x1111111111111111111111111111111111111111'
  is: empty
  says: the account that sent the test approve call has no code
  for:
  - what
- id: caller-not-blocklisted
  call: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  fn: isBlocklisted(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  is: false
  says: the test caller is not blocklisted, so the approve call is not refused
  for:
  - what
- id: paused
  call: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block, so permit and approve are open
  for:
  - action
  - evidence-3
  - what
- id: supply
  call: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  fn: totalSupply()(uint256)
  is: 12379502852573271
  says: the total supply is 123,795,028.5, so the token is in use
  for:
  - evidence-3
  - what
- id: token-name
  call: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  fn: name()(string)
  is: Gala Music
  says: the token at this address is named Gala Music
  for:
  - what
- id: domain
  call: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Gala Music
  - '1'
  - 1
  - '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: permit's EIP-712 domain names this token at this address on chain 1
  for:
  - evidence-3
- id: upgrade-src
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: contracts/GalaMusic.sol
  lines:
  - 299
  - 302
  has: function _authorizeUpgrade(address _newImplementation) internal override onlyRole(UPGRADER_ROLE)
  says: an upgrade needs the upgrader role, so the token's code can be replaced
  for:
  - notes
- id: upgrade-selector
  selector: '0x38397007f883d444e7d4165e0028aec8d643e245'
  fn: upgradeTo(address)
  says: the implementation has the UUPS upgradeTo function
  for:
  - notes
- id: permit-gates
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: contracts/GalaMusic.sol
  lines:
  - 196
  - 212
  has: notBlocklisted(_owner) notBlocklisted(_spender) whenNotPaused
  says: permit carries pause and blocklist gates on the holder and the spender
  for:
  - notes
- id: approve-gates
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: contracts/GalaMusic.sol
  lines:
  - 102
  - 111
  has: notBlocklisted(_msgSender()) notBlocklisted(_spender) whenNotPaused
  says: approve carries the same pause and blocklist gates as permit
  for:
  - notes
- id: allowance-gates
  source: '0x38397007f883d444e7d4165e0028aec8d643e245'
  file: contracts/GalaMusic.sol
  lines:
  - 174
  - 182
  has: notBlocklisted(_msgSender()) notBlocklisted(_spender) whenNotPaused
  says: increaseAllowance is another direct path for the holder, with the same gates
  for:
  - notes
- id: approve-code-caller
  call: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0xd8c0b13b551718b808fc97ead59499d5ef862775'
  is: true
  says: an address that has code can still set its own allowance
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d8c0b13b-3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-d8c0b13b + three refuters agree: Gala Music proxy, ECDSA-only permit, direct approve open
    at the block'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the Gala Music proxy runs the implementation, permit is ECDSA-only with no ERC-1271 branch, approve is open at the block and returns true from an address with code, and nothing is locked."
  claims: "f543082fa36b5213f18362f601f62f2f25ee95a18bc7d09b0d39bbcff10a297b"
related: []
---

## What happens

Gala Music lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit: the token recovers the signer and requires it to be the holder. Direct approve is open at the block, unpaused and unblocklisted, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x38397007f883d444e7d4165e0028aec8d643e245#code) recovers the signer with ecrecover and reverts unless the signer is the holder; the code does not ask the holder's account.
- [approve](https://etherscan.io/address/0x38397007f883d444e7d4165e0028aec8d643e245#code) sets the caller's own allowance with no signature, and a call from an address that has code returns true at the block.
- The [proxy](https://etherscan.io/address/0xd8c0b13b551718b808fc97ead59499d5ef862775#code) runs the implementation at 0x38397007; the token is live here: not paused, with its supply and permit domain set.

## Reviewer notes

### Mechanism

GalaMusic is the code behind the ERC1967Proxy at 0xd8c0b13b: the proxy's EIP-1967 implementation slot names 0x38397007, so every call below runs there. permit (GalaMusic.sol 196-212) checks the pause and blocklist gates and calls ERC20PermitUpgradeable.permit (56-74), which hashes the EIP-2612 struct, recovers the signer with ECDSAUpgradeable.recover (line 71) and so with ecrecover (ECDSAUpgradeable.sol 139), requires the recovered address to be the holder (line 72) and sets the allowance (line 74). approve (GalaMusic.sol 102-111) calls ERC20Upgradeable.approve (141-145), which sets _msgSender()'s allowance with no signature; increaseAllowance and decreaseAllowance are open the same way. No ERC-1271 check exists in the source or in the implementation's bytecode. _authorizeUpgrade (GalaMusic.sol 299-303) needs UPGRADER_ROLE, so an upgrade is possible in principle; who holds that role is not established without logs, and the card does not depend on it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation's bytecode, and the permit source has no branch that asks the holder's account.
- Ruled out: another signed path: the only recovery in the verified source is permit's (ERC20PermitUpgradeable.sol line 71); there is no signed order, voucher or meta-transaction here.
- Ruled out: an unused address: the proxy carries the token's whole supply and is not paused at the block.
- Ruled out: a narrower alternative: permit and approve carry the same pause and blocklist gates (GalaMusic.sol 102-111 and 196-212), so approve stays open wherever permit does.
- Ruled out: an upgrade that would keep permit for migrated holders: the implementation slot is set and _authorizeUpgrade needs UPGRADER_ROLE, but who holds that role is not readable without logs, so the card does not rest on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
