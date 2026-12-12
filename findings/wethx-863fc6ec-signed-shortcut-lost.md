---
id: wethx-863fc6ec-signed-shortcut-lost
format: 2
title: WETH.X permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  name: WETHX
  code: verified
  code_url: https://etherscan.io/address/0x863fc6ecb97b7304f577ebbf8fb683dd87db3161#code
  copies: 2
  family: 522da36939b62110338e1875cf021717
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  file: WETHX.sol
  lines:
  - 583
  - 584
  has: 'require(signer != address(0) && signer == owner, "WETH: invalid permit");'
  says: 'permit recovers the signer with ecrecover and reverts with ''WETH: invalid permit'' unless it is the nonzero
    owner named in the call'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  file: WETHX.sol
  lines:
  - 532
  - 538
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  file: WETHX.sol
  lines:
  - 372
  - 377
  has: balanceOf[msg.sender] += msg.value;
  says: deposit credits the caller with the ETH it sends, once checkIsNativeEther passes
  for:
  - what
- id: native
  call: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  fn: checkIsNativeEther()(bool)
  is: 'true'
  says: the native-ether guard on deposit passes on this chain
  for:
  - what
- id: name
  call: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  fn: name()(string)
  is: Wrapped Ether X
  says: the token is named Wrapped Ether X
  for:
  - what
- id: symbol
  call: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  fn: symbol()(string)
  is: WETH.X
  says: its symbol is WETH.X
  for:
  - what
- id: supply
  call: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply is zero
  for:
  - what
- id: supply-src
  source: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  file: WETHX.sol
  lines:
  - 348
  - 350
  has: return address(this).balance + flashMinted + daoMinted;
  says: the supply is the ETH held plus flash-minted and DAO-minted tokens
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: dao
  call: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  fn: daoAddress()(address)
  is: '0xb073e04d7632bbeccA77529198e09f39ca1B0577'
  says: the DAO address is 0xb073...0577
  for:
  - notes
- id: dao-code
  code: '0xb073e04d7632bbecca77529198e09f39ca1b0577'
  is: empty
  says: the DAO address has no code
  for:
  - notes
- id: dao-nonce-before
  nonce: '0xb073e04d7632bbecca77529198e09f39ca1b0577'
  is: 3
  at: 18509772
  says: the DAO address had sent 3 transactions by block 18,509,772
  for:
  - notes
- id: dao-nonce-at
  nonce: '0xb073e04d7632bbecca77529198e09f39ca1b0577'
  is: 4
  at: 18509773
  says: its fourth transaction is at block 18,509,773
  for:
  - notes
- id: dao-nonce-now
  nonce: '0xb073e04d7632bbecca77529198e09f39ca1b0577'
  is: 4
  says: it has sent no transaction since block 18,509,773
  for:
  - notes
- id: created
  code: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  is: empty
  at: 18509309
  says: no code at the address at block 18,509,309
  for:
  - notes
- id: created-at
  code: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  is: contract
  at: 18509310
  says: the contract exists from block 18,509,310
  for:
  - notes
- id: create-tx
  tx: '0x5a986b721763024cbddbaa6d25abffa0a42812a2ae7b344dc8d45cf5a0ea68d7'
  ok: true
  says: the transaction that created the contract, sent by the DAO address at block 18,509,310, succeeded
  for:
  - notes
- id: mint-src
  source: '0x863fc6ecb97b7304f577ebbf8fb683dd87db3161'
  file: WETHX.sol
  lines:
  - 709
  - 713
  has: function mint(address to, uint256 amount) public onlyDAO {
  says: only the DAO address can mint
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
- who: r-863fc6ec, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WETHX (WETH.X): permit checks only the ECDSA signer against the named owner (lines 583-584),
    so a holder with code gets ''WETH: invalid permit''; approve stays open; no ERC-1271. Live, but supply 0 and
    0 ETH held; deposits remain open. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: WETHX.sol confirms live ECDSA-only permit beside direct approve; pinned checks establish zero supply and open deposits, matching PQ-19, with no duplicate."
  claims: "b6b173bcfa55d81ffb3184c177af99a72d0734aa01e2e89d60812e63d7c5eeff"
related: []
---

## What happens

WETHX wraps ETH into WETH.X tokens that holders can approve by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit, which then reverts as an invalid permit; approve keeps working. At the block no WETH.X exists.

## Evidence

- [permit](https://etherscan.io/address/0x863fc6ecb97b7304f577ebbf8fb683dd87db3161#code) sets an allowance only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 562-589) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires a nonzero result equal to owner (line 584, 'WETH: invalid permit') before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so that require reverts; an EIP-7702 delegation still recovers. approve (lines 532-538) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. There is no ERC-1271 branch. permit has no guard beyond the deadline and the signature, so the signed path is live. totalSupply (lines 348-350) is the ETH held plus DAO-minted and flash-minted tokens, and every balance comes from one of those; at the block all three are zero, so no account holds WETH.X. deposit is open to anyone on mainnet (checkIsNativeEther is true), so a new deposit gives a holder something permit can approve again. The DAO address, which alone can mint, is an account without real code whose last transaction is at block 18,509,773.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 562-589).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: deposit is open to anyone and checkIsNativeEther is true on mainnet, so deposits can create holders again.
- Ruled out: a proxy or template: the scaffold read no proxy slots, the constructor sets the domain separator and DAO address, and the contract was created directly at block 18,509,310.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
