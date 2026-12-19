---
id: contract-e9f5e74f-rotate-signer-before-migrating
format: 2
title: Idle betting contract refuses bets if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  code: bytecode
  code_url: https://etherscan.io/address/0xe9f5e74fe9c4605b2962548246efee23933f6dba#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc085f72aa0d09a9fa6c617a4cff5490ff72c93e2'
value:
  usd: 220
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new secret signer with setSecretSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-place
  selector: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: placeBet(uint256,uint256,uint256,uint256,uint256,bytes32,bytes32)
  says: the contract has the placeBet entry point
  for:
  - evidence-3
  - what
- id: recover
  bytecode: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  has: 600185601b8b8b604051600081526020016040526040518085600019166000191681526020018460ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000865af1158015611369573d6000803e3d6000fd5b5050604051601f190151600454600160a060020a039081169116149050
  says: the code calls precompile 0x01 with v = 27 and all remaining gas, and compares the recovered address with
    storage slot 4
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-msg
  bytecode: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: a failed comparison reverts with 'ECDSA signature is not valid.'
  for:
  - what
- id: slot4
  storage: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  slot: 4
  is: '0x000000000000000000000000fd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  says: slot 4, the address the recovery is compared with, holds 0xfd26...bd9e
  for:
  - evidence-1
  - what
- id: signer
  call: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: secretSigner()(address)
  is: '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  says: the stored secret signer is 0xfd26...bd9e
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-1
- id: signer-nonce
  nonce: '0xfd26c1f188feb41fbe687751ed0d8e468acbbd9e'
  is: 1730
  says: the signer's account has sent 1,730 transactions
  for:
  - notes
- id: sel-setter
  selector: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: setSecretSigner(address)
  says: the contract has setSecretSigner
  for:
  - action
- id: setter-hex
  bytecode: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  has: 5b6004805473ffffffffffffffffffffffffffffffffffffffff1916600160a060020a0392909216919091179055
  says: setSecretSigner's body writes its address argument into storage slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  call: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  data: '0xd702087f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xc085f72aa0d09a9fa6c617a4cff5490ff72c93e2'
  is: 0x
  says: setSecretSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  data: '0xd702087f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: OnlyOwner methods called by non-owner.
  says: setSecretSigner called by anyone else reverts
  for:
  - evidence-2
  - what
- id: owner
  call: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: owner()(address)
  is: '0xc085f72aa0d09a9fa6c617a4cff5490ff72c93e2'
  says: the owner is 0xc085...93e2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xc085f72aa0d09a9fa6c617a4cff5490ff72c93e2'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xc085f72aa0d09a9fa6c617a4cff5490ff72c93e2'
  is: 56
  says: the owner's account has sent 56 transactions
  for:
  - notes
- id: no1271
  bytecode: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 selector
  for:
  - notes
- id: no1271-legacy
  bytecode: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  has: 6320c13b0b
  absent: true
  says: the code never pushes the legacy ERC-1271 selector
  for:
  - notes
- id: ext-ref
  call: '0x387386b4dd4916b27362830a320a1e4afade2576'
  data: '0xb683450a0000000000000000000000001817fd1b869ec87657935b38d2299e552a441413'
  from: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the fixed contract placeBet asks about the player answers when asked by this contract
  for:
  - notes
- id: ext-ref-code
  code: '0x387386b4dd4916b27362830a320a1e4afade2576'
  is: contract
  says: the first fixed contract placeBet calls holds code
  for:
  - notes
- id: ext-jp-code
  code: '0x79eaf046339a0e2c386516ae988500444dbff04e'
  is: contract
  says: the second fixed contract the code calls holds code
  for:
  - notes
- id: locked
  call: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  fn: lockedInBets()(uint256)
  is: '40869565217391304'
  says: 0.0409 ETH is locked for pending bets
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  is: '121957782645781950'
  says: the contract holds about 0.122 ETH
  for:
  - notes
- id: tx-bet
  tx: '0xac4c27488af81f5ac562caadb242e981f6e71e73347b548227503eed001d2bc8'
  to: '0xe9f5e74fe9c4605b2962548246efee23933f6dba'
  ok: true
  says: a placeBet call (selector 0xe5f3e7b5) to this contract at block 6,903,900 succeeded
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9f5e74f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the card presents a live betting service, but no bet has been placed since December 2018
    (542 recoveries, blocks 6,903,900-6,950,668, none after; 0 txs in 90 days); it should state the dormancy, e.g.
    ''Betting contract, idle since 2018, would refuse new bets if its signer''s account takes real code'' (the card
    was edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed on the mechanism (signature compared with slot 4; owner-only setSecretSigner;
    bet path open) and objected that the card read as a live service; the reader rewrote the title and first line
    to state it is idle since its late-2018 bets but restartable. INFORMATIONAL PQ-17 migration notice; candidate
    because judged from bytecode.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet ecrecovers and compares with slot 4, a codeless signer (recover, slot4, signer-eoa); live codeless owner can replace it via setSecretSigner (setter-hex, setter-owner/other)"
  claims: "953ea9e2033ed662f79fa9c4f7d0eb04f009858c63acab9850106b84e995e7d7"
related: []
---

## What happens

Idle since its late-2018 bets, it can still take bets: the owner and signer are live. A bet needs the stored signer's ECDSA signature on its commit. If the signer takes real code, bets fail until the owner sets another; EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xe9f5e74fe9c4605b2962548246efee23933f6dba#code) recovers the commit's signer with ECDSA and compares it with the stored signer, an account without code.
- The [owner](https://etherscan.io/address/0xc085f72aa0d09a9fa6c617a4cff5490ff72c93e2), an account without code, can replace the signer with setSecretSigner; other callers are refused.
- A [bet placed in December 2018](https://etherscan.io/tx/0xac4c27488af81f5ac562caadb242e981f6e71e73347b548227503eed001d2bc8) through this signed path succeeded.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. placeBet (selector 0xe5f3e7b5) hashes the commit data, calls the ecrecover precompile (address 0x01) with v fixed at 27 and all remaining gas, and requires the result to equal storage slot 4, read by secretSigner(); otherwise it reverts with 'ECDSA signature is not valid.'. Slot 4 holds 0xfd26...bd9e, an account without code (nonce 1,730), which is also croupier(). setSecretSigner (0xd702087f) checks the caller against slot 1 (owner(), 0xc085...93e2, an account without code, nonce 56) and writes its argument into slot 4. A simulated call from the owner succeeds and one from another address reverts with 'OnlyOwner methods called by non-owner.'. placeBet also calls two fixed contracts, 0x3873...2576 (0xb683450a, 0x4b82a772, 0x71eff302) and 0x79ea...f04e (0xed78cf4a); both hold code at the block, and the 0x3873 calls answer without reverting when simulated from this address. At the block the contract holds about 0.12 ETH, lockedInBets is 0.0409 ETH and jackpotSize is 0; no transaction called it in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the precompile call takes all remaining gas (GAS before CALL).
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is pushed anywhere in the code, and the scanner counts one recovery site.
- Ruled out: a proxy or an unused implementation: the address is not upgradeable, has no copies, and took real bets on its own.
- Ruled out: a closed path: the owner and the signer are both accounts without code with sent transactions, and the fixed contracts placeBet calls hold code and answer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
