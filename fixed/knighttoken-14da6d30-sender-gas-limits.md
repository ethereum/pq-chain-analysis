---
id: knighttoken-14da6d30-sender-gas-limits
format: 2
title: Knight Token permits sent with gas limits set before EIP-8151 can run out of gas
status: candidate
severity: LOW
justification: A real permit left 3,035 gas spare; EIP-8151 adds 3,100 to recover an untouched signer. The sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  name: KnightToken
  code: verified
  code_url: https://etherscan.io/address/0x14da6d30c10ce505a325ed18c8adcb2b2c44627e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell senders of Knight Token permits to re-estimate their gas limits under EIP-8151 before activation.
evidence_level: onchain
checks:
- id: name
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/KnightToken.sol
  line: 12
  has: ERC20("Knight Token", "KAFT")
  says: the token's name is Knight Token, symbol KAFT
  for:
  - what
- id: guards
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 42
  - 53
  has: bytes32 s ) public virtual { if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline);
    }
  says: permit is open to any caller and its first guard is the signature's own deadline
  for:
  - what
- id: nonce-use
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  line: 55
  has: _useNonce(owner)
  says: permit consumes the owner's next nonce
  for:
  - notes
- id: recover
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer once with ECDSA
  for:
  - evidence-1
  - what
- id: owner-match
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 64
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: the recovered signer must be the holder, whose allowance is then set
  for:
  - evidence-1
  - what
- id: ec-plain
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's plain ecrecover with no gas amount in code
  for:
  - evidence-1
  - what
- id: approve
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: a holder can also set the allowance by calling approve itself
  for:
  - notes
- id: ecgas
  bytecode: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  has: 6020604051602081039080840390855afa
  says: the code's only STATICCALL, the ecrecover call, passes GAS, all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-paused
  selector: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: paused()
  absent: true
  says: the code has no paused() flag
  for:
  - what
- id: no-owner
  selector: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: owner()
  absent: true
  says: the code has no owner()
  for:
  - notes
- id: tx
  tx: '0x4a6b611d07ae29dbd221b200018eef8a460bd69719d01980feef2b638a1d3549'
  to: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  ok: true
  says: a real permit sent directly to this address with limit 80,000 used 76,965 and succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  code: '0x87d9500ecadb67d536b8ad5a6728792ca3a59151'
  is: empty
  says: the permit's sender is an account without code, which sets its own gas limit
  for:
  - action
  - justification
- id: signer-code
  code: '0xbb662afb12aea93da1d30562bd623b4079186809'
  is: empty
  at: 26404928
  says: the permit's owner had no code just before the block, so EIP-8151 still recovers it
  for:
  - evidence-2
  - justification
  - what
- id: first-permit
  call: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: nonces(address)(uint256)
  args:
  - '0xbb662afb12aea93da1d30562bd623b4079186809'
  is: 0
  at: 26404928
  says: the owner's permit nonce was 0 just before the block, so this was its first permit here
  for:
  - notes
- id: supply
  call: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the token has supply at the block, so this address is the token in use
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 3,100 gas more for a cold address and 200 more for a warm one
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-14da6d30, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Knight Token: permit recovers the holder''s signature with all remaining gas and has no pause, owner
    or upgrade path. A real permit (0x4a6b611d) used 76,965 of its 80,000 gas; recovering its cold signer costs
    3,100 more under EIP-8151, 65 gas above what was left. PQ-18 LOW, a candidate: the row''s dossier lists no replay,
    so the card rests on the transaction''s gas figures and asks for the replay runs. Fix: senders re-estimate their
    gas limit. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x4a6b611d used 76,965 of 80,000 gas, 3,035 spare against 3,100 more for its cold signer; permit forwards all gas (one STATICCALL with GAS) and has no pause; candidate, replay asked for"
  claims: "47a0444fcdbb768ade45dd9ff14fc4682009b90d729a1c6e76f08fb371bcb173"
related: [knighttoken-14da6d30-signed-shortcut-lost]
---

## What happens

Knight Token's permit recovers a holder's signature with all remaining gas and sets that holder's allowance. It has no pause. A real permit used 76,965 of its 80,000 gas limit. Recovering its untouched signer costs 3,100 more under EIP-8151, which leaves that limit 65 gas short.

## Evidence

- [permit](https://etherscan.io/address/0x14da6d30c10ce505a325ed18c8adcb2b2c44627e#code) recovers the signer with ECDSA, with no gas amount set in code, and sets the holder's allowance.
- [A real permit](https://etherscan.io/tx/0x4a6b611d07ae29dbd221b200018eef8a460bd69719d01980feef2b638a1d3549) succeeded with 3,035 gas to spare, below the 3,100 EIP-8151 adds to recover an untouched signer.

## Reviewer notes

### Mechanism

KnightToken inherits OpenZeppelin's ERC20Permit. permit (ERC20Permit.sol lines 42-65) is open to any caller: it reverts after the deadline (51-53), consumes the owner's nonce (55), recovers the signer through ECDSA.recover (59), which calls Solidity's plain ecrecover (ECDSA.sol line 148), requires signer == owner (60-62) and sets the owner's allowance (64). The runtime code has one STATICCALL, to address 1, and it passes GAS, all remaining gas. Tx 0x4a6b611d...3549 (block 26,404,929) is a direct permit call to this address from 0x87d9500ecadb67d536b8ad5a6728792ca3a59151 (no code), the permit's spender, for owner 0xbb662afb12aea93da1d30562bd623b4079186809 (no code just before that block). Limit 80,000, used 76,965, 3,035 to spare. It was the owner's first permit (nonce 0 before the block), which writes fresh slots, so no refund hides gas consumed. Under EIP-8151 a successful cold recovery costs 3,100 more: 80,065 against the 80,000 limit. No replay is in this row's dossier, so the failure rests on this arithmetic, and the fix on the code forwarding all gas. The sender sets the limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ECDSA.sol line 148 is a plain ecrecover and the only STATICCALL passes GAS (bytecode 90855afa).
- Ruled out: a bundled step that checks the same signer: 0x4a6b611d calls permit on this address directly; its receipt has one log, this address's Approval of the owner to the sender.
- Ruled out: real code at the signer: the owner had no code just before the transaction's block, so only the price changes.
- Ruled out: a warm signer (200 more, not 3,100): the owner is not the sender and the transaction is a legacy one with no access list.
- Ruled out: a closed or dormant path: permit checks only the deadline, the nonce and the signature (lines 51-62); the code has no paused() and no owner(), and the token has supply at the block.
- Ruled out: a replay as evidence: this row's dossier and the study's replay record have no run of this transaction, so none is cited.
- Ruled out: the copy 0x2d346f2cea44097602a5168cf11b0aab93cdbd5b (same source): its row was removed; the transaction was sent here.
- Ruled out: the holders' migration notice (permit stops for a holder whose account takes real code; approve, ERC20.sol line 120, stays) is a separate issue, not folded in here.

### Questions

- No replay of 0x4a6b611d07ae29dbd221b200018eef8a460bd69719d01980feef2b638a1d3549 is in this row's dossier. Please add its today, eip8151 and eip8151_more_gas runs, so the card can show that it fails as sent and passes with more gas, and give the extra gas it used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
