---
id: argonottoken-6b93a120-signed-shortcut-lost
format: 2
title: ARGNOT holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; it can still approve, and bridge after moving
  ARGNOT elsewhere.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  name: ArgonotToken
  project: argon
  label: 'Argonot: ARGNOT Token'
  code: verified
  code_url: https://etherscan.io/address/0x6b93a120829558c18f8cd54a96e8024ef973ce52#code
  copies: 2
  family: 1cbe9a892add3e951127789462810ac4
  upgradeable: 'no'
value:
  usd: 2299
  basis: held
activity:
  txs_90d: 1316
impact: liveness
action: Tell ARGNOT holders whose accounts will take real code to approve directly and to bridge to Argon from an
  account without real code.
evidence_level: source
checks:
- id: symbol
  call: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  fn: symbol()(string)
  is: ARGNOT
  says: the token's symbol is ARGNOT
  for:
  - what
- id: supply
  call: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  fn: totalSupply()(uint256)
  is: '72098474725739079708060'
  says: 72,098.47 ARGNOT are in supply
  for:
  - what
- id: hold-a867
  call: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa867bd045a2f3f4bc597582e12447a6190740545'
  is: '27851007753941466811290'
  says: 0xa867bd04…0545 holds 27,851 ARGNOT
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  is: '2299900720'
  says: the token address itself holds 2,299.90 USDC
  for:
  - notes
- id: permit
  source: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit recovers the signer, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: gateway
  call: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  fn: gateway()(address)
  is: '0x57bd330f43e03665564734cc7518541157b8a0af'
  says: the token's gateway is 0x57bd330f…a0af
  for:
  - what
