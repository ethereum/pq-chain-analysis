---
id: basedtoken-f97aa109-signed-shortcut-lost
format: 2
title: 'Never-initialized BasedToken: permit stops for holders with real code'
status: confirmed
severity: INFORMATIONAL
justification: Holders lose only permit, and only by moving to real code; approve still works. The token has no
  supply yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  name: BasedToken
  project: based-bid
  code: verified
  code_url: https://etherscan.io/address/0xf97aa109117f4cc04375cb74d82b76ba5e047fe1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the token is ever started, tell holders that permit stops once their accounts take real code; approve
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/utils/BasedERC20.sol
  line: 94
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/utils/BasedERC20.sol
  line: 95
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/utils/BasedERC20.sol
  line: 97
  has: _approve(owner, spender, value);
  says: permit then sets the holder's allowance in the same call
  for:
  - what
- id: zero-revert
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 167
  has: revert ECDSAInvalidSignature();
  says: a zero recovery makes ECDSA.recover revert with ECDSAInvalidSignature; ecrecover gets all remaining gas
  for:
  - what
- id: approve
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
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
- id: no-1271
  bytecode: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: init-false
  call: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  fn: initialized()(bool)
  is: false
  says: initialize has never run at this address
  for:
  - evidence-2
  - what
- id: supply
  call: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - justification
  - what
- id: owner
  storage: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  slot: 12
  is: '0x0000000000000000000000004e59b44847b379578588920ca78fbf26c0b4956c'
  says: the owner slot still holds the contract that deployed the code
  for:
  - notes
- id: owner-code
  code: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: contract
  bytes: 69
  says: the owner is a 69-byte contract
  for:
  - notes
- id: ctor
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStockWithCooldown.sol
  line: 68
  has: constructor() Ownable(msg.sender) {}
  says: the constructor makes its deployer the owner
  for:
  - notes
- id: init-guard
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/utils/InitOnce.sol
  line: 18
  has: if (_initialized) revert AlreadyInitialized();
  says: the one-shot flag is the only guard on initialize
  for:
  - evidence-2
  - what
- id: init-open
  call: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  data: '0xad2c435c00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: initialize succeeds at the block when called from an arbitrary address
  for:
  - action
  - evidence-2
  - what
- id: init-mints
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStockWithCooldown.sol
  lines:
  - 70
  - 84
  has: _mint(_msgSender(), _totalSupply);
  says: initialize sets name and symbol, makes the caller the owner and mints the whole supply to it
  for:
  - notes
- id: update
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStockWithCooldown.sol
  lines:
  - 185
  - 191
  has: function _update(address from, address to, uint256 value) internal override validateTransfer(from, to) {
  says: the trading, window and cooldown guards sit on transfers, not on permit or approve
  for:
  - notes
- id: no-proxy
  storage: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-proxy-lib
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/utils/InitOnce.sol
  line: 5
  has: no proxy / upgradeable library
  says: the source says the tokens are deployed directly, not behind a proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  is: 0
  says: the address holds no ETH
  for:
  - notes
- id: team
  source: '0xf97aa109117f4cc04375cb74d82b76ba5e047fe1'
  file: src/SimpleTokens/LBP/SimpleTokenForLBPWithStockWithCooldown.sol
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
- who: r-f97aa109, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedToken 0xf97a, the unused master deployment of based.bid''s launchpad token (each launch
    token is deployed in full by CREATE2, not cloned): permit is ECDSA only; approve stays open. Dormant: never
    initialized, no supply, owner the CREATE2 deployer; an initialize call still succeeds, so it can be started
    here (lane ruling 1, as the earlier BasedToken cards). whose empty. LOW -> INFORMATIONAL PQ-19, liveness. The
    refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit beside direct approve; pinned checks confirm zero supply, unset initialization and successful initialize and approve calls; no duplicate is listed."
  claims: "7f514978abf597962e81890170fd01242cfeae2feca8386273457bec7dbb4ed5"
related: []
---

## What happens

This BasedToken lets a holder approve a spender by direct call or by an ECDSA-signed permit. A holder whose account takes real code loses permit; approve and an EIP-7702 delegation keep working. It was never initialized and has no supply; any address can still call initialize to start it.

## Evidence

- [permit](https://etherscan.io/address/0xf97aa109117f4cc04375cb74d82b76ba5e047fe1#code) approves only when ECDSA recovers the holder named in the call; the code has no ERC-1271 check.
- [initialize](https://etherscan.io/address/0xf97aa109117f4cc04375cb74d82b76ba5e047fe1#code) is guarded only by a one-shot flag, unset at the block; a call from 0x…dEaD succeeds.

## Reviewer notes

### Mechanism

permit (BasedERC20, lines 78-98) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover and reverts unless it is the holder named in the call; then it sets the allowance. Under EIP-8151 ecrecover returns zero for a holder whose account has real code, and ECDSA.recover reverts with ECDSAInvalidSignature (ECDSA lines 142-144, 166-167). An EIP-7702 delegation still recovers. The code has neither ERC-1271 selector. approve (ERC20, lines 132-136) sets the same allowance for its caller without a signature. The trading flag, window and cooldown guard only transfers, in _update (lines 185-191), not permit or approve. State at the block: initialized() is false, totalSupply() is 0, and the owner slot still holds 0x4e59b448…956c, a 69-byte contract that deployed the code (the constructor makes its deployer the owner). initialize (lines 70-84) is guarded only by the one-shot flag (InitOnce, line 18); an eth_call from 0x…dEaD succeeds at the block. It sets name and symbol, makes the caller the owner and mints the whole supply to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: initialize is open to any caller at the block (an eth_call from 0x…dEaD returns success), so the token can still be started at this address.
- Ruled out: an unused implementation: the EIP-1967 implementation slot is empty, the code has no DELEGATECALL, the source says the tokens use no proxy library, and initialize starts the token at this address itself.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA line 142), no fixed gas amount.
- Ruled out: a signature others rely on later: permit sets the allowance in the same call and keeps nothing to check later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
