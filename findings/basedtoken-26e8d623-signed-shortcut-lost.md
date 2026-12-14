---
id: basedtoken-26e8d623-signed-shortcut-lost
format: 2
title: 'Never-started BasedToken: holders moving to real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving to real code; approve still works. Nobody holds the
  token yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  name: BasedToken
  project: based-bid
  code: verified
  code_url: https://etherscan.io/address/0x26e8d623741aebd9721e501b2375864ca10e5ddc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the token is ever started, tell holders that permit stops once their account takes real code; approve
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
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
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: src/utils/BasedERC20.sol
  line: 95
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: src/utils/BasedERC20.sol
  lines:
  - 87
  - 97
  has: _approve(owner, spender, value);
  says: permit checks the deadline and signature, then sets the holder's allowance
  for:
  - what
- id: approve-body
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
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
  call: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve from an ordinary address succeeds at the block
  for:
  - what
- id: zero-recovery
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: no-1271
  bytecode: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: init-false
  call: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  fn: initialized()(bool)
  is: false
  says: initialize has never run at this address
  for:
  - evidence-2
  - what
- id: supply
  call: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - justification
  - what
- id: name
  call: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  fn: name()(string)
  is: ''
  says: the token has no name yet
  for:
  - notes
- id: owner
  call: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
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
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: src/SimpleTokens/Flash/SimpleTokenWithStockWithCooldown.sol
  line: 58
  has: constructor() Ownable(msg.sender) {}
  says: the constructor makes its deployer the owner
  for:
  - notes
- id: code-before
  code: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  is: empty
  at: 25832330
  says: the address had no code at block 25,832,330
  for:
  - notes
- id: code-at
  code: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  is: contract
  bytes: 11289
  at: 25832331
  says: the code is in place at block 25,832,331
  for:
  - notes
- id: init-guard
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: src/utils/InitOnce.sol
  line: 18
  has: if (_initialized) revert AlreadyInitialized();
  says: the one-shot flag is the only guard on initialize
  for:
  - evidence-2
  - what
- id: init-open
  call: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  data: '0xad2c435c00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: initialize succeeds at the block when called from an arbitrary address
  for:
  - action
  - evidence-2
  - what
- id: init-mints
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: src/SimpleTokens/Flash/SimpleTokenWithStockWithCooldown.sol
  lines:
  - 71
  - 73
  has: _mint(_msgSender(), _totalSupply);
  says: initialize makes the caller the owner and mints the whole supply to it
  for:
  - evidence-2
- id: update-gate
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: src/SimpleTokens/Flash/SimpleTokenWithStockWithCooldown.sol
  lines:
  - 175
  - 181
  has: _requireWindowOpen();
  says: the trading window and cooldown sit on _update, which transfers run
  for:
  - notes
- id: no-proxy
  storage: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: ecrecover-gas
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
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
  - '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  is: 0
  says: the address holds 0 ETH
  for:
  - notes
- id: team
  source: '0x26e8d623741aebd9721e501b2375864ca10e5ddc'
  file: src/SimpleTokens/Flash/SimpleTokenWithStockWithCooldown.sol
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
- who: r-26e8d623, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedToken (based.bid launchpad) at 0x26e8d623. permit recovers the signer with OZ ECDSA.recover
    and sets the allowance only when it equals the named holder; there is no ERC-1271 path. Direct approve sets
    the same allowance without a signature. A holder whose account takes real code would lose permit and keep approve;
    an EIP-7702 delegation still recovers. State at block 26,438,999: code in place since block 25,832,331, initialized()
    false, totalSupply 0, owner is the 69-byte CREATE2 deployer 0x4e59b448, 0 ETH, EIP-1967 slot empty. initialize
    is guarded only by a one-shot flag and an eth_call from 0x...dEaD succeeds, so anyone can start the token. Dormant
    token. Rated INFORMATIONAL PQ-19, signed-shortcut-lost, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and surviving approve establish PQ-19; pinned checks confirm zero supply and open initialization, and no duplicate is listed."
  claims: "7753e5affa77524e20c48a2d4d74e2c2ba0b36bb6540d7591b574012ae447524"
related: []
---

## What happens

BasedToken lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. The token was never started: it has no supply, and anyone can still call initialize.

## Evidence

- [permit](https://etherscan.io/address/0x26e8d623741aebd9721e501b2375864ca10e5ddc#code) recovers the signer with ECDSA and requires it to be the holder; the code has no ERC-1271 check.
- [initialize](https://etherscan.io/address/0x26e8d623741aebd9721e501b2375864ca10e5ddc#code) has only a one-shot flag, still unset: a call from any address succeeds, makes it owner and mints it the supply.

## Reviewer notes

### Mechanism

permit (BasedERC20, lines 78-98) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover and sets the allowance only when the recovered address is the holder named in the call. ECDSA.recover calls ecrecover with all remaining gas; a zero recovery becomes InvalidSignature (ECDSA lines 142-144) and reverts with ECDSAInvalidSignature (lines 166-167). Under EIP-8151 a holder whose account has real code recovers zero, so its permit reverts; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. approve (ERC20, lines 132-136) sets the same allowance for its caller without a signature; a call from 0x…dEaD returns true at the block. The code appeared at block 25,832,331. At block 26,438,999 initialized() is false, totalSupply() is 0, name() is empty and owner() is 0x4e59b448…956c, a 69-byte contract: the constructor makes its deployer the owner. initialize (lines 60-74) is guarded only by the one-shot flag (InitOnce, line 18); an eth_call from 0x…dEaD succeeds at the block. It sets name, symbol and decimals, makes the caller the owner and mints the whole supply to it, here, at this address. The trading window and cooldown sit on _update and do not touch approve or permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: initialize is open to any caller at the block (an eth_call from 0x…dEaD returns success), so the token can still be started at this address.
- Ruled out: unused implementation: the EIP-1967 implementation slot is empty, the dossier lists no proxy, copy or dependent, and initialize starts the token at this address itself.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount (ECDSA line 142).
- Ruled out: ETH at stake: the address holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
