---
id: basedtoken-e391bda9-signed-shortcut-lost
format: 2
title: 'Never-started BasedToken: permit stops for holders moving to real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost, and only for a holder moving to real code; approve stays. The token has no supply
  yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  name: BasedToken
  project: based-bid
  code: verified
  code_url: https://etherscan.io/address/0xe391bda92d3cc7aad96fd09667379b18eb6bd23c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the token is ever started, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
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
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: src/utils/BasedERC20.sol
  line: 95
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: src/utils/BasedERC20.sol
  lines:
  - 87
  - 97
  has: _approve(owner, spender, value);
  says: permit checks the deadline and signature, then sets the holder's allowance
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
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
- id: zero-recovery
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: init-false
  call: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  fn: initialized()(bool)
  is: false
  says: initialize has never run at this address
  for:
  - evidence-2
  - what
- id: supply
  call: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - justification
  - what
- id: name
  call: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  fn: name()(string)
  is: ''
  says: the token has no name yet
  for:
  - notes
- id: owner
  call: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  fn: owner()(address)
  is: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  says: the owner is 0x4e59b448…956c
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
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: src/RewardTokens/LBP/DividendTokenForLBP.sol
  line: 201
  has: constructor() Ownable(msg.sender) {}
  says: the constructor makes its deployer the owner
  for:
  - notes
- id: code-before
  code: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  is: empty
  at: 25832342
  says: the address had no code at block 25,832,342
  for:
  - what
- id: code-at
  code: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  is: contract
  bytes: 20613
  at: 25832343
  says: the code is in place at block 25,832,343
  for:
  - what
- id: create-tx
  tx: '0x1e7decaade6e2b975a5757fa70c65450f110a1e78bffb5779d718167b5076249'
  to: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  ok: true
  says: 0xc4af7042487e57e3329e4861fa6b17a81dd287a4 deployed the code through the CREATE2 deployer at block 25,832,343
  for:
  - what
- id: init-guard
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: src/utils/InitOnce.sol
  line: 18
  has: if (_initialized) revert AlreadyInitialized();
  says: the one-shot flag is the only guard on initialize
  for:
  - evidence-2
  - what
- id: init-open
  call: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  data: '0xc23c6bea00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000158000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: initialize succeeds at the block when called from an arbitrary address
  for:
  - action
  - evidence-2
  - what
- id: init-mints
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: src/RewardTokens/LBP/DividendTokenForLBP.sol
  lines:
  - 225
  - 245
  has: _mint(msg.sender, _totalSupply);
  says: initialize makes the caller the owner and mints the whole supply to it
  for:
  - notes
- id: update-gate
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: src/RewardTokens/LBP/DividendTokenForLBP.sol
  lines:
  - 848
  - 851
  has: validateTransfer(from, to)
  says: the trading gate sits on _update, which transfers run
  for:
  - notes
- id: no-proxy
  storage: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: ecrecover-gas
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with no fixed gas amount
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  is: 0
  says: the address holds 0 ETH
  for:
  - notes
- id: team
  source: '0xe391bda92d3cc7aad96fd09667379b18eb6bd23c'
  file: src/RewardTokens/LBP/DividendTokenForLBP.sol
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
- who: r-e391bda9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedToken 0xe391 (based.bid launchpad, CREATE2-deployed at block 25,832,343): permit is ECDSA
    only (ECDSAInvalidSignature on a zero recovery); approve stays open. Dormant: never initialized, zero supply,
    owner the CREATE2 deployer; an initialize call still succeeds (lane ruling 1, as the other BasedToken cards).
    whose empty. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned checks confirm zero supply, unset initialization and successful public initialization; no duplicate is listed."
  claims: "2492beededa7a49a76eb4501afffc9146bcae6d9dcf953c68ed20cb68ac3fe29"
related: []
---

## What happens

This BasedToken lets a holder approve a spender directly or by an ECDSA-signed permit. Deployed at block 25,832,343, it was never initialized and has no supply; anyone can still start it. A holder whose account takes real code loses permit; approve and EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0xe391bda92d3cc7aad96fd09667379b18eb6bd23c#code) approves only when ECDSA recovers the named holder, with no ERC-1271 check; approve sets it directly.
- [initialize](https://etherscan.io/address/0xe391bda92d3cc7aad96fd09667379b18eb6bd23c#code) has only a one-shot flag, still unset; a call from 0x…dEaD succeeds at the block.

## Reviewer notes

### Mechanism

permit (BasedERC20, lines 78-98) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover and approves only when the recovered address is the holder named in the call. ECDSA.recover calls ecrecover with all remaining gas; a zero recovery returns InvalidSignature (ECDSA lines 142-144) and recover reverts with ECDSAInvalidSignature (line 167). Under EIP-8151 a holder whose account has real code recovers zero, so its permit reverts there; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. approve (ERC20, lines 132-136) sets the same allowance for its caller without a signature; a call from 0x…dEaD returns true at the block. Neither path passes the trading gate, which sits on transfers in _update (lines 848-851). 0xc4af…87a4 deployed the code through the CREATE2 deployer 0x4e59b448…956c at block 25,832,343; the constructor (line 201) made that 69-byte deployer the owner. At block 26,438,999 initialized() is false, totalSupply() is 0, name() is empty and owner() is still 0x4e59b448…956c. initialize (lines 209-246) is guarded only by the one-shot flag (InitOnce line 18); an eth_call from 0x…dEaD succeeds. It sets name and symbol, makes the caller the owner and mints it the whole supply. The signed path is dormant: it carries no balance until someone starts the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: initialize is open to any caller at the block (an eth_call from 0x…dEaD returns success), so the token can still be started at this address.
- Ruled out: unused implementation: the EIP-1967 implementation slot is empty, the dossier lists no proxy, copy or dependent, and initialize starts the token at this address itself.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount (ECDSA line 142).
- Ruled out: ETH at stake: the address holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