- id: burn-only-gateway
  source: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  file: project/contracts/CanonicalMintableBurnableERC20.sol
  lines:
  - 44
  - 45
  has: function burnFrom(address account, uint256 amount) external onlyGateway {
  says: only the gateway can burn, spending the holder's allowance
  for:
  - what
- id: gw-permit
  source: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  file: project/contracts/MintingGateway.sol
  lines:
  - 580
  - 581
  has: ICanonicalToken(token).permit(msg.sender, address(this), tokenAmount, deadline, v, r, s);
  says: startTransferToArgon calls the token's permit for the sender, then burns
  for:
  - action
  - evidence-3
  - what
- id: gw-impl
  storage: '0x57bd330f43e03665564734cc7518541157b8a0af'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003564eb5e11033d43ffff8edb58dd3d23eb932f00'
  says: the gateway is a proxy running 0x3564eb5e…2f00
  for:
  - what
- id: gw-sel
  selector: '0x3564eb5e11033d43ffff8edb58dd3d23eb932f00'
  fn: startTransferToArgon(address,uint128,bytes32,uint256,uint8,bytes32,bytes32)
  says: the gateway's code holds startTransferToArgon
  for:
  - what
- id: gw-paused
  call: '0x57bd330f43e03665564734cc7518541157b8a0af'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - notes
- id: gw-tx
  tx: '0x442f28733ef6b465a93ce28bac7c92f3b4d7b475499878c482db0e649028d329'
  to: '0x57bd330f43e03665564734cc7518541157b8a0af'
  ok: true
  says: a real transfer to Argon was sent to the gateway and succeeded
  for:
  - evidence-3
  - what
- id: replay-today
  replay: '0x6277de22612fa897521568d9ffb1a9311a557c4662b26e5010d832f13709bd2b'
  run: today
  ok: true
  says: a real startTransferToArgon that recovers its sender through this token succeeds on the fork
  for:
  - evidence-3
- id: replay-8151
  replay: '0x6277de22612fa897521568d9ffb1a9311a557c4662b26e5010d832f13709bd2b'
  run: eip8151
  ok: true
  says: the same transaction succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: team
  source: '0x6b93a120829558c18f8cd54a96e8024ef973ce52'
  file: ArgonotToken.sol
  line: 7
  has: '@author Argon Protocol'
  says: 'the verified source names the team: @author Argon Protocol'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6b93a120, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''such a holder must first move it to an account without code'' is wrong for EIP-7702
    delegated accounts, which still bridge (tx 2a766d3b… from delegated 0x981a…0a5d). Write: ''such a holder must
    first move its ARGNOT to an account without real code (an EIP-7702 delegation works); the Argon recipient is
    chosen in the call, so the same Argon account still receives it.''; whose/value: the header''s ''$2,299, users''
    funds (this address)'' is 2,299.90 USDC stuck at the token''s own address. No funct (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArgonotToken (ARGNOT; 2 addresses): OZ 5 permit (ECDSA only, no ERC-1271) beside approve; Argon''s
    gateway bridges only via permit(msg.sender) then burnFrom, but the Argon recipient is a call parameter, so a
    holder with real code moves ARGNOT to another account and bridges; nothing locked. 2,299.90 USDC stuck at the
    token address (whose unset). LOW -> INFORMATIONAL PQ-19, liveness. Refuter objected to what-1, what-3, the justification
    and whose; the reader applied all four and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team argon rests on `team`: project/contracts/ArgonotToken.sol lines 7-7: /// @author Argon Protocol"
  claims: "409d1feeed753731fe40acb49cd72a5a00cfe5e2fa4742af65e936e1d9fc5888"
related: []
---

## What happens

ARGNOT holders can approve by ECDSA permit or by direct approve (72,098 in supply). A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Argon's gateway bridges only via permit; such a holder first moves its ARGNOT to an account without real code, then bridges.

## Evidence

- [permit](https://etherscan.io/address/0x6b93a120829558c18f8cd54a96e8024ef973ce52#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x6b93a120829558c18f8cd54a96e8024ef973ce52#code) sets the caller's allowance with no signature.
- [A transfer to Argon](https://etherscan.io/tx/0x442f28733ef6b465a93ce28bac7c92f3b4d7b475499878c482db0e649028d329) calls the gateway, which takes the holder's permit and then burns.

## Reviewer notes

### Mechanism

ArgonotToken inherits CanonicalMintableBurnableERC20, which is OpenZeppelin 5.6.1 ERC20Permit. permit (ERC20Permit.sol 42-65) recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 190, no fixed gas amount) and reverts unless it equals owner, then sets the allowance. approve (ERC20.sol 120-124) sets msg.sender's allowance with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the code. mint and burnFrom are callable only by the immutable gateway 0x57bd330f (a proxy running 0x3564eb5e). The gateway's startTransferToArgon (selector 0x18a8f1f0; MintingGateway.sol 567-591 in this bundle) calls token.permit(msg.sender, ...) and then burnFrom(msg.sender, ...): it never uses an allowance set by approve, so a holder whose account takes real code cannot start a transfer to Argon from that account. The holder can still transfer the tokens to an account without real code and start it from there. The gateway is not paused at the block. Real transfers to Argon in the window recovered their senders (two of them EIP-7702-delegated accounts), and the replay of 0x6277de22 succeeds today and under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount; the replay of startTransferToArgon 0x6277de22 succeeds under EIP-8151.
- Ruled out: a locked balance: a holder with real code keeps transfer and approve; only the gateway's permit-only burn needs another account first.
- Ruled out: the sibling token ARGN 0xf3d6b714dc93bc6c44bc766cc92f4a0d99344932 runs the same token code with its own supply (146,146 ARGN) and has no row; it is not covered by this card.
- Ruled out: the held value as the exposure: the 2,299.90 USDC the tool counts is held by the token address itself; holders' money is the ARGNOT supply.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the gateway 0x57bd330f43e03665564734cc7518541157b8a0af as covered here: its startTransferToArgon takes only the sender's permit, and its own authority and council signatures are its own matter; this card only says what a holder of this token must do first.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
