---
id: erc20token-3741aa72-signed-shortcut-lost
format: 2
title: TNT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  name: ERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x3741aa7288b2bfbbae69c96824d746765351fdad#code
  copies: 10
  family: c035afa2d485a4d1ee1244e69a984c43
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  fn: symbol()(string)
  is: TNT
  says: the token's symbol is TNT
  for:
  - what
- id: supply
  call: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at this address at the block
  for:
  - what
- id: mint
  source: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  file: contracts/ERC20Token.sol
  lines:
  - 29
  - 31
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE)
  says: an account with the minter role can mint tokens
  for:
  - what
- id: permit-body
  source: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the holder before setting the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: minter-role
  call: '0x3741aa7288b2bfbbae69c96824d746765351fdad'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd87fff92728792f6dffa5a915bd4f7be1a5bb45e'
  is: true
  says: 0xd87f...b45e holds the minter role at the block
  for:
  - what
- id: minter-code
  code: '0xd87fff92728792f6dffa5a915bd4f7be1a5bb45e'
  is: contract
  says: the minter is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3741aa72, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TNT token (OZ ERC20Permit): permit is ECDSA only, direct approve remains; PQ-19 INFORMATIONAL.
    Correction by the reader: the author''s open question on the roles is answered with checks (the minter role
    is held by the contract 0xd87f...b45e, supply 0 at the block), so the path is dormant, not closed; the question
    is removed. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified OZ ERC20Permit: recover must equal the holder, no 1271 selectors; approve is direct. Supply 0 with a contract holding MINTER_ROLE, stated as dormant. PQ-19 INFORMATIONAL fits."
  claims: "62eb86edf14cd8f2729bea5edaebdc2bf9cc7162cdaa53007c9d01db2e201e25"
related: []
---

## What happens

The TNT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No TNT exists at this block, but the contract that holds the minter role can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x3741aa7288b2bfbbae69c96824d746765351fdad#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3741aa7288b2bfbbae69c96824d746765351fdad#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 49-68) builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 64) and requires it to equal the holder (line 65) before setting the allowance. approve (ERC20, lines 136-140) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. totalSupply is 0 at the block (also 0 at blocks 22,000,000 to 26,000,000 sampled), so no holder exists today; mint (ERC20Token.sol line 29) lets a MINTER_ROLE holder create tokens. The minter role is held by the contract 0xd87f...b45e, so the path is dormant, not closed. Answered by the reader after the author left it as a question.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the runtime code and permit has no such branch.
- Ruled out: another signed function: permit's ECDSA.recover is the only recovery in the verified sources.
- Ruled out: a gas amount fixed in code: ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs; nothing breaks without a holder migrating.
- Ruled out: a proxy or implementation-only address: no EIP-1967 proxy, the code is a standalone token with its own state (name and symbol read here).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
