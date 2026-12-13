---
id: basedtoken-a5bcb5a5-signed-shortcut-lost
format: 2
title: 'Uninitialized BasedToken: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost, for holders whose accounts take real code; approve works, and no one holds the
  token yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  name: BasedToken
  project: based-bid
  code: verified
  code_url: https://etherscan.io/address/0xa5bcb5a53a8b64aca3800893b178c7f39efec023#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: src/utils/BasedERC20.sol
  lines:
  - 93
  - 97
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: permit recovers the signer with ECDSA and approves only when it is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 143
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no fixed gas amount and no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: approve
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve from an ordinary address succeeds at the block
  for:
  - action
  - what
- id: init
  call: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  fn: initialized()(bool)
  is: false
  says: initialize was never called at this address
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply, so no account holds a balance
  for:
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  slot: 12
  is: '0x0000000000000000000000004e59b44847b379578588920ca78fbf26c0b4956c'
  says: the owner slot still holds the factory that deployed the code
  for:
  - notes
- id: factory
  code: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: contract
  bytes: 69
  says: the owner is a 69-byte contract
  for:
  - notes
- id: ctor
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStock.sol
  line: 50
  has: constructor() Ownable(msg.sender) {}
  says: the constructor makes the deployer the owner
  for:
  - notes
- id: unused
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStock.sol
  lines:
  - 48
  - 49
  has: only affects the (unused) master deployment
  says: the team's comment calls the deployment that keeps the constructor's owner unused
  for:
  - notes
- id: initonce
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: src/utils/InitOnce.sol
  lines:
  - 17
  - 20
  has: if (_initialized) revert AlreadyInitialized();
  says: initialize is guarded only by a one-shot flag, not by a caller check
  for:
  - what
- id: init-call
  call: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  data: '0xad2c435c00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: initialize called from an unrelated address succeeds at the block
  for:
  - evidence-2
  - what
- id: mint
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStock.sol
  lines:
  - 52
  - 65
  has: _mint(_msgSender(), _totalSupply);
  says: initialize sets the caller as owner and mints the supply to it
  for:
  - evidence-2
- id: update
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStock.sol
  lines:
  - 123
  - 128
  has: function _update(address from, address to, uint256 value) internal override validateTransfer(from, to) {
  says: the trading and window guards sit on transfers, not on permit
  for:
  - notes
- id: no-1271
  bytecode: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: team
  source: '0xa5bcb5a53a8b64aca3800893b178c7f39efec023'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStock.sol
  line: 2
  has: //Created on based.bid
  says: the verified source names based.bid as its launchpad
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a5bcb5a5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedToken (based.bid launchpad), never initialized: permit approves only when ECDSA recovers
    the named holder; approve stays open. Dormant: initialized() false, supply 0, owner still the CREATE2 deployer;
    initialize is open to anyone (a call from 0x...dEaD succeeds at the block), so the path is not closed. LOW ->
    INFORMATIONAL PQ-19, liveness. Reader''s steer: written as a card, following the ruling of three refuters on
    the same shape (0x74f6bbb5): a standalone token no proxy or clone runs is not an unused implementation. The
    refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned checks show zero supply and public initialization still available, supporting the stated dormant path; no duplicate is listed."
  claims: "dc134af5a5af8876472159695f748be7c85278f98d8cc67e0ce155ab16b7168a"
related: []
---

## What happens

This BasedToken lets a holder approve a spender by direct call or by an ECDSA-signed permit. It was never initialized and has no supply, but anyone can still initialize it. A holder whose account takes real code loses permit; an EIP-7702 delegation and approve keep working.

## Evidence

- [permit](https://etherscan.io/address/0xa5bcb5a53a8b64aca3800893b178c7f39efec023#code) approves only when ECDSA recovers the holder; approve sets the same allowance by direct call.
- [initialize](https://etherscan.io/address/0xa5bcb5a53a8b64aca3800893b178c7f39efec023#code) is unset at the block (initialized() false, totalSupply() 0) and a call of it from 0x…dEaD succeeds.

## Reviewer notes

### Mechanism

permit (BasedERC20, lines 78-98) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover, which calls the ecrecover precompile, and approves only when the recovered address is the holder named in the call. approve (ERC20, lines 132-136) sets the same allowance for its caller without a signature. Under EIP-8151 a holder whose account has real code no longer recovers, so its permit reverts inside ECDSA.recover (ECDSAInvalidSignature); approve keeps working, and an EIP-7702 delegation still recovers. Permit passes no trading or window guard; those gate transfers in _update (lines 123-128). State at the block: initialized() is false, totalSupply() is 0 and owner() is still the factory 0x4e59b448…956c that deployed the code and that the constructor's Ownable(msg.sender) made owner, a 69-byte contract. No account holds a balance, so the signed path is dormant. It is not closed: initialize is public and guarded only by a one-shot flag (InitOnce, lines 17-20), and an eth_call of it from 0x…dEaD succeeds at the block; it sets the caller as owner and mints the supply to it (lines 52-65). The team's comment calls the deployment that keeps the constructor's owner unused (lines 48-49).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: removal as an unused implementation: the address runs its own constructor-built code, the dossier lists no proxy, copy or dependent, and initialize is open to anyone at the block, so the path is dormant, not closed.
- Ruled out: an ERC-1271 path for holders with real code: the ERC-1271 selector 0x1626ba7e is not in the code.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount (ECDSA lines 140-143).
- Ruled out: funds at stake: the address holds no ETH and the token has no supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
