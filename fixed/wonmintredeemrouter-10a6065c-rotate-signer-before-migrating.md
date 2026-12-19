---
id: wonmintredeemrouter-10a6065c-rotate-signer-before-migrating
format: 2
title: 'WonMintRedeemRouter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Shut at the block (no WON minter role). The WON admin can grant it; then a signer with real code breaks quotes.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  name: WonMintRedeemRouter
  code: verified
  code_url: https://etherscan.io/address/0x10a6065c132ecc1b56fcdf51711495175a97e629#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  file: contracts/WonMintRedeemRouter.sol
  line: 199
  has: address recovered = ECDSA.recover(digest, sig);
  says: _check recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  file: contracts/WonMintRedeemRouter.sol
  line: 200
  has: if (recovered != signer) revert BadSig();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  file: contracts/WonMintRedeemRouter.sol
  line: 93
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  fn: signer()(address)
  is: '0x2737e5233f1a3097c4f5270a1a923271753841ca'
  says: The signer it keeps in storage is 0x2737e5233f1a3097c4f5270a1a923271753841ca at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2737e5233f1a3097c4f5270a1a923271753841ca'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-call
  source: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  file: contracts/WonMintRedeemRouter.sol
  line: 147
  has: won.mint(q.user, q.amountOut, refId);
  says: depositAndMint ends by minting WON through the WON token
  for:
  - what
  - evidence-1
  - notes
- id: burn-call
  source: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  file: contracts/WonMintRedeemRouter.sol
  line: 167
  has: won.burn(address(this), q.amountIn, refId);
  says: redeemAndPayout burns WON through the WON token
  for:
  - what
  - evidence-1
  - notes
- id: won-address
  call: '0x10a6065c132ecc1b56fcdf51711495175a97e629'
  fn: won()(address)
  is: '0x734d07d90c26e98a2c91882c72513a8203337d78'
  says: the router's WON token
  for:
  - what
  - evidence-1
  - notes
- id: won-guard
  source: '0x734d07d90c26e98a2c91882c72513a8203337d78'
  file: contracts/Won.sol
  lines:
  - 271
  - 272
  has: function mint(address to, uint256 amount, string memory refId) public onlyRole(MINTER_ROLE)
  says: WON mints only for a holder of MINTER_ROLE
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: won-burn-guard
  source: '0x734d07d90c26e98a2c91882c72513a8203337d78'
  file: contracts/Won.sol
  lines:
  - 281
  - 282
  has: function burn(address from, uint256 amount, string memory refId) public onlyRole(MINTER_ROLE)
  says: WON burns only for a holder of MINTER_ROLE
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: router-not-minter
  call: '0x734d07d90c26e98a2c91882c72513a8203337d78'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x10a6065c132ecc1b56fcdf51711495175a97e629']
  is: false
  says: the router does not hold MINTER_ROLE on WON at the block, so both signed functions revert
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: grant-setter
  source: '0x734d07d90c26e98a2c91882c72513a8203337d78'
  file: contracts/Won.sol
  line: 71
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the admin of a role can grant it
  for:
  - what
  - evidence-2
  - notes
- id: minter-admin
  call: '0x734d07d90c26e98a2c91882c72513a8203337d78'
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6']
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - what
  - evidence-2
  - notes
- id: won-admin
  call: '0x734d07d90c26e98a2c91882c72513a8203337d78'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x964647019860f89d3396175bf2fcb70e7cbcd274']
  is: true
  says: 0x9646…d274 holds DEFAULT_ADMIN_ROLE on WON at the block
  for:
  - what
  - evidence-2
  - evidence-3
  - notes
- id: admin-code
  code: '0x964647019860f89d3396175bf2fcb70e7cbcd274'
  is: empty
  says: the WON admin is an account without code
  for:
  - evidence-3
  - notes
- id: admin-live
  nonce: '0x964647019860f89d3396175bf2fcb70e7cbcd274'
  min: 1
  says: the WON admin's account has sent transactions, so it can grant the role
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _check recovers with ECDSA.recover (line 199) and accepts only the stored signer (line 200); no 1271 selector; setSigner (line 93) replaces it; signer 0x2737\u202641ca has no code."
  claims: "25ddde479e7ada2bf4686e71ef24c6831b4f52fef79f1317f2ec3e05da6e14aa"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _check (WonMintRedeemRouter.sol:199-200) accepts only the stored EOA signer via ECDSA.recover, no 1271; router lacks MINTER_ROLE but live WON admin can grant it; setSigner (l.93) rotates"
  claims: "c9a7bfe518177afb3a0d72114960ad3a1179ba1520983b7386939b5e7876afe1"
related: []
---

## What happens

WonMintRedeemRouter checks the stored signer's ECDSA signature on quotes, but both quote functions are shut at the block: the router lacks the WON token's minter role. The WON admin can grant it; then a signer that takes real code breaks quotes. EIP-7702 delegations still work.

## Evidence

- [_check](https://etherscan.io/address/0x10a6065c132ecc1b56fcdf51711495175a97e629#code) recovers the signature with ECDSA against the stored signer; the quote functions then mint or burn WON, which needs the minter role.
- [WON's grantRole](https://sourcify.dev/server/repo-ui/1/0x734d07d90c26e98a2c91882c72513a8203337d78) lets its admin grant the minter role; the router's setSigner replaces the signer.
- The router lacks the minter role at the block; the WON admin is [0x9646…d274](https://etherscan.io/address/0x964647019860f89d3396175bf2fcb70e7cbcd274), an account without code.

## Reviewer notes

### Mechanism

_check (contracts/WonMintRedeemRouter.sol, line 177) recovers a signer on line 199 and tests it on line 200 against the signer it keeps in storage (signer() returns 0x2737e5233f1a3097c4f5270a1a923271753841ca). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/WonMintRedeemRouter.sol, line 93) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: depositAndMint calls won.mint (line 147) and redeemAndPayout calls won.burn (line 167); both WON functions require MINTER_ROLE (Won.sol, lines 272 and 282), and hasRole(MINTER_ROLE, router) is false at the block, so both revert after the signature check. MINTER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by 0x9646…d274, an account without code that has sent transactions; it can grant the role with grantRole (Won.sol, line 71). The path is not closed for good. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the missing WON minter role and the WON admin's way to grant it; migration notice and rating stand.
