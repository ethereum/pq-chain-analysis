---
id: pixierealmtoken-66540d75-signed-shortcut-lost
format: 2
title: PixieRealmToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  name: PixieRealmToken
  code: verified
  code_url: https://etherscan.io/address/0x66540d75c5657af5b6a250024cf40c7e532d39b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e97f6187d6d6c96a0065706d42c13465a7c0814'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: contract-name
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 1455
  has: contract PixieRealmToken is ERC404 {
  says: the deployed contract is PixieRealmToken, an ERC404 token
  for:
  - what
- id: mint
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 1464
  has: _mintERC20(msg.sender, maxTotalSupplyERC721_ * units);
  says: the constructor mints the supply at this address, so it is not a proxy implementation
  for:
  - notes
- id: permit-body
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 630
  has: function permit(
  says: permit is defined here
  for:
  - notes
- id: guard-deadline
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 639
  has: if (deadline_ < block.timestamp) {
  says: permit's first condition is the signed deadline, an argument
  for:
  - what
- id: guard-id
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 643
  has: if (_isValidTokenId(value_)) {
  says: permit refuses NFT ids, an argument check
  for:
  - what
- id: guard-spender
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 647
  has: if (spender_ == address(0)) {
  says: permit refuses a zero spender, an argument check; no state guard follows before the recovery
  for:
  - what
- id: recover
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 652
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 676
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: the recovered address must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 680
  has: allowance[recoveredAddress][spender_] = value_;
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
- id: approve-body
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 464
  has: return erc20Approve(spender_, valueOrId_);
  says: approve with an ERC-20 value calls erc20Approve
  for:
  - action
  - evidence-2
  - justification
- id: erc20approve-body
  source: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  file: contracts/standard/Contract.sol
  line: 495
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  is: contract
  says: the token's code is at the address at the block
  for:
  - what
- id: permit-fn
  selector: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x66540d75c5657af5b6a250024cf40c7e532d39b0'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: the token has a supply at this address
  for:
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
- who: r-66540d75, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): PixieRealmToken''s permit checks ECDSA
    only; approve and erc20Approve stay open. Live. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Contract.sol:630-684) checks only arguments, ecrecovers (652), requires owner_ (676), no 1271 selector; approve->erc20Approve (464,495) sets own allowance unsigned"
  claims: "d66c699cbbe22852eeafe768b0340c061c20368464bc50fa6e1274af9b79f588"
related: []
---

## What happens

The PixieRealmToken token at this address lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; permit reads no pause or owner flag. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x66540d75c5657af5b6a250024cf40c7e532d39b0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x66540d75c5657af5b6a250024cf40c7e532d39b0#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/standard/Contract.sol, lines 630-684) checks only its arguments (deadline line 639, a non-NFT value line 643, a non-zero spender line 647), recovers the signer with ecrecover (line 652) over the EIP-712 Permit digest, requires it to equal owner_ (line 676) and sets allowance[owner_][spender_] (line 680). No pause, phase, owner flag or cap is read on the way, so the path is live while the code is at the address. approve (line 457) calls erc20Approve (line 464) for a non-NFT value, which sets allowance[msg.sender][spender_] (line 495) with no signature. No isValidSignature call exists, so an account with real code is never asked; under EIP-8151 its recovery returns nothing and permit reverts. A delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 630-684).
- Ruled out: another signed function: permit (line 652) is the only ecrecover in the source; no ECDSA library or SignatureChecker.
- Ruled out: a dormant or closed path: permit reads no state guard besides the per-holder nonce, which only orders signatures; the owner's functions do not touch permit or allowances.
- Ruled out: an implementation used only through proxies: the constructor mints the supply at this address (line 1464) and totalSupply() is above zero here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
