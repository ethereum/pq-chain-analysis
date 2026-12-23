---
id: nextdaofriends-eca76835-fixed-signer
format: 2
title: NextDAO Friends mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if the signer's account takes real code; minters cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  name: NextDAOFriends
  code: verified
  code_url: https://etherscan.io/address/0xeca76835d848c45c9d05d262eeeee3851bce44b3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new minting contract with another signer before the signer's account takes real code.
evidence_level: source
checks:
- id: const
  source: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  file: src/NextDAOFriends.sol
  line: 13
  has: address public constant _signer = 0x0Fe739d1CDD1abDcC9EfA108bc19BDB1BB50b894;
  says: the signer is a constant in the source
  for:
  - what
- id: compare
  source: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  file: src/NextDAOFriends.sol
  line: 30
  has: return (_recover(hash, token) == _signer);
  says: the recovered address must equal the signer
  for:
  - evidence-1
  - what
- id: signed
  source: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  file: src/NextDAOFriends.sol
  line: 48
  has: _verify(_hash(tokenId, msg.sender), signature),
  says: the signed hash names the caller
  for:
  - justification
  - what
- id: make
  source: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  file: src/NextDAOFriends.sol
  line: 41
  has: function make(
  says: the mint function is make, called by the minter with the signature
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  file: src/NextDAOFriends.sol
  line: 51
  has: _mint(recipient, tokenId);
  says: make mints the token to the recipient
  for:
  - evidence-1
- id: ecdsa0
  source: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 172
  has: if (signer == address(0)) {
  says: the library returns an error when ecrecover finds no address, and the call reverts
  for:
  - notes
- id: const-bytecode
  bytecode: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  has: '0x0fe739d1cdd1abdcc9efa108bc19bdb1bb50b894'
  says: the signer is in the runtime code as a constant
  for:
  - what
- id: nosetter
  selector: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner
  for:
  - action
  - what
- id: noowner
  selector: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
  - what
- id: impl
  storage: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: the contract is not a proxy'
  for:
  - what
- id: signer
  call: '0xeca76835d848c45c9d05d262eeeee3851bce44b3'
  fn: _signer()(address)
  is: '0x0Fe739d1CDD1abDcC9EfA108bc19BDB1BB50b894'
  says: the signer at the block
  for:
  - what
- id: signercode
  code: '0x0fe739d1cdd1abdcc9efa108bc19bdb1bb50b894'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0x0fe739d1cdd1abdcc9efa108bc19bdb1bb50b894'
  is: 18
  says: the signer has sent 18 transactions at the block
  for:
  - evidence-2
  - what
- id: ref
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eca76835, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it does not start with a verb, as AGENTS.md requires; it should read ''Deploy a new minting
    contract with another signer before the signer''s account takes real code.'' (the card was edited after this
    answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NextDAOFriends (verified, not a proxy): make() verifies an ECDSA signature over tokenId and msg.sender
    against the constant _signer, set nowhere else; no owner, setter, upgrade or ERC-1271. The signer has no code
    and nonce 18 at the block; 12 tokens minted. Minters send the call and cannot make the signer vouch: unfixed
    third-party, INFORMATIONAL, impact liveness. Refuter objected only that action started with ''Before'' instead
    of a verb; reader reworded action to start with Deploy, re-verified and settled kept.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: make() verifies an ECDSA signature naming msg.sender against the constant _signer, set nowhere else, with no owner or upgrade; minters send the call and cannot make the signer vouch, so unfixed: third-party is right; action now starts with a verb."
  claims: "88b442b60fe8b47a38fca57f4f4dd5de7581c1e4ddefd1ffed7edf54ba594bd9"
related: []
---

## What happens

Minting needs a voucher from the signer, which names the caller. Nothing can replace that key: no owner, no upgrade. The signer key is live: an account with no code and 18 transactions. If the signer takes real code, its vouchers stop counting, and minters cannot make it vouch.

## Evidence

- [make](https://etherscan.io/address/0xeca76835d848c45c9d05d262eeeee3851bce44b3#code) checks the voucher against the constant signer and mints to the recipient.
- [The signer's account](https://etherscan.io/address/0x0fe739d1cdd1abdcc9efa108bc19bdb1bb50b894) has no code and has sent 18 transactions.

## Reviewer notes

### Mechanism

make (NextDAOFriends.sol 41-54) calls _verify on keccak256(abi.encode(tokenId, msg.sender)) (lines 17-23 and 48). _verify returns true only when the recovered address equals _signer, a constant (line 13) that the source never assigns (line 30). A recovery that finds no address (for example, a signer with real code) reverts in the ECDSA library (line 172), so make fails. make then mints to the recipient (line 51). The caller of make is the minter, who sends the transaction; the signer's account does not. The contract is not a proxy: the implementation slot is empty at block 26,438,999, owner() has no answer there, and the code has no setter for the key. The signer has no code and nonce 18, so the key is live. The contract has minted 12 tokens by the block. The owner's ruling of 2026-12-19 applies: a user who submits the key's signature cannot make the key vouch, so the card is unfixed: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner or admin that could set the key: owner() has no answer at the block, and the source has no setter; the key is a constant in the runtime code.
- Ruled out: a proxy that could change the code: the EIP-1967 implementation slot is empty at the block and the contract is not a proxy.
- Ruled out: a signature relied on earlier and checked later: the signature is checked in the same call that mints, so it is not a voucher held and used before.
- Ruled out: a delegation on the signer: the signer has no code at all, so it is an ordinary account.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
