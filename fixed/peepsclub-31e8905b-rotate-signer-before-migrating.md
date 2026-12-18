---
id: peepsclub-31e8905b-rotate-signer-before-migrating
format: 2
title: Peeps Club's mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  name: PeepsClub
  code: verified
  code_url: https://etherscan.io/address/0x31e8905bf7675f5171fa9b6d9a50cb892612fa48#code
  copies: 2
  family: 9c4f9c7949e90698d0f23780296f513f
  upgradeable: 'no'
  admin: '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: mint
  source: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  file: contracts/PeepsClub.sol
  line: 54
  has: signed(abi.encodePacked(msg.sender, nonce, uri), signature)
  says: passportMint requires a signature over the caller, nonce and metadata
  for:
  - evidence-1
  - what
- id: burn
  source: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  file: contracts/PeepsClub.sol
  line: 55
  has: passportAddr.burn(msg.sender, 1);
  says: a mint burns one passport from the caller
  for:
  - what
- id: server
  source: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  file: contracts/PeepsClub.sol
  line: 47
  has: A signed validation from the server.
  says: the signature comes from the team's server
  for:
  - action
  - what
- id: modifier
  source: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  file: contracts/Signable.sol
  line: 23
  has: 'require(_verify(data, signature, signer), "PeepsPassport: Signature not valid");'
  says: the signed modifier reverts unless the signature recovers to the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  file: contracts/Signable.sol
  line: 46
  has: return keccak256(data).toEthSignedMessageHash().recover(signature) == account;
  says: the signature is checked with ECDSA recover only
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  file: contracts/Signable.sol
  lines:
  - 31
  - 33
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  fn: signer()(address)
  args: []
  is: '0x94f3cac88e23a9a816c39bd48f588e0423838238'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x94f3cac88e23a9a816c39bd48f588e0423838238'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  fn: owner()(address)
  args: []
  is: '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
  says: the owner who can call setSigner
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
  min: 42
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: passport-burn
  call: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  fn: burn(address,uint32)()
  args:
  - '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
  - 1
  from: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  reverts_with: 'ERC1155Single: burn amount exceeds balance'
  says: the passport accepts a burn called by this contract; it fails here only on the balance
  for:
  - notes
- id: passport-other
  call: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  fn: burn(address,uint32)()
  args:
  - '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
  - 1
  reverts_with: 'PeepsPassport: Not called by Peeps Club'
  says: other callers are refused, so the passport names this contract as its burner
  for:
  - notes
- id: passport
  call: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  fn: passportAddr()(address)
  args: []
  is: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  says: the passport contract the mint burns from
  for:
  - notes
- id: supply
  call: '0x31e8905bf7675f5171fa9b6d9a50cb892612fa48'
  fn: totalSupply()(uint256)
  args: []
  is: '1'
  says: one Peep has been minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-31e8905b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: PeepsClub passportMint checks one stored server signer; owner can
    setSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "7527754f3811e27cfef02280c52bdd15e546dfd57849e5d04d0819377840eb88"
related: []
---

## What happens

Peeps Club mints a Peep for a passport holder only with a server signature that it recovers with ECDSA and compares with one stored signer key. If that key's account takes real code, passport mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [passportMint](https://etherscan.io/address/0x31e8905bf7675f5171fa9b6d9a50cb892612fa48#code) requires a signature that ECDSA recovers to the stored signer; the owner replaces it with setSigner.

## Reviewer notes

### Mechanism

passportMint (PeepsClub.sol line 54) runs the useNonce and signed modifiers, then burns one passport from the caller through passportAddr and mints the next Peep. The signed modifier (Signable.sol line 23) requires _verify, which hashes the data as an Ethereum signed message and compares ECDSA recover with the stored signer (line 46). setSigner (lines 31-33) is onlyOwner. At the block the signer is 0x94f3cac88e23a9a816c39bd48f588e0423838238, an account with no code and nonce 0 (signs off-chain, presumed live); the owner is 0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c, an account with no code that has sent 42 transactions. The passport contract 0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e accepts a burn called by this contract (a call from it fails only on the burn amount, while a call from another address fails with 'Not called by Peeps Club'), so the mint path is open at the block. totalSupply is 1: one Peep has been minted.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verify uses only ECDSA recover (Signable.sol line 46); no isValidSignature appears in the source.
- Ruled out: a path closed for good: passportAddr is set and the passport accepts burns from this contract at the block (call from this address reverts on balance, not on caller); the owner is live and can change passportAddr and the signer.
- Ruled out: a rated issue under EIP-8151 alone: the recovery goes through the ECDSA library with all gas forwarded, no fixed gas amount; no signature that another party holds and acted on is checked later (each signature is used once at mint, with a per-account nonce).
- Ruled out: an owner withdraw path holding funds: the contract holds 0 ETH and no priced tokens at the block; withdraw (Payable.sol) is onlyOwner and does not use the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
