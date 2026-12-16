---
id: utrump-9c5c79f2-signed-shortcut-lost
format: 2
title: MURR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  name: UTrump
  code: verified
  code_url: https://etherscan.io/address/0x9c5c79f21d759381805f5c144071b1c65b9fcd4b#code
  copies: 2
  family: 57bcfdd0121a267e02dbac708a32cc3c
  upgradeable: 'no'
  admin: '0x852609f91c659f05e23165e25b0f14b68f67b716'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: name()(string)
  is: MURR
  says: the token's name is MURR
  for:
  - what
- id: symbol
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: symbol()(string)
  is: MURR
  says: the token's symbol is MURR
  for:
  - what
- id: supply
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: the token has a supply of 10,000 MURR at the block
  for:
  - what
- id: owner
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: owner()(address)
  is: '0x852609F91C659f05e23165E25b0F14b68f67b716'
  says: the owner at the block is 0x852609F91C659f05e23165E25b0F14b68f67b716
  for:
  - what
- id: owner-balance
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x852609F91C659f05e23165E25b0F14b68f67b716'
  is: 10000000000000000000000
  says: the owner holds the whole 10,000 MURR supply at the block
  for:
  - what
- id: owner-code
  code: '0x852609f91c659f05e23165e25b0f14b68f67b716'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x852609f91c659f05e23165e25b0f14b68f67b716'
  is: 110
  says: the owner has sent 110 transactions by the block
  for:
  - what
- id: started
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: isStarted()(bool)
  is: false
  says: the token's pool is not started at the block
  for:
  - what
- id: pool
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: pool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the pool address is unset at the block
  for:
  - what
- id: impl-slot
  storage: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - notes
- id: no-delegate-by-sig
  selector: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the runtime code has no delegateBySig selector
  for:
  - notes
- id: permit-fn
  selector: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: permit rejects a signature past its deadline
  for:
  - notes
- id: recover
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce-use
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 459
  has: sstore(nonceSlot, add(nonceValue, t))
  says: permit consumes the holder's nonce in the same call
  for:
  - notes
- id: permit-act
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: a valid permit stores the allowance
  for:
  - what
