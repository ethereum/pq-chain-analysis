---
id: fatapepotion-f20aabe2-rotate-signer-before-migrating
format: 2
title: FatApePotion claims stop if the mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the live owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  name: FatApePotion
  code: verified
  code_url: https://etherscan.io/address/0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x630422b3034504b5b0a3b4566c5daa254a0af0cd'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: guard
  source: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  file: FatApePotion.sol
  line: 1381
  has: require(verifyClaim(signer, _msgSender(), _amount, _potionTypes, _sig), 'Invalid proof!');
  says: mint requires a claim signed by the stored signer for the caller
  for:
  - evidence-1
  - what
- id: pauseguard
  source: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  file: FatApePotion.sol
  line: 1380
  has: require(!paused, 'The mint is currently not active!');
  says: mint is gated by the paused flag
  for:
  - what
- id: mintto
  source: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  file: FatApePotion.sol
  line: 1385
  has: _safeMint(_msgSender(), _potionTypes, _amount);
  says: a valid claim mints the tokens to the claiming user
  for:
  - what
  - whose
- id: ecdsa
  source: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  file: FatApePotion.sol
  line: 1431
  has: return recover(ethSignedMessageHash, _sig) == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  file: FatApePotion.sol
  line: 1444
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recovery is a plain ecrecover with no ERC-1271 fallback
  for:
  - evidence-1
- id: rotate
  source: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  file: FatApePotion.sol
  lines:
  - 1407
  - 1409
  has: function setSigner(address _address) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  fn: owner()(address)
  is: '0x630422b3034504B5B0a3B4566c5DaA254a0aF0cD'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x630422b3034504b5b0a3b4566c5daa254a0af0cd'
  is: 4
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: signer
  call: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  fn: signer()(address)
  is: '0xef23DC701b911C0f353091232A0D0389c90e7c40'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xef23dc701b911c0f353091232a0d0389c90e7c40'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: paused
  call: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  fn: paused()(bool)
  is: 'false'
  says: the mint is not paused
  for:
  - what
- id: supply
  call: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  fn: totalSupply()(uint256)
  is: '1660'
  says: 1,660 tokens exist at the block
  for:
  - what
- id: max
  call: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  fn: maxSupply()(uint256)
  is: '2700'
  says: the cap is 2,700
  for:
  - what
- id: supply-then
  call: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  fn: totalSupply()(uint256)
  is: '1660'
  at: 15113924
  says: the supply reached 1,660 at block 15,113,924 (2022-07-10)
  for:
  - what
- id: supply-before
  call: '0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c'
  fn: totalSupply()(uint256)
  is: '1659'
  at: 15113923
  says: the supply was 1,659 one block earlier
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f20aabe2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FatApePotion: free mint accepts only claims plain ecrecover traces to one stored signer, no ERC-1271;
    the live owner can setSigner. Open but dormant since July 2022. Key-rotation notice: INFORMATIONAL (PQ-17),
    from LOW. Refuter agreed; whose (users) backed.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a629ffcc0b8261f22e2d05687da59f093bffa798b1f926db1a5928223c9ae3db"
related: []
---

## What happens

FatApePotion mints free potion NFTs to a caller only with a claim signed by one stored key, via ECDSA. The mint is open (not paused, 1,660 of 2,700 minted), but supply has not grown since July 2022. If the signer's account takes real code, new claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xf20aabe237cc19c88d3aeb6c2a03acea396d1b5c#code) requires a claim that ecrecover maps to the stored signer; the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

mint (lines 1379-1386) requires the mint not paused, then verifyClaim(signer, msgSender, amount, types, sig), which hashes the receiver, amount and potion types under the Ethereum signed-message prefix and compares recover() (a plain ecrecover, line 1444) with the stored signer (line 1431). On success it marks the caller as claimed and mints to the caller. setSigner (line 1407) is onlyOwner and replaces the signer. The owner is an EOA with nonce 4 at the block; the signer is an EOA with no code and nonce 0. Under EIP-8151, if the signer's account takes real code, ecrecover returns nothing, the comparison fails and every new claim reverts; the owner can install a new signer key first. No asset is lost: claims only mint new tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifyClaim compares only the ecrecover result (lines 1427-1432, 1442-1445).
- Ruled out: a direct mint without a signature: mint is the only public function that mints; burnPotion only burns for the villain contract.
- Ruled out: a closed path: paused is false, supply is below maxSupply and the owner is a live EOA, so the signed mint is open, though unused since July 2022 (supply 1,659 at block 15,113,923 and 1,660 from 15,113,924 to the block).
- Ruled out: a gas fault: the recovery is a plain ecrecover with all gas forwarded; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
