---
id: penguai-7568b733-signed-shortcut-lost
format: 2
title: PENGUAI holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  name: PENGUAI
  code: verified
  code_url: https://etherscan.io/address/0x7568b7339ac7a771b8039ab2da25b6ce52a01690#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  file: PENGUAI.sol
  line: 4731
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  file: PENGUAI.sol
  lines:
  - 4732
  - 4736
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  file: PENGUAI.sol
  lines:
  - 429
  - 431
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: sel-approve
  selector: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - action
  - what
- id: no1271
  selector: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token never asks a signer with code through ERC-1271
  for:
  - what
- id: mint
  source: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  file: PENGUAI.sol
  line: 4764
  has: _mint(recipient, 1000000000 * 10 ** decimals());
  says: the whole supply is minted to a recipient at deployment and held by holders
  for:
  - whose
- id: supply
  call: '0x7568b7339ac7a771b8039ab2da25b6ce52a01690'
  fn: totalSupply()(uint256)
  is: '100000000000'
  says: the supply of 1,000,000,000 tokens with 2 decimals exists at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7568b733, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PENGUAI, OpenZeppelin 5 token: permit checks only an ECDSA signature equal to the owner (lines 4714-4737),
    no ERC-1271, no owner, pause or upgrade; approve is the direct twin (lines 429-431). A holder whose account
    takes real code loses only permit: PQ-19, INFORMATIONAL. Refuter agreed on every part. My correction: the action
    spoke to holders; it now tells the team what to tell holders.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner (PENGUAI.sol:4731); approve sets the caller's allowance directly (429-431); no ERC-1271 selector"
  claims: "9913016a2ad0e5b1a5f63c8f65f9c2d4b1846fcdb8dbf175a2329eb561d15008"
related: []
---

## What happens

The PENGUAI token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The same holder can still call approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x7568b7339ac7a771b8039ab2da25b6ce52a01690#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x7568b7339ac7a771b8039ab2da25b6ce52a01690#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

PENGUAI is an OpenZeppelin 5 ERC20 with ERC20Permit and no owner or admin. permit (lines 4714-4737) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (line 4731), reverts unless it equals owner (line 4732) and then calls _approve (line 4736). ECDSA.tryRecover calls the ecrecover precompile (line 900). Under EIP-8151 the recovery fails for an owner whose account has real code, so permit reverts for that owner. approve (lines 429-433) sets the allowance of msg.sender directly, so the holder keeps the same act by a direct call. The constructor mints the whole supply of 1,000,000,000 tokens (2 decimals) to a recipient; the balances belong to holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none, and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: an owner or upgrade path: the contract has no owner() function and is not a proxy, so nothing changes the permit logic.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the plain ecrecover call, which forwards all gas (line 900).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