- id: approve-body
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is defined here
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 202
  - 203
  has: mstore(0x00, caller())
  says: approve stores an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: contract-head
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: project/contracts/token/UTrump.sol
  line: 24
  has: contract UTrump is Upeg, ERC20, Ownable, IStartableToken {
  says: the contract inherits Solady ERC20
  for:
  - notes
- id: set-hook
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: project/contracts/token/UTrump.sol
  line: 79
  has: function setHook(address newHook) external onlyOwner { hook = newHook; }
  says: the owner can set the hook
  for:
  - notes
- id: start
  source: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  file: project/contracts/token/UTrump.sol
  line: 63
  has: function start(address newPool) external onlyHook {
  says: the hook can start the pool
  for:
  - notes
- id: permit-valid
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 99999999999
  - 27
  - '0xa58e401d78f5d3af013e9b4fcd27c4b292e2925e0e23278b75f2decdce7a8c60'
  - '0x5d85fe3d2de47ad10727eed0a3e02a1ff52bc2eb08e17e7abb73f912d78f795d'
  is: []
  says: a valid permit for a fresh key passes at the block
  for:
  - evidence-3
  - what
- id: permit-bad
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - 1001
  - 99999999999
  - 27
  - '0xa58e401d78f5d3af013e9b4fcd27c4b292e2925e0e23278b75f2decdce7a8c60'
  - '0x5d85fe3d2de47ad10727eed0a3e02a1ff52bc2eb08e17e7abb73f912d78f795d'
  reverts_with: '0xddafbaef'
  says: a changed value reverts with InvalidPermit
  for:
  - evidence-3
- id: stub-bad
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - 1001
  - 99999999999
  - 27
  - '0xa58e401d78f5d3af013e9b4fcd27c4b292e2925e0e23278b75f2decdce7a8c60'
  - '0x5d85fe3d2de47ad10727eed0a3e02a1ff52bc2eb08e17e7abb73f912d78f795d'
  reverts_with: '0xddafbaef'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: ERC-1271 code at the holder does not rescue a changed permit value
  for:
  - evidence-1
  - evidence-3
  - what
- id: approve-call
  call: '0x9c5c79f21d759381805f5c144071b1c65b9fcd4b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: a direct approve call from a holder succeeds at the block
  for:
  - action
  - evidence-2
  - justification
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
- who: r-9c5c79f2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address runs a MURR token (name MURR, totalSupply 10,000e18, owner 0x8526...b716 a live
    EOA holding the whole supply); pool is zero and isStarted false, so the card states the dormancy. permit forwards
    all gas to ecrecover (ERC20.sol line 448) and requires the result to equal the owner argument (line 454) with
    no ERC-1271 path; a valid fresh-key permit succeeds and a changed value reverts InvalidPermit. direct approve
    sets the caller''s own allowance. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The
    fix is a notice: use approve directly once the account takes real code. Corrections to the author''s draft:
    none; the refuter agreed without objection. The code copy 0xE4323AfEC9F180F861eD61c21d5050455F838ee8 is a separate
    token, not this address''s state.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: permit forwards all gas to ecrecover and matches the holder with no ERC-1271 path, approve acts directly, pool unset and isStarted false, owner holds all 10,000 MURR."
  claims: "6cf5de2981ee80bf783c40bbe875f2fb3afaa26b59f4d8d94810ad64b99f7875"
related: []
---

## What happens

The MURR token's pool is unset and it is not started. Its live owner holds all 10,000 MURR, and a holder sets an allowance with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9c5c79f21d759381805f5c144071b1c65b9fcd4b#code) calls the ecrecover precompile with all gas and reverts unless the result equals the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x9c5c79f21d759381805f5c144071b1c65b9fcd4b#code) sets the caller's own allowance without a signature; a direct approve call succeeds at the block.
- [permit](https://etherscan.io/address/0x9c5c79f21d759381805f5c144071b1c65b9fcd4b#code) passes for a fresh key at the block and reverts with InvalidPermit for a changed value, even with ERC-1271 code at the holder.

## Reviewer notes

### Mechanism

UTrump inherits Solady ERC20 (UTrump.sol line 24). permit (npm/solady@0.1.26/src/tokens/ERC20.sol lines 389-468) checks the deadline (line 415), builds the EIP-712 digest over owner, spender, value, nonce and deadline, and calls the ecrecover precompile at address 1 with all gas (staticcall(gas(), 1, ...), line 448). It requires the returned address to equal the owner argument (line 454), else reverts InvalidPermit, then stores the nonce (line 459) and allowance (line 463). There is no ERC-1271 call or code-size test. approve (line 186) stores the caller's own allowance (lines 202-203) with no signature. State at the block: name and symbol are MURR; totalSupply is 10,000 MURR, all held by owner 0x852609f91c659f05e23165e25b0f14b68f67b716, an account with no code, 110 transactions sent; pool is unset (isStarted false), no Upeg exists, and the owner can set a hook and start it. A fresh-key permit succeeds at the block and a changed value reverts InvalidPermit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with real code: neither isValidSignature selector is in the code; permit only compares the precompile result with owner (line 454), and a stub answering ERC-1271 at the holder still reverts InvalidPermit for a changed value.
- Ruled out: another signed function: the only ecrecover call in the verified source is permit; Upeg.sol and UTrump.sol hold no signature check and the code has no delegateBySig selector.
- Ruled out: a rated issue: permit uses the signature in the same call, consumes the nonce (line 459) and calls the precompile with all gas (line 448); no fixed gas or later re-check, and the dossier has no replay here.
- Ruled out: an unused implementation or proxy: the EIP-1967 implementation slot is empty, the code has no upgradeTo selector, and this address is the token itself with a 10,000 MURR supply; the study's runs table records no proxy, clone or EIP-7702 account running this code (copies 2, both direct deployments by one deployer).
- Ruled out: a retired copy: the owner has no code, has sent 110 transactions and holds the whole supply; the one other direct deployment of this bytecode by the same deployer, 0xE4323AfEC9F180F861eD61c21d5050455F838ee8, is a separate MURR token with its own storage (ownership renounced, pool unset, no Upeg minted), not a runner of this state.
- Ruled out: a closed path: the pool is unset and isStarted() is false, but the ERC-20 token is live: a fresh-key permit and a direct approve succeed at the block, and the owner can set a hook and start it.
- Ruled out: holdings: 0 ETH and no priced tokens at this address; value.usd is 0. No unpriced-token list was available, so the card claims none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
