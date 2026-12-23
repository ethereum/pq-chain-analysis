---
id: basedtoken-74f6bbb5-signed-shortcut-lost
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
  address: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  name: BasedToken
  code: verified
  code_url: https://etherscan.io/address/0x74f6bbb5c180c735ea196c190043cd30e5c8fa77#code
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
action: If the token is ever started, tell holders that permit stops once their account takes real code; approve
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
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
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  file: src/utils/BasedERC20.sol
  line: 95
  has: if (signer != owner) revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-set
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  file: src/utils/BasedERC20.sol
  line: 97
  has: _approve(owner, spender, value);
  says: permit then sets the holder's allowance
  for:
  - notes
- id: approve-fn
  selector: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: approve-body
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 135
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: init-false
  call: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  fn: initialized()(bool)
  is: false
  says: initialize has never run at this address
  for:
  - evidence-2
  - what
- id: supply
  call: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - justification
  - what
- id: name
  call: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  fn: name()(string)
  is: ''
  says: the token has no name yet
  for:
  - notes
- id: owner
  call: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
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
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  file: src/SimpleTokens/Flash/SimpleTokenWithStock.sol
  line: 40
  has: constructor() Ownable(msg.sender) {}
  says: the constructor makes its deployer the owner
  for:
  - notes
- id: init-guard
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  file: src/utils/InitOnce.sol
  line: 18
  has: if (_initialized) revert AlreadyInitialized();
  says: the one-shot flag is the only guard on initialize
  for:
  - evidence-2
  - what
- id: init-open
  call: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  data: '0xad2c435c00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: initialize succeeds at the block when called from an arbitrary address
  for:
  - action
  - evidence-2
  - what
- id: init-mints
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  file: src/SimpleTokens/Flash/SimpleTokenWithStock.sol
  lines:
  - 53
  - 54
  has: _mint(_msgSender(), _totalSupply);
  says: initialize makes the caller the owner and mints the whole supply to it
  for:
  - evidence-2
  - whose
- id: no-proxy
  storage: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: ecrecover-gas
  source: '0x74f6bbb5c180c735ea196c190043cd30e5c8fa77'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with no fixed gas amount
  for:
  - notes
- id: dack-no-window
  selector: '0x0a76f770255e8b56cb95c8a63b8e60417267cb1d'
  fn: windowStart()
  absent: true
  says: DACK has no trading window
  for:
  - notes
- id: dack-no-owner
  selector: '0x0a76f770255e8b56cb95c8a63b8e60417267cb1d'
  fn: owner()
  absent: true
  says: DACK has no owner()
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
- who: r-74f6bbb5-c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BasedToken (based.bid), never initialized: permit recovers the named holder with ECDSA only;
    approve stays open and the trading window does not gate it. Dormant: initialized() false, supply 0, owner the
    CREATE2 deployer; initialize is open to anyone (a call from 0x...dEaD succeeds at the block), so the path is
    not closed. Not a proxy implementation. LOW -> INFORMATIONAL PQ-19, liveness. History: the first author removed
    it as an unused master; refuter 1 agreed; refuters 2 and 3 disagreed (a standalone token anyone can start is
    neither an unused implementation nor a retired copy). Redone as a card per feedback.md; its refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: BasedERC20 permit uses ECDSA without ERC-1271; direct approve survives. Pinned checks confirm zero supply and open initialization, supporting the stated dormant status; no duplicate exists."
  claims: "daac8f5cc5e983411a3059444d1b0888208d5357014c5adffcabad69c2aa05da"
related: []
---

## What happens

BasedToken lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. The token was never started: it has no supply, and anyone can still call initialize.

## Evidence

- [permit](https://etherscan.io/address/0x74f6bbb5c180c735ea196c190043cd30e5c8fa77#code) recovers the signer with ECDSA and requires it to be the holder; the code has no ERC-1271 check.
- [initialize](https://etherscan.io/address/0x74f6bbb5c180c735ea196c190043cd30e5c8fa77#code) has only a one-shot flag, still unset: a call from any address succeeds, makes it owner and mints it the supply.

## Reviewer notes

### Mechanism

permit (BasedERC20, lines 78-98) builds the EIP-712 digest, recovers the signer with ECDSA.recover and reverts unless it equals the holder named in the call; then it sets the allowance. The code has no ERC-1271 selector, so an account with real code cannot sign it. approve (ERC20, lines 132-135) sets the same allowance for the caller without a signature. At the block initialized() is false, totalSupply() is 0, name() is empty and owner() is 0x4e59b448…956c, a 69-byte contract: the constructor makes its deployer the owner. initialize (lines 42-55) is guarded only by the one-shot flag (InitOnce, line 18); an eth_call from 0x…dEaD succeeds at the block. It sets name, symbol and decimals, makes the caller the owner and mints the whole supply to it, here, so permit and approve would then serve that token's holders. The recovery is ECDSA.recover calling ecrecover with all remaining gas, so nothing breaks without a holder migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: initialize is open to any caller at the block (an eth_call from 0x…dEaD returns success), so the dormant token can still be started here.
- Ruled out: unused implementation: the EIP-1967 implementation slot is empty, and initialize starts the token at this address itself.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a break without migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA line 142), no fixed gas amount.
- Ruled out: DACK at 0x0a76f770255e8b56cb95c8a63b8e60417267cb1d, from the same launchpad, is not a copy: it has no windowStart() and no owner().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
