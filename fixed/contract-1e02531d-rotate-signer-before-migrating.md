---
id: contract-1e02531d-rotate-signer-before-migrating
format: 2
title: NFT mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  code: bytecode
  code_url: https://etherscan.io/address/0x1e02531d09ae303918864be985de0b3e508e71e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f2b4387ece0312c8372139aebadd6bf14ac3202'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setSignVerifier before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: mint-disp
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 63e7381fde146103fa57
  says: the dispatcher sends selector 0xe7381fde, mint(bytes,uint256,address,uint256,address), to 0x03fa
  for:
  - what
- id: mint-stub
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 5b610414600480360381019061040f9190612735565b611027565b
  says: 0x03fa decodes the arguments and jumps to the mint body at 0x1027
  for:
  - what
- id: mint-cmp
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 5b600061103d611038868686866108f8565b611cca565b9050600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166110828288611cfa565b73ffffffffffffffffffffffffffffffffffffffff16146110d8576040
  says: the mint body hashes its arguments, recovers the signature and reverts unless the result equals the address
    in slot 7
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 855afa15
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: zero-msg
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the code carries the ''ECDSA: invalid signature'' revert of the library, raised when the recovery returns
    zero'
  for:
  - what
- id: no-1271
  selector: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: sv-disp
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 63e8649f581461041657
  says: the dispatcher sends selector 0xe8649f58, setSignVerifier(address), to 0x0416
  for:
  - action
  - evidence-2
  - justification
- id: sv-stub
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 5b610430600480360381019061042b919061253c565b61127e565b
  says: 0x0416 decodes the address argument and jumps to 0x127e
  for:
  - action
  - evidence-2
  - justification
- id: sv-body
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 5b611286611634565b73ffffffffffffffffffffffffffffffffffffffff166112a4610ce1565b73ffffffffffffffffffffffffffffffffffffffff16146112fa576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016112f19061363a565b60405180910390fd5b80600760006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffff
  says: 0x127e reverts unless the caller is the owner and then writes the new address into slot 7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  fn: owner()(address)
  is: '0x8f2b4387ece0312c8372139aebadd6bf14ac3202'
  says: the owner is 0x8f2b4387ece0312c8372139aebadd6bf14ac3202
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x8f2b4387ece0312c8372139aebadd6bf14ac3202'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x8f2b4387ece0312c8372139aebadd6bf14ac3202'
  is: 75
  says: the owner has sent 75 transactions
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  slot: '0x7'
  is: '0x00000000000000000000000080e95aafd337d06b21f64b8748b6fd5c2bd51fad'
  says: slot 7, the mint signer, holds 0x80e95aafd337d06b21f64b8748b6fd5c2bd51fad
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0x80e95aafd337d06b21f64b8748b6fd5c2bd51fad'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x80e95aafd337d06b21f64b8748b6fd5c2bd51fad'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: slot9
  storage: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  slot: '0x9'
  is: '0x000000000000000000000000866a052241c16c42c4ad6511f823af8fe908bec1'
  says: slot 9, the contract the mint calls, holds 0x866a052241c16c42c4ad6511f823af8fe908bec1
  for:
  - what
- id: mint-call
  bytecode: '0x1e02531d09ae303918864be985de0b3e508e71e0'
  has: 600960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663149bb2c0
  says: the mint calls 0x149bb2c0 on the address in slot 9
  for:
  - what
- id: mkt-code
  code: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  is: contract
  says: the contract in slot 9 has code
  for:
  - what
- id: mkt-nft
  storage: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  slot: '0x15'
  is: '0x0000000000000000000000001e02531d09ae303918864be985de0b3e508e71e0'
  says: the marketplace's slot 21 holds this contract
  for:
  - what
- id: mkt-disp
  bytecode: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  has: 63149bb2c0146101ed57
  says: the marketplace's dispatcher sends selector 0x149bb2c0 to 0x01ed
  for:
  - what
- id: mkt-stub
  bytecode: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  has: 5b3480156101f957600080fd5b50610214600480360381019061020f91906139b4565b6108b5565b
  says: 0x01ed decodes (address, uint256) and jumps to 0x08b5
  for:
  - what
