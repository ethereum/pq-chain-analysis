---
id: mock-08fd92f8-signed-shortcut-lost
format: 2
title: Mock token holders lose permit and signed delegation if they take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegation stop, for holders who move to real code; approve and delegate
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08fd92f8e11c7ef81b930d438daaa57fba25f025'
  name: Mock
  code: verified
  code_url: https://etherscan.io/address/0x99977c56ed58a3fc1678b2b086038961e866ebee#code
  proxy_of: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  copies: 2
  family: 05fee49ffe190b681fc316e34de6e040
  upgradeable: 'yes'
  admin: '0xc1971094512cbb25cb4bcb73016f13c79280eb37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve and delegate directly instead of permit or delegateBySig once a holder's account takes real
  code.
evidence_level: source
checks:
- id: mock-decl
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: contracts/Mock.sol
  line: 12
  has: contract Mock is Initializable, ERC20Upgradeable, ERC20PermitUpgradeable, ERC20VotesUpgradeable, OwnableUpgradeable
    {
  says: Mock is an upgradeable ERC-20 with permit and votes, and no pause
  for:
  - evidence-3
  - what
- id: disable-init
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: contracts/Mock.sol
  line: 15
  has: _disableInitializers();
  says: the implementation's own address cannot be initialized
  for:
  - notes
- id: permit-deadline
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 56
  has: if (block.timestamp > deadline) {
  says: permit's only time guard is the deadline the signer picks
  for:
  - evidence-3
  - what
- id: permit-recover
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: permit approves only when the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: dbs-expiry
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 174
  has: if (block.timestamp > expiry) {
  says: delegateBySig's only time guard is the expiry the signer picks
  for:
  - evidence-3
  - what
- id: dbs-recover
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 177
  - 184
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA, uses its nonce and delegates its votes
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-plain
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover is a plain ecrecover, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-src
  source: '0x99977c56ed58a3fc1678b2b086038961e866ebee'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 160
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl-slot
  storage: '0x08fd92f8e11c7ef81b930d438daaa57fba25f025'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000099977c56ed58a3fc1678b2b086038961e866ebee'
  says: the proxy runs the Mock implementation
  for:
  - evidence-3
  - what
- id: supply
  call: '0x08fd92f8e11c7ef81b930d438daaa57fba25f025'
  fn: totalSupply()(uint256)
  is: '4001000000000000000000000'
  says: the proxy was initialized and 4,001,000 tokens exist
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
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
- who: r-08fd92f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running the Mock token (4,001,000 supply): permit and delegateBySig recover with ECDSA
    only, approve and delegate the twins, no pause. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness.
    Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA (64-65, 177), approve and delegate direct; implementation slot and supply read; no pause"
  claims: "283399382545ce252d2998cf94ae157d4f88ecf574a2a2e0f39dd194d32c0cee"
related: []
---

## What happens

Mock is an upgradeable ERC-20 voting token with no pause. Its permit and delegateBySig check a holder's signature by ECDSA only, and both are open at the block. A holder whose account takes real code loses them; direct approve and delegate still work, as does an EIP-7702 delegation.

## Evidence

- [permit](https://sourcify.dev/server/repo-ui/1/0x99977c56ed58a3fc1678b2b086038961e866ebee) approves only if plain ECDSA recovers the owner; delegateBySig delegates for the recovered address.
- [approve and delegate](https://sourcify.dev/server/repo-ui/1/0x99977c56ed58a3fc1678b2b086038961e866ebee) do the same acts by a direct call from the holder, with no signature.
- The [proxy](https://etherscan.io/address/0x08fd92f8e11c7ef81b930d438daaa57fba25f025#code) runs this Mock code at the block; the token has no pause, only the signer's own deadlines.

## Reviewer notes

### Mechanism

The proxy (OpenZeppelin TransparentUpgradeableProxy) delegates to Mock (contracts/Mock.sol line 12: ERC20, ERC20Permit, ERC20Votes, Ownable, upgradeable variants). permit (ERC20PermitUpgradeable.sol lines 47-70) checks the deadline (line 56), recovers the signer with ECDSA.recover (line 64), reverts unless it equals owner (line 65), then approves. delegateBySig (VotesUpgradeable.sol lines 166-185) checks expiry (line 174), recovers the signer with ECDSA.recover (line 177), consumes that signer's nonce (line 183) and delegates its votes (line 184). ECDSA.recover ends in a plain ecrecover (ECDSA.sol line 148); no ERC-1271 call is on either path. The guards on both paths are the caller-chosen deadline or expiry and the signer's own nonce; Mock has no pause. approve (ERC20Upgradeable.sol lines 143-146) and delegate (VotesUpgradeable.sol lines 158-161) do the same acts for msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: both paths use the ECDSA library (plain ecrecover, ECDSA.sol line 148); no SignatureChecker is in the verified sources.
- Ruled out: a break with nobody migrating: the recovery forwards all gas, no fixed gas amount.
- Ruled out: a signature another party relied on earlier: permit and delegateBySig use the signature in the same call.
- Ruled out: the implementation 0x99977c56ed58a3fc1678b2b086038961e866ebee as the address in use: its constructor disables initializers (Mock.sol line 15); this card is about the proxy.
- Ruled out: a dormant or closed path: Mock declares no pause (Mock.sol line 12); the only guards are the signer's own deadline or expiry and nonce, and the proxy points at Mock at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
