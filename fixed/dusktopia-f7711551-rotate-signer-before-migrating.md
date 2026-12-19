---
id: dusktopia-f7711551-rotate-signer-before-migrating
format: 2
title: Dusktopia mints stop if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  name: Dusktopia
  label: 'Dusktopia: DUSK Token'
  code: verified
  code_url: https://etherscan.io/address/0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x79672b19043bc95d0d788a13c84bce536a3b9c7f'
value:
  usd: 445
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  file: src/Dusktopia.sol
  lines:
  - 202
  - 205
  has: return _signer == keccak256(abi.encodePacked(
  says: _verifySignature compares the stored signer with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: public
  source: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  file: src/Dusktopia.sol
  line: 107
  has: if (!_verifySignature(signature, 'PUBLIC')) revert InvalidSignature();
  says: the public mint requires the signer's signature
  for:
  - what
- id: setter
  source: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  file: src/Dusktopia.sol
  lines:
  - 136
  - 137
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  fn: owner()(address)
  is: '0x79672b19043bc95d0d788a13c84bce536a3b9c7f'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x79672b19043bc95d0d788a13c84bce536a3b9c7f'
  is: 28
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: signer
  call: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  fn: signer()(address)
  is: '0x54815fa59722a5438563275803a1b6395981fc4e'
  says: the signer key the mints check
  for:
  - what
- id: signercode
  code: '0x54815fa59722a5438563275803a1b6395981fc4e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: state
  call: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  fn: saleState()(uint8)
  is: '4'
  says: the sale state is PUBLIC
  for:
  - what
- id: supply
  call: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  fn: totalSupply()(uint256)
  is: '660'
  says: 660 tokens are minted
  for:
  - what
- id: splitter
  source: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  file: src/Dusktopia.sol
  line: 22
  has: contract Dusktopia is IDusktopia, Ownable, ERC721AQueryable, PaymentSplitter {
  says: the contract's ETH is split among its payees
  for:
  - whose
- id: release
  source: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  file: lib/openzeppelin-contracts/contracts/finance/PaymentSplitter.sol
  line: 145
  has: function release(address payable account) public virtual {
  says: payees withdraw their share by a direct call
  for:
  - whose
- id: payee0
  call: '0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9'
  fn: payee(uint256)(address)
  args:
  - 0
  is: '0x79672b19043bc95d0d788a13c84bce536a3b9c7f'
  says: the owner is the first payee of the sale revenue
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7711551, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dusktopia: all four sale mints check one stored ECDSA signer; the live owner replaces it with
    setSigner. PQ-17, INFORMATIONAL (re-rated from LOW); 0.247 ETH split among payees, the operator''s. Refuter
    agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint (Dusktopia.sol:107) needs _verifySignature against stored _signer (202-205); setSigner onlyOwner (136-137), owner live (nonce 28); saleState 4, supply 660 on node"
  claims: "3aa5ce8840666aa4754ccacf07f2daaed641689e58e9e16d26d811d1988ba641"
related: []
---

## What happens

Dusktopia's NFT sale mints only to buyers who show a signature from one stored signer key, recovered with ECDSA. The public sale is open at the block, with 660 tokens minted. If the signer's account takes real code, every signed mint fails; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9#code) compares the address recovered from the buyer's signature with the stored signer.
- [setSigner](https://etherscan.io/address/0xf77115514a15687e69ed75f5c9d3ea2ea8b6aea9#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

governorMint, dusklistMint, reserveMint and publicMint (Dusktopia.sol lines 58-112) each require the sale state of their phase and then _verifySignature (lines 198-206), which hashes msg.sender and the phase name as an Ethereum signed message, recovers it with OpenZeppelin ECDSA.recover (ecrecover) and compares the result with _signer. At block 26,438,999 saleState is 4 (PUBLIC), totalSupply is 660 of PUBLIC_SUPPLY 5,500, and signer() is 0x54815fa59722a5438563275803a1b6395981fc4e, an account with no code and nonce 0 (presumed live). Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so the comparison fails and every signed mint reverts with InvalidSignature. setSigner (lines 136-138) is onlyOwner; owner() is 0x79672b19043bc95d0d788a13c84bce536a3b9c7f, an account with no code and nonce 28, so the owner can install a new signer key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature (lines 198-206) has none.
- Ruled out: a mint without a signature for buyers: only teamMint (lines 116-119), which is onlyOwner, mints without one.
- Ruled out: a fixed gas amount: the recovery uses the Solidity ecrecover builtin through OpenZeppelin ECDSA (ECDSA.sol line 171), which forwards the gas it needs.
- Ruled out: the ETH it holds: PaymentSplitter.release (lines 145-157) pays payees by a direct call with no signature, so their funds are not locked by the change.
- Ruled out: a closed path: the sale state is PUBLIC and 660 of 5,500 public tokens are minted, and the owner can change the state with setSaleState (lines 123-126).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