- id: mkt-gate
  bytecode: '0x866a052241c16c42c4ad6511f823af8fe908bec1'
  has: 5b601560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461094557
  says: 0x08b5 reverts unless the caller equals the address in its slot 21
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1e02531d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Moments NFT, unverified (bytecode, so a candidate): mint needs an ECDSA signature from the signer
    in slot 7 (0x80e9, no code); there is no ERC-1271 and no unsigned mint. The owner 0x8f2b (no code, nonce 75)
    can replace the signer with setSignVerifier. Live: a full signed mint under a slot override completes at the
    block; the marketplace 0x866a accepts calls from this contract. LOW -> INFORMATIONAL PQ-17, liveness. The refuter
    agreed. Lead for the lane task: the marketplace 0x866a (0.7988 ETH) has its own signer check.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned bytecode and storage checks establish live ECDSA minting against slot 7, no ERC-1271 fallback, and owner-controlled signer replacement; no duplicate is listed."
  claims: "d578d9e0770d311c293b14eca8db8756b615a2406426387b5f033385c9f86d5f"
related: []
---

## What happens

This NFT contract mints a token when one signer key, which its owner sets, signs the mint with ECDSA. The signed mint is live: the signer is set and has no code. If that account takes real code, signed mints revert; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1e02531d09ae303918864be985de0b3e508e71e0#code) recovers the mint signature with ECDSA and compares it with the stored signer; it never asks that account.
- [setSignVerifier](https://etherscan.io/address/0x1e02531d09ae303918864be985de0b3e508e71e0#code) lets the owner, an account without code, replace signer 0x80e9…1fad, an account without code.

## Reviewer notes

### Mechanism

Unverified code (15,265 bytes). mint(bytes,uint256,address,uint256,address), selector 0xe7381fde, hashes abi.encodePacked(expiry, recipient, tokenId, a second address, the recipient's nonce), wraps it as an Ethereum signed message, recovers the signature with an OpenZeppelin-style ECDSA library (STATICCALL to the precompile with all gas; a zero result reverts 'ECDSA: invalid signature') and requires the result to equal the address in slot 7, else 'Permission to call this function failed'. It then requires block.number < expiry ('Sig expired') and msg.sender == recipient ('Only recipient can submit this transaction'), calls 0x149bb2c0(address,uint256) on the contract in slot 9, mints the token to the recipient and raises the recipient's nonce. Slot 9 holds a marketplace contract whose 0x149bb2c0 requires its caller to equal its slot 21, which holds this address. setSignVerifier (0xe8649f58) requires msg.sender == owner (slot 6) and writes slot 7; 0x1cbc8459 does the same for slot 9. At the block slot 7 is 0x80e9…1fad, an account without code and with nonce 0, and the owner is 0x8f2b…3202, an account without code with nonce 75. Under EIP-8151 ecrecover returns zero for a signer with real code, so the library reverts 'ECDSA: invalid signature' and no signed mint passes until the owner sets a new signer. In use with a carded contract: the marketplace 0x866a0522 (its own card) stores this contract in slot 21 and accepts its mint calls; the requeue of this row came from that card.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; the one EXTCODESIZE outside the external call guards is the ERC-721 receiver check, not the signature check.
- Ruled out: a closed path: the signer is set, the marketplace in slot 9 has code and names this contract as the caller it accepts, and the expiry and recipient checks are met by whoever calls with a fresh signature.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas.
- Ruled out: a mint without a signature: the 23 selectors in the dispatcher include no other mint function.
- Ruled out: the marketplace at 0x866a…bec1 has its own signed functions and its own setSignVerifier; it is a separate contract and is not judged here.
- Ruled out: a proxy or clone: no DELEGATECALL, EIP-1967 slots empty; the contract is used at its own address, which the marketplace stores.

### Questions

- Has anyone minted through this contract, and when last? Its ERC-721 Transfer logs answer it; reading them needs logs.
- Does the contract hold any token, priced or not? Not read beyond its ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
