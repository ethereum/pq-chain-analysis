---
id: unidaoshareserc721-6aaa453c-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Only delegation by signature is lost for a holder that moves to real code; a direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  name: UniDAOSharesERC721
  code: verified
  code_url: https://etherscan.io/address/0x6aaa453c563560041a756f75a12851fa9373c8b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbf72578bcf6d7951713aaac367ffc2e84637f03b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call delegate directly; their signed delegations stop working.
evidence_level: source
checks:
- id: sig
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 112
  - 119
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's own votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: zero-reverts
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, which recover reverts on
  for:
  - what
- id: twin
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 98
  has: function delegate(address delegatee) public virtual override {
  says: delegate lets the caller delegate its own votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: expiry
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 111
  has: 'require(block.timestamp <= expiry, "Votes: signature expired");'
  says: the only time guard is the expiry the signer puts in the message
  for:
  - what
- id: nonce
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 118
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: the other guard is the signer's own nonce
  for:
  - what
- id: delegate-internal
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 127
  - 133
  has: _delegation[account] = delegatee;
  says: _delegate sets the delegate and moves votes with no pause or owner check
  for:
  - what
- id: units
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: '@openzeppelin/contracts/token/ERC721/extensions/ERC721Votes.sol'
  line: 39
  has: return balanceOf(account);
  says: each NFT held is one vote unit
  for:
  - what
- id: inherits
  source: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  file: contracts/unidao2.sol
  line: 13
  has: contract UniDAOSharesERC721 is ERC721, ERC721URIStorage, EIP712, ERC721Votes, ERC2981, Ownable {
  says: the token inherits the votes and delegation logic
  for:
  - what
- id: no-1271
  bytecode: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  has: 0b135d3f
  absent: true
  says: nor the shifted form some compilers emit for it
  for:
  - evidence-1
  - what
- id: sel-delegate
  selector: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  fn: delegate(address)
  says: the deployed code has delegate
  for:
  - evidence-2
- id: sel-sig
  selector: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - notes
- id: no-upgrade
  selector: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: code
  code: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  is: contract
  says: the contract is deployed at the block
  for:
  - what
- id: supply
  call: '0x6aaa453c563560041a756f75a12851fa9373c8b0'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: 69
  says: 69 vote units (tokens) exist at the block before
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
- who: r-6aaa453c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): UniDAOShares'' delegateBySig checks ECDSA
    only; delegate does the same directly. Live, with 69 vote units at the block. The refuter agreed; the card check
    accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers via ECDSA.recover/ecrecover and reverts on zero (Votes.sol 111-119, ECDSA.sol 152-154); delegate (95-98) is the direct twin; no 1271, no pause; supply 69"
  claims: "03fa2ac295ada793448dd3a7b3098c6532fe6360bb6029a9605bcf81e162bf22"
related: []
---

## What happens

Each token is one vote; a holder delegates by calling delegate or by an ECDSA-signed message. A holder whose account takes real code loses the signed way and keeps the direct call; an EIP-7702 delegation keeps working. At the block 69 tokens carry votes; no pause or phase guards the signed path.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6aaa453c563560041a756f75a12851fa9373c8b0#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the account itself.
- [delegate](https://etherscan.io/address/0x6aaa453c563560041a756f75a12851fa9373c8b0#code) lets a holder delegate the same votes by a direct call.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol 103-120) checks the signer-chosen expiry (111), recovers the EIP-712 Delegation signer with ECDSA.recover (112; ECDSA.sol 152-154 turn a zero recovery into an error that recover reverts on, 170-171), consumes that signer's nonce (118) and calls _delegate(signer, delegatee) (119), which sets the delegate and moves the signer's balance of votes (127-133). Under EIP-8151 a signer with real code recovers to nothing and the call reverts. delegate (95-98) does the same for msg.sender. Each NFT is one vote unit (ERC721Votes.sol 39).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature in the source, and the runtime code has neither 1626ba7e nor 0b135d3f.
- Ruled out: a permit or other signed path: delegateBySig is the only signature recovery in the source.
- Ruled out: a guard the owner controls on the signed path: the path checks only the signer's own expiry and nonce (Votes.sol 111, 118).
- Ruled out: an upgrade path: the code has no upgradeTo.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
