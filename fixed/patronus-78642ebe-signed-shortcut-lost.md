---
id: patronus-78642ebe-signed-shortcut-lost
format: 2
title: Patronus USDT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  name: Patronus
  code: verified
  code_url: https://etherscan.io/address/0x78642ebef19b6416cc0db73b6b1c36d949b40f77#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26bc5cf2269cac024b106856ad37a1439cadd731'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  fn: name()(string)
  is: Patronus USDT
  says: the token is named Patronus USDT
  for:
  - what
- id: supply
  call: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pUSDT is in supply at the block
  for:
  - what
- id: permit-src
  source: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  file: Patronus.sol
  line: 1238
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s)
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  file: Patronus.sol
  line: 1255
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  file: Patronus.sol
  line: 1256
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  file: Patronus.sol
  lines:
  - 728
  - 730
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
- id: mint
  source: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  file: Patronus.sol
  line: 1873
  has: _mint(user, shareAmount);
  says: shares are minted to depositors
  for:
  - what
- id: no-1271
  bytecode: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x78642ebef19b6416cc0db73b6b1c36d949b40f77'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-78642ebe, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Patronus USDT (pUSDT): permit accepts only the owner''s ECDSA signature (no ERC-1271); approve
    stays open. Supply 0, but anyone can mint by deposit once the cauldron has MIM to lend, so dormant, not closed.
    LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "57bdec967c4040c7ae211f2e6b19f5c3ea43b15437e91794684124823b484165"
related: []
---

## What happens

Patronus USDT (pUSDT) is a vault share token whose permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve needs no signature. No pUSDT exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0x78642ebef19b6416cc0db73b6b1c36d949b40f77#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 check exists.
- [approve](https://etherscan.io/address/0x78642ebef19b6416cc0db73b6b1c36d949b40f77#code) sets the caller's own allowance directly, without a signature.

## Reviewer notes

### Mechanism

permit (Patronus.sol, lines 1238-1260) requires block.timestamp <= deadline, hashes the EIP-712 Permit struct with the owner's current nonce, recovers the signer with ECDSA.recover (line 1255; ecrecover at line 1024, which also rejects high s, bad v and a zero result) and requires signer == owner (line 1256), then increments the nonce and approves. There is no pause, role or other modifier on permit. Under EIP-8151 an owner whose account holds real code recovers to nothing, so the require fails; an EIP-7702 delegation still recovers. approve (lines 728-731) sets msg.sender's allowance directly. Shares are minted in executeOperation (line 1873) on deposit and burned on withdraw (line 2029). totalSupply is 0 at the block, so no holder exists today; anyone who deposits later gets shares with permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a proxy or an unused implementation: the tool reads no proxy slots and no DELEGATECALL; this address is the token itself, with name Patronus USDT.
- Ruled out: a rated issue: permit forwards all gas to the recovery through Solidity's ecrecover, and no other party holds a signature that the contract checks later.
- Ruled out: funds at stake: the contract holds 0 ETH, 0 USDT and 0 of the collateral token at the block; the owner (an account with an EIP-7702 delegation, nonce 600) can sweep any token with withdrawERC20.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
