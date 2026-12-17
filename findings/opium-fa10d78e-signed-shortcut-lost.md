---
id: opium-fa10d78e-signed-shortcut-lost
format: 2
title: Opium holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed shortcuts, and only by moving its own account to real code; direct
  calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  name: Opium
  code: verified
  code_url: https://etherscan.io/address/0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working by direct call.
evidence_level: source
checks:
- id: code
  code: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  is: contract
  bytes: 10262
  says: the address holds its own contract code (10,262 bytes), not a delegation
  for:
  - notes
- id: permit-fn
  selector: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - notes
- id: delegate-fn
  selector: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: delegate(address)
  says: the runtime code has a direct delegate
  for:
  - notes
- id: permit-body
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 51
  - 69
  has: function permit(
  says: permit builds the EIP-712 digest, recovers the signature and approves the named holder's spender
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the holder's signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 67
  has: require(signer == owner || msg.sender == _operator
  says: the recovered address must equal the holder named in the call, or the caller must be the stored operator
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 141
  has: return (address(0), RecoverError.NoError);
  says: when the precompile recovers nothing, the helper returns address 0 without an error
  for:
  - justification
  - what
- id: delegation-body
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 167
  - 183
  has: function delegateBySig(
  says: delegateBySig recovers the signature and delegates the recovered address's voting power
  for:
  - evidence-2
  - what
- id: delegation-recover
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 176
  - 181
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signature with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: delegation-match
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 182
  - 183
  has: _delegate(signer, delegatee);
  says: the recovered address is the delegator; only the signer's own nonce is checked
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve takes the caller as the owner (line 137) and sets that allowance, without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 162
  has: _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegation, without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: name
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: name()(string)
  is: Opium Mem Coin
  says: the token names itself Opium Mem Coin
  for:
  - notes
- id: symbol
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: symbol()(string)
  is: OPM
  says: the token's symbol is OPM
  for:
  - notes
- id: supply
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: totalSupply()(uint256)
  is: 1500000000000000000000000000
  says: the supply is 1.5 billion OPM (18 decimals) at the block
  for:
  - what
- id: supply-checkpoint
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: 1500000000000000000000000000
  says: the total-supply checkpoint array holds the constructor mint's single entry, which pins the storage layout
  for:
  - notes
- id: operator-slot
  storage: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000007'
  is: '0x0171df5c691506d94afbc547d5c929fb74bf0b5642'
  says: the slot that packs the set one-time flag above the operator's address holds 0x71df5c691506d94afbc547d5c929fb74bf0b5642
  for:
  - what
- id: operator-probe
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  data: '0xb3ab15fb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x71df5c691506d94afbc547d5c929fb74bf0b5642'
  is: ''
  says: 'a setOperator call sent from the address in the operator slot runs (eth_call, nothing written): that address
    is the operator'
  for:
  - what
- id: operator-only
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  data: '0xb3ab15fb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same setOperator call from any other address reverts (Only operator can call this function)
  for:
  - notes
- id: operator-pack
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 25
  - 26
  has: bool private _setted;
  says: the operator address and the one-time flag are declared back to back, so they share one storage slot
  for:
  - notes
- id: set-operator-fn
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 98
  - 102
  has: if (!_setted)
  says: the one-time setter writes only while the flag is clear, so with the flag set the operator can no longer
    change
  for:
  - notes
- id: operator-code
  code: '0x71df5c691506d94afbc547d5c929fb74bf0b5642'
  is: contract
  says: the operator's address holds contract code
  for:
  - notes
- id: opened-slot
  storage: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000011'
  is: 0
  says: 'the trading flag reads 0: the token''s one-shot liquidity function had not run'
  for:
  - notes
- id: ctor-operator
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: contracts/Opium.sol
  line: 22
  has: _operator = msg.sender;
  says: the constructor set the operator to the address that deployed the token
  for:
  - notes
- id: ctor-mint
  source: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  file: contracts/Opium.sol
  line: 23
  has: _mint(msg.sender, 1_500_000_000e18);
  says: the constructor minted the whole supply to that same address
  for:
  - notes
- id: operator-balance
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71df5c691506d94afbc547d5c929fb74bf0b5642'
  is: 0
  says: the operator's address holds no OPM at the block
  for:
  - what
- id: approve-live
  call: '0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve call runs at the block (eth_call, nothing written)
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
- who: r-0xfa10d78e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Opium token (OPM): its four signed paths - permit, transferWithAuthorization, receiveWithAuthorization
    and cancelAuthorization - recover with the kit''s ECDSA helper, which returns the empty address instead of reverting
    when the precompile recovers nothing, so a holder whose account takes real code sees permit revert and delegateBySig
    silently delegate the empty address, while direct approve, delegate and transfers keep working; an EIP-7702
    delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice.
    Live: the constructor minted the whole 1.5B supply to the operator, a one-time setter moved that role once,
    and the operator address held none of it at the block; who holds the supply now is not established (log reads
    out of scope). The card states the token''s trustee branch plainly - permit also succeeds for a call from the
    stored operator with no signature - as a mechanism fact ruled out only as an escape from the loss; the operator
    is a specific launch-kit contract and the card claims nothing about who can reach it. Author and refuter agree;
    as the reader''s correction I completed evidence-1 with the operator clause the card''s own check quotes (the
    refuter''s note), which does not restore any holder''s signed path.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source shows permit and delegateBySig recover only via ECDSA against the named holder with no ERC-1271 path, while approve and delegate act directly; every check re-ran ok at the block."
  claims: "8f006cbccabe6ef2db716c4787521f4bfd7842aa17842b0cfff134e7ffa28e0c"
related: []
---

## What happens

A holder approves a spender by signed permit or direct approve, and delegates by signed delegateBySig or direct delegate. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working. At the block the operator's address held none of the 1.5 billion supply.

## Evidence

- [permit](https://etherscan.io/address/0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18#code) recovers the holder's signature with ECDSA, requires it to equal the holder named, and never asks the holder's account; a call from the stored operator needs no signature.
- [delegateBySig](https://etherscan.io/address/0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18#code) delegates whatever address the signature recovers, checking only the signer's own nonce.
- [delegate](https://etherscan.io/address/0xfa10d78eed5a3863b0039fdcc9ffc418b6c51f18#code) sets the caller's own delegation without a signature, as approve does for the allowance.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 51-69) recovers the holder's signature over the EIP-712 Permit digest (line 66); the recovered address must equal the holder named in the call, or the caller must be the stored operator (line 67), and the holder's allowance is then set (line 69). delegateBySig (ERC20Votes.sol, lines 167-183) recovers the signature (line 176), checks the signer's own nonce (line 182) and delegates the recovered address's votes (line 183). The helper returns address 0, with no error, when the precompile recovers nothing (ECDSA.sol, line 141). Under EIP-8151 the precompile recovers nothing for an account with real code, so that holder's permit reverts at line 67, and that holder's delegateBySig delegates the empty address instead of the holder; an account that only carries an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 136-140) and delegate (lines 160-162) set the caller's own allowance or delegation with no signature. The constructor set the operator to the deploying address and minted the whole supply to it (Opium.sol, lines 22-23); a one-time setter (lines 98-102) then moved the role once, and with its flag set no later call can move it again. At the block the operator is 0x71df5c691506d94afbc547d5c929fb74bf0b5642, a contract that holds no OPM. Storage slot 7 packs the set one-time flag with that operator's address; the trading flag in slot 17 reads 0, so the token's one-shot liquidity function had not run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and neither signed function's source has a code test.
- Ruled out: another signed function: the only recoveries in this address's verified source are the inherited permit and delegateBySig; the token's own functions recover none.
- Ruled out: an operator escape from the loss: permit also succeeds when the caller is the stored operator, without any signature (line 67); that operator at the block is the address in operator-slot (operator-probe).
- Ruled out: a closed path: a direct approve call runs at the block (approve-live), and nothing in the source disables these functions.
- Ruled out: a gas issue beside the notice: both signed functions recover through the ECDSA helper with no fixed gas amount, and the study's tables hold no replay here.
- Ruled out: a PQ-15 recheck: permit and delegateBySig are checked in the call that acts, so no party relies on a signature this contract verifies later.
- Ruled out: copies: the row counts one address on this code, and this card covers this address alone.
- Ruled out: use at the block: the study's tables hold no call in the 90 days before it, and the operator holds none of the supply; the notice stands for whoever holds OPM.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
