---
id: braletoken-bff711ec-signed-shortcut-lost
format: 2
title: Brale token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only permit is lost: approve and the ERC-1271 path of signed transfers stay open, so nothing is
  locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbff711ecb663985bb4c7e3892fa771c550cde7d4'
  name: BraleToken
  project: brale
  label: 'deployed by Brale: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e#code
  proxy_of: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  copies: 37
  family: b11a1e2184421b12fee6fafd202f03f9
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts take real code to use approve, or signed transfers through ERC-1271, instead
  of permit.
evidence_level: source
checks:
- id: permit-override
  source: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  file: contracts/BraleToken.sol
  lines:
  - 306
  - 307
  has: return super.permit(owner, spender, value, deadline, v, r, s);
  says: the token's permit, the most derived override, checks the allow list and calls the OpenZeppelin permit
  for:
  - evidence-1
  - what
- id: permit-ecdsa
  source: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit accepts only an ECDSA signature whose recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve-owner
  source: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a permit approves spending of the holder's own tokens
  for:
  - whose
- id: approve-direct
  source: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  file: contracts/BraleToken.sol
  lines:
  - 238
  - 248
  has: return super.approve(spender, amount);
  says: approve sets the same allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: auth-1271
  source: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  file: contracts/BraleToken.sol
  lines:
  - 756
  - 760
  has: SignatureCheckerUpgradeable.isValidSignatureNow(
  says: the EIP-3009 signed transfers check signatures with SignatureChecker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-checker
  source: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/SignatureCheckerUpgradeable.sol'
  lines:
  - 25
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: SignatureChecker tries ECDSA, then asks the signer through ERC-1271
  for:
  - action
  - evidence-2
  - what
- id: team
  source: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  file: contracts/BraleToken.sol
  line: 15
  has: Brale's token contract.
  says: the verified source names Brale as the team behind the token
  for:
  - project
  - what
- id: impl
  storage: '0xbff711ecb663985bb4c7e3892fa771c550cde7d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e'
  says: the address is a proxy to the BraleToken implementation
  for:
  - notes
- id: not-paused
  call: '0xbff711ecb663985bb4c7e3892fa771c550cde7d4'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: deny-list
  call: '0xbff711ecb663985bb4c7e3892fa771c550cde7d4'
  fn: isAllowed(address)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  is: true
  says: an arbitrary address is allowed, so the token runs as a deny list and permit is open
  for:
  - notes
- id: supply
  call: '0xbff711ecb663985bb4c7e3892fa771c550cde7d4'
  fn: totalSupply()(uint256)
  is: 1000000
  says: the supply at the block is 1,000,000 base units
  for:
  - notes
- id: symbol
  call: '0xbff711ecb663985bb4c7e3892fa771c550cde7d4'
  fn: symbol()(string)
  is: SPUDUSD
  says: the proxy is initialized as the SPUDUSD token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bff711ec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BraleToken proxy (SPUDUSD): permit accepts only an ECDSA signature from the owner, with approve
    open by direct call; the signed transfers fall back to ERC-1271. A holder that takes real code loses only permit:
    INFORMATIONAL PQ-19 (re-rated from LOW). The other 36 addresses of the family are not named; listed for the
    copy tool. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-override and permit-ecdsa (BraleToken.sol:306-307; ERC20Permit:71-72) are ECDSA-only; approve-direct and the ERC-1271 path of signed transfers stay"
  claims: "e468b15c481b02bac39969b8896cc1e210ec3a4b3faa2affd12cec8144e2e6be"
related: []
---

## What happens

This Brale token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and signed transfers also ask the account through ERC-1271.

## Evidence

- [permit](https://etherscan.io/address/0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e#code) requires the ECDSA-recovered address to equal the owner, with no ERC-1271 path.
- [transferWithAuthorization](https://etherscan.io/address/0x139e9c51e37fbdfd1e61100fbf843bd3f7274f3e#code) checks signatures with ECDSA, then the account's ERC-1271.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to BraleToken 0.2.0 (UUPS, upgrades gated by UPGRADER_ROLE). permit (BraleToken lines 298-308) applies whenAllowed to owner and spender, then calls ERC20PermitUpgradeable.permit, which recovers with ECDSAUpgradeable.recover and requires signer == owner (lines 71-72); the library reverts on a zero recovery. Under EIP-8151 a holder with real code recovers nothing, so its permit reverts. approve (lines 238-249) is the direct call for the same act. transferWithAuthorization, receiveWithAuthorization and cancelAuthorization go through _requireValidSignature (lines 751-764), which uses SignatureCheckerUpgradeable.isValidSignatureNow: ECDSA first, then the signer's ERC-1271 isValidSignature, so an account with code that implements ERC-1271 keeps them. State at block 26,438,999: not paused; the token runs as a deny list (isAllowed is true for an arbitrary address), so the permit path is open; supply is 1,000,000 base units (1 token at 6 decimals); name and symbol SPUDUSD. Guards on permit: deadline, per-owner nonce, and the deny list, which MODERATOR_ROLE edits through allow and deny; pause does not stop approvals.

### Checks

- Header facts: this address alone, at block 26,438,999; 37 addresses run this code.
- Ruled out: a closed path: paused() is false and isAllowed is true for an arbitrary address at the block, so permit is open.
- Ruled out: an ERC-1271 path in permit: ERC20PermitUpgradeable.permit has none (lines 56-75), unlike the EIP-3009 functions.
- Ruled out: an unused implementation: this address is an initialized proxy (name SPUDUSD, supply set) that the study counted 3 calls to in the last 90 days.
- Ruled out: other copies: the study counts 37 addresses with this code and no priced value in any of them; the dossier lists none of the others, so they are not named here.
- Ruled out: who holds UPGRADER_ROLE, MODERATOR_ROLE and PAUSER_ROLE: only event logs show it; the card does not rely on them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
