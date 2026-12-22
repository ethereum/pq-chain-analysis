---
id: agenttoken-695a91c3-signed-shortcut-lost
format: 2
title: Latent Space token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and transfers stop for a holder whose account takes real code; direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  name: AgentToken
  code: verified
  code_url: https://etherscan.io/address/0x695a91c305f6b82304a13e7bb42fa1f23dc5e015#code
  copies: 4
  family: c3d1a5cd3dfffa2e2d432094e23bad64
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and transfer directly once their accounts take real code, and to settle pending
  signed transfers first.
evidence_level: source
checks:
- id: permit
  source: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  file: contracts/LatentSpace.sol
  line: 305
  has: require(_recover(structHash, v, r, s) == owner, "INVALID_SIGNER");
  says: permit sets an allowance only when the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  file: contracts/LatentSpace.sol
  line: 330
  has: require(_recover(structHash, v, r, s) == from, "3009_INVALID_SIG");
  says: transferWithAuthorization moves tokens only when the recovered address is the sender
  for:
  - action
  - evidence-1
  - what
- id: recv
  source: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  file: contracts/LatentSpace.sol
  line: 352
  has: require(_recover(structHash, v, r, s) == from, "3009_INVALID_SIG");
  says: receiveWithAuthorization checks the same way
  for:
  - evidence-1
- id: recover
  source: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  file: contracts/LatentSpace.sol
  lines:
  - 402
  - 407
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover only, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  file: contracts/LatentSpace.sol
  line: 164
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: transfer
  source: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  file: contracts/LatentSpace.sol
  line: 189
  has: _transfer(msg.sender, to, amount);
  says: transfer moves the caller's tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  fn: totalSupply()(uint256)
  is: '21000000000000000000000'
  says: the supply is 21,000 tokens
  for:
  - whose
- id: circ
  call: '0x695a91c305f6b82304a13e7bb42fa1f23dc5e015'
  fn: circulatingSupply()(uint256)
  is: '21000000000000000000000'
  says: the treasury holds none of the supply; holders hold it all
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-695a91c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AgentToken, Latent Space LTNT (verified, no owner or proxy): permit, transferWithAuthorization,
    receiveWithAuthorization and cancelAuthorization check ecrecover only, no ERC-1271; direct approve and transfer
    stay open. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and EIP-3009 paths (LatentSpace.sol:305,330,352,361) need _recover==holder, ecrecover only (402-407); approve (164) and transfer (189) remain; no other card for this address"
  claims: "ebb9989e9e00fadbf14064b6f7ee815b60972f2ef759f56a36d84bc28e0fedfe"
related: []
---

## What happens

This token lets a holder approve a spender or move tokens with an ECDSA signature that anyone can submit. A holder whose account takes real code can no longer sign these; an EIP-7702 delegation keeps working, and direct approve and transfer calls still work.

## Evidence

- [permit and the signed transfers](https://etherscan.io/address/0x695a91c305f6b82304a13e7bb42fa1f23dc5e015#code) accept only an ECDSA signature whose recovered address is the holder.
- [approve and transfer](https://etherscan.io/address/0x695a91c305f6b82304a13e7bb42fa1f23dc5e015#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

permit (line 305), transferWithAuthorization (line 330), receiveWithAuthorization (line 352) and cancelAuthorization (line 361) all require that _recover returns the named holder. _recover (lines 402-407) hashes the EIP-712 digest and calls ecrecover, reverting on address zero; there is no ERC-1271 or code-size branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so these calls revert for such a holder. approve (line 164) and transfer (line 189) act for msg.sender, and transferFrom spends an allowance set by approve, so the same acts stay open by direct calls. At the block the treasury (the deployer) holds none of the 21,000 LTNT supply: circulatingSupply equals totalSupply.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: _recover has none (lines 402-407).
- Ruled out: an owner or setter that could change the signature check: the contract has no owner functions and no proxy (the tool read no proxy).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call with all gas.
- Ruled out: use: the dossier lists no calls in the 90 days to the block; three more addresses run the same code and are rows of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
