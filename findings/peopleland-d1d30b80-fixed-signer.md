---
id: peopleland-d1d30b80-fixed-signer
format: 2
title: Whitelist mints stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need a key fixed in the code; if its account takes real code, users cannot mint until a new
  deployment.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  name: PeopleLand
  code: verified
  code_url: https://etherscan.io/address/0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x181b12729ccb398a7151635e7a61fc9edd3369bb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with a new signer before signer 0x9d74d0D4 moves its account to real code.
evidence_level: source
checks:
- id: whitelist
  source: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  file: contracts/PeopleLand.sol
  lines:
  - 538
  - 553
  has: ecrecover(messageHash, v, r, s) == SIGN_MESSAGE_ADDRESS
  says: the whitelist check recovers the signature with ecrecover and compares it with the fixed signer address
  for:
  - evidence-1
  - justification
  - what
- id: caller-digest
  source: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  file: contracts/PeopleLand.sol
  lines:
  - 544
  - 549
  has: Utils.toString(_msgSender())
  says: the signed message hash is built from the caller's address
  for:
  - evidence-1
  - what
- id: hash-match
  source: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  file: contracts/PeopleLand.sol
  line: 552
  has: reMessageHash == messageHash
  says: the supplied hash must equal the digest built from the caller's address
  for:
  - evidence-1
  - what
- id: mint-to-caller
  source: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  file: contracts/PeopleLand.sol
  line: 119
  has: _safeMint(_msgSender(), newTokenId);
  says: a passing call mints the land token to the caller
  for:
  - what
  - whose
- id: constant
  source: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  file: contracts/PeopleLand.sol
  lines:
  - 38
  - 39
  has: address public constant SIGN_MESSAGE_ADDRESS =
  says: the signer address is a constant fixed in the code, with no setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-value
  call: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  fn: SIGN_MESSAGE_ADDRESS()(address)
  is: '0x9d74d0d4bf55ba7e50a0600b7630c36cab8a2a69'
  says: the fixed signer address the contract compares against
  for:
  - action
  - evidence-2
  - what
- id: switch-on
  call: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  fn: mintSelfSwitch()(bool)
  is: true
  says: the mint switch is true at the block, so the whitelist mint is live
  for:
  - evidence-3
  - what
- id: switch-setter
  source: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  file: contracts/PeopleLand.sol
  lines:
  - 224
  - 226
  has: function openMintSelfSwitch() external override onlyOwner
  says: the owner-only switch setter turns minting on and nothing turns it off
  for:
  - notes
- id: owner
  call: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  fn: owner()(address)
  is: '0x181b12729ccb398a7151635e7a61fc9edd3369bb'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x181b12729ccb398a7151635e7a61fc9edd3369bb'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x181b12729ccb398a7151635e7a61fc9edd3369bb'
  is: 206
  says: the owner account has sent 206 transactions at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no-upgrade
  selector: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: no-proxy
  storage: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for:
  - evidence-2
- id: signer-code
  code: '0x9d74d0d4bf55ba7e50a0600b7630c36cab8a2a69'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x9d74d0d4bf55ba7e50a0600b7630c36cab8a2a69'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: no-1271
  selector: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - notes
- id: total-supply
  call: '0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b'
  fn: totalSupply()(uint256)
  is: 762
  says: 762 land tokens exist at the block
  for:
  - evidence-3
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended change makes ecrecover return nothing for an account with real code, while a delegation still
    recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1d30b80, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PeopleLand 0xd1d30b80: whitelist mints take a signature recovering to SIGN_MESSAGE_ADDRESS fixed
    in the code (no setter, no upgrade); the signed message hash includes Utils.toString(_msgSender()), so the signer
    cannot send the call for a user. The path is live at the block (mintSelfSwitch true, totalSupply 762, owner
    an EOA with nonce 206) and the signer has no code. Migration notice (PQ-17, INFORMATIONAL, impact liveness,
    unfixed third-party): if the signer account takes real code, users who submit its signatures cannot mint while
    the signer loses nothing. Fix: deploy a new contract with a new signer before the signer''s account takes real
    code. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: mintToSelf compares ecrecover to the constant signer over a digest naming msg.sender, no setter or upgrade, mint open; users lose, third-party"
  claims: "0d488e1534525fec1c20bb2fbb45303d0969118bb83cc3d66e611d528076d0d2"
related: []
---

## What happens

PeopleLand mints a land to a caller with a signature from one signer fixed in its code; minting is open at the block. The signature names the caller, so the signer cannot send the call for a user. If the signer's account takes real code, users cannot mint; an EIP-7702 delegation keeps working.

## Evidence

- [mintToSelf](https://etherscan.io/address/0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b#code) requires a signature that recovers to a fixed address and hashes the caller's address into the message.
- [The signer](https://etherscan.io/address/0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b#code) is a constant in the code with no setter or upgrade path; its account has no code at the block.
- [The contract](https://etherscan.io/address/0xd1d30b80c5efb9145782634fe0f9cbed5d24ef3b#code) is live at the block: the mint switch is true and 762 land tokens exist.

## Reviewer notes

### Mechanism

mintToSelf (PeopleLand.sol 90-123) requires mintSelfSwitch (line 98) and _verifyWhitelist(messageHash, v, r, s) (line 100). _verifyWhitelist (538-553) builds reMessageHash = keccak256("\x19Ethereum Signed Message:\n42" + Utils.toString(_msgSender())) (544-549), where Utils.toString renders the caller address as 0x plus 40 lowercase hex characters (42 characters, matching the prefix), and passes only when ecrecover(messageHash, v, r, s) equals SIGN_MESSAGE_ADDRESS and reMessageHash equals messageHash (551-552). A passing call marks the caller as people, records the land and mints the token to the caller (110-119). SIGN_MESSAGE_ADDRESS is a constant (38-39), 0x9d74d0D4bf55bA7E50a0600b7630c36Cab8A2a69; no function writes it, the EIP-1967 implementation slot is empty and no upgrade function exists. mintSelfSwitch is true at the block; openMintSelfSwitch (224-226, onlyOwner) sets it true and nothing sets it false, the owner is 0x181b12729ccb398a7151635e7a61fc9edd3369bb (an account with no code, nonce 206), and totalSupply is 762. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the equality fails and mintToSelf reverts with "not in whitelist". Because the digest binds msg.sender and the token goes to msg.sender, the signer cannot produce the same effect by sending the transaction itself, and users who submit the signature cannot make the signer vouch: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector in the runtime code and only _verifyWhitelist calls ecrecover (PeopleLand.sol 551).
- Ruled out: A way to replace the signer: SIGN_MESSAGE_ADDRESS is a constant (38-39); the EIP-1967 implementation slot is empty and upgradeTo(address) is absent.
- Ruled out: Fixed gas: ecrecover is called directly with all remaining gas; no fixed-gas subcall.
- Ruled out: Signature another party acted on (PQ-15): the signature is checked in the call that mints the land; no voucher is accepted elsewhere.
- Ruled out: Closed path: mintSelfSwitch is true at the block and openMintSelfSwitch only sets it true; totalSupply is 762.
- Ruled out: Empty recovery as a match: ecrecover returns the zero address for an invalid signature, and SIGN_MESSAGE_ADDRESS is 0x9d74d0D4bf55bA7E50a0600b7630c36Cab8A2a69, so the equality is false.
- Ruled out: EIP-7702 delegation: the amended change still recovers a delegated account, so only real code breaks the path.
- Ruled out: Value and copies: the contract holds 0 ETH and no priced tokens at the block, and it is the only address running this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
