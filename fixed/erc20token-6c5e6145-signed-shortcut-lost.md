---
id: erc20token-6c5e6145-signed-shortcut-lost
format: 2
title: Bamboonium's permit refuses holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab#code
  copies: 2
  family: 3b9fbcbc2dcb0e96a2c291b65be53eee
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  file: draft-ERC20Permit.sol
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  file: draft-ERC20Permit.sol
  lines:
  - 56
  - 59
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  file: ECDSA.sol
  lines:
  - 169
  - 171
  has: if (signer == address(0)) {
  says: ECDSA.recover calls ecrecover with all remaining gas and reverts when it returns nothing
  for:
  - what
- id: approve
  source: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  file: ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - notes
- id: no-1271
  selector: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: code
  code: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  is: contract
  says: the address runs contract code at the block
  for:
  - notes
- id: supply
  call: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - notes
- id: name
  call: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  fn: name()(string)
  is: Bamboonium
  says: the token is named Bamboonium
  for:
  - what
- id: mint
  source: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  file: contracts/ERC20Token.sol
  lines:
  - 28
  - 30
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: an account holding MINTER_ROLE can create tokens at any time
  for:
  - evidence-3
  - what
- id: roles
  source: '0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab'
  file: contracts/ERC20Token.sol
  lines:
  - 15
  - 17
  has: _setupRole(MINTER_ROLE, msg.sender);
  says: the deployer receives the admin, pauser and minter roles in the constructor
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6c5e6145, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/evidence-3: the only way to create holders is mint behind MINTER_ROLE, granted to the
    deployer in the constructor; that operator path stays off the card, and with zero supply and no open mint the
    row should be removed as not-affected (if the lane keeps it, the card must drop the minter clause and say it
    is dormant); title: it names Bamboonium holders, but totalSupply is 0 at the block, so none exist (the card
    was edited after this answer)'
- who: reader-120, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. Bamboonium (verified OZ ERC20Permit): dormant, supply 0 with the minter role still able to mint;
    minter identity left as a question (candidate). The refuter''s objection was partly applied: the title no longer
    speaks of holders; the minter clause stays because a mint that can reopen the path belongs on a dormant card.
    Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets the allowance only if ECDSA.recover equals owner (draft-ERC20Permit.sol:56-59), no 1271 selector; approve (ERC20.sol:136-140) is the direct twin; supply 0 with mint open: dormant"
  claims: "5f18b6b7cf5310996a86c9712b7a6ed997550c6b21dffd159170d84b2f985539"
related: []
---

## What happens

Bamboonium sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No tokens exist at the block, but the minter role can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab#code) sets the caller's own allowance directly, with no signature.
- [mint](https://etherscan.io/address/0x6c5e614501f71c3abbf70d08eb9fd9df958e9eab#code) lets the minter role create tokens; the supply is zero at the block.

## Reviewer notes

### Mechanism

ERC20Token (contracts/ERC20Token.sol) inherits OpenZeppelin 4.x ERC20, ERC20Burnable, Pausable, AccessControl and draft ERC20Permit, and overrides neither permit nor approve. permit (draft-ERC20Permit.sol, lines 41-60) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover (line 56), which calls ecrecover with all remaining gas and reverts on a zero result (ECDSA.sol lines 169-171), requires the signer to equal the owner argument (line 57) and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 136-140) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. The pause hook (_beforeTokenTransfer, ERC20Token.sol lines 32-38) guards transfers, mints and burns, not _approve, so neither permit nor approve depends on the pause state. The roles (DEFAULT_ADMIN, PAUSER, MINTER) go to the deployer in the constructor (lines 14-18); no role function recovers a signature. At block 26,438,999 totalSupply() is 0 and paused() is false; mint (lines 28-30) stays open to MINTER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (draft-ERC20Permit.sol lines 41-60), and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is reached through ECDSA.recover, a plain precompile call with all remaining gas, no fixed gas amount.
- Ruled out: a second signed path: permit is the only recovery in the source; mint, pause and unpause are role-gated by msg.sender.
- Ruled out: a proxy: the verified source at this address is the token itself, with a constructor and no delegatecall.
- Ruled out: not in use: what an address holds and whether anything calls it decide neither the finding nor its rating; totalSupply is 0 and paused is false at the block, and mint (lines 28-30) stays open to MINTER_ROLE, so the token is dormant, not closed for good.

### Questions

- Who holds MINTER_ROLE and DEFAULT_ADMIN_ROLE at the block (RoleGranted/RoleRevoked logs of this address; the deployer got both in the constructor, and AccessControl here is not enumerable)? A renounced or unreachable minter would close the path for good.
- Were tokens ever minted here and later all burned (Transfer logs of this address)? That tells a retired token from one never used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
