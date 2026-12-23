---
id: banksy-7e452f68-rotate-signer-before-migrating
format: 2
title: Banksy whitelist minting fails once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint stops working once the signer's account takes real code; the owner can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  name: Banksy
  code: verified
  code_url: https://etherscan.io/address/0x7e452f68a0ced22be5f673500b3b18117db78053#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9825e451c4869f4a166552dbee1b7b5cb47aca65'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner to replace the signer with a key whose account has not taken real code before moving the
  signer's account to real code.
evidence_level: source
checks:
- id: whitelist-code
  source: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  file: src/Banksy.sol
  lines:
  - 62
  - 65
  has: bytes32 hash = keccak256(abi.encodePacked("BANKSY", msg.sender)); if (hash.toEthSignedMessageHash().recover(signature)
    != signer) _revert(InvalidSignature.selector);
  says: mintWhitelist recovers a signature over the caller address and requires the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the recovery uses the ecrecover precompile and treats an empty recovery as invalid
  for:
  - evidence-1
  - justification
  - what
- id: signer-decl
  source: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  file: src/Banksy.sol
  lines:
  - 28
  - 30
  has: bool public mintingOn; bool public whitelistOn; address private signer = 0x9825E451c4869F4A166552dBEe1b7B5cB47aca65;
  says: mintingOn, whitelistOn and signer are declared packed in that order, with signer set to the owner address
  for:
  - what
- id: set-signer
  source: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  file: src/Banksy.sol
  lines:
  - 213
  - 215
  has: function setSigner(address _signer) external onlyOwner { signer = _signer; }
  says: setSigner replaces the signer and is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller address with owner()
  for:
  - action
  - evidence-2
  - what
- id: whitelist-flag
  source: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  file: src/Banksy.sol
  lines:
  - 209
  - 211
  has: function setWhitelistMintStatus(bool status) external onlyOwner { whitelistOn = status; }
  says: the owner can switch whitelist minting on or off
  for:
  - evidence-3
  - what
- id: slot-signer
  storage: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  slot: '0x11'
  is: '0x000000000000000000009825e451c4869f4a166552dbee1b7b5cb47aca650000'
  says: slot 17 packs signer 0x9825e451... with mintingOn and whitelistOn both false at this block
  for:
  - what
- id: owner
  call: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  fn: owner()(address)
  is: '0x9825e451c4869f4a166552dbee1b7b5cb47aca65'
  says: owner() is the same address as the stored signer
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: whitelist-off
  call: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  fn: whitelistOn()(bool)
  is: false
  says: whitelist minting is switched off at this block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x9825e451c4869f4a166552dbee1b7b5cb47aca65'
  is: empty
  says: the owner account holds no code at this block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x9825e451c4869f4a166552dbee1b7b5cb47aca65'
  min: 1
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signer-reads-slot
  call: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  data: '0xaf1e86c70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004128f47e6b574ef88f9f7dada64d5bb8cba9a85d921947b6c13c32ce429d82b6141a88f5e550dad136f7ad6a30ebb90289bf431fd0ea5c30205fd90969c9e603c81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0x7e452f68a0ced22be5f673500b3b18117db78053':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x0000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80100'
  reverts_with: '0xd0afc534'
  says: with slot 17 set to signer 0x7099... and whitelistOn true, that key's signature passes the check and reverts
    only on price
  for:
  - what
- id: signer-mismatch
  call: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  data: '0xaf1e86c70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004128f47e6b574ef88f9f7dada64d5bb8cba9a85d921947b6c13c32ce429d82b6141a88f5e550dad136f7ad6a30ebb90289bf431fd0ea5c30205fd90969c9e603c81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0x7e452f68a0ced22be5f673500b3b18117db78053':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000011': '0x000000000000000000009825e451c4869f4a166552dbee1b7b5cb47aca650100'
  reverts_with: '0x8baa579f'
  says: with the stored signer and whitelistOn true, the same signature reverts InvalidSignature
  for:
  - notes
- id: no-1271
  bytecode: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: code-here
  code: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  is: contract
  bytes: 11412
  says: this address runs the deployed contract code itself
  for:
  - notes
- id: total-supply
  call: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  fn: totalSupply()(uint256)
  is: 5
  says: five tokens exist, minted by the constructor
  for:
  - notes
- id: minting-off
  call: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  fn: mintingOn()(bool)
  is: false
  says: public minting is also switched off at this block
  for:
  - notes
- id: self-counter
  call: '0x7e452f68a0ced22be5f673500b3b18117db78053'
  fn: max_self_mintable_counter()(uint256)
  is: 5
  says: the self-mint counter is still at its constructor value of 5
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
- who: r-7e452f68, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Banksy 0x7e452f68: the whitelist mint (mintWhitelist, lines 62-71) recovers an ECDSA signature over
    keccak256(''BANKSY'', msg.sender) with OpenZeppelin ECDSA.recover and accepts only the stored signer, an EOA
    (0x9825..., no code, nonce 19) that is also the owner; setSigner (onlyOwner, lines 213-215) replaces it. INFORMATIONAL
    PQ-17 migration notice: whitelist minting fails once the signer''s account takes real code, an EIP-7702 delegation
    keeps working, and there is no ERC-1271 path. Whitelist minting is off at the block (whitelistOn false, mintingOn
    false, counter 5 of 25, totalSupply 5) but the live owner can reopen it with setWhitelistMintStatus, so the
    path is dormant, not closed. Holds /bin/bash. Refuter agreed with no objection; no corrections.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist recovers ECDSA directly against the stored signer with no ERC-1271 path; setSigner is onlyOwner with a live EOA owner and whitelistOn can be reopened."
  claims: "24988d150e9401108ac4cbe9908e65a17dd3256cca4d48be253585aba5a7344b"
related: []
---

## What happens

Banksy's whitelist mint checks a signature over the caller's address against a stored signer. The signer is the owner address and setSigner replaces it; whitelist minting is off but can be switched on. If the signer takes real code, recovery returns nothing and whitelist mints fail until replaced.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x7e452f68a0ced22be5f673500b3b18117db78053#code) recovers an ECDSA signature over the caller's address and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x7e452f68a0ced22be5f673500b3b18117db78053#code) lets the owner replace the signer; the owner account holds no code and has sent transactions.
- Whitelist minting is off, and the owner can switch it on with [setWhitelistMintStatus](https://etherscan.io/address/0x7e452f68a0ced22be5f673500b3b18117db78053#code).

## Reviewer notes

### Mechanism

mintWhitelist (Banksy.sol lines 62-71) requires whitelistOn, hashes keccak256(abi.encodePacked("BANKSY", msg.sender)) with the eth_sign prefix, recovers it through OpenZeppelin ECDSA.recover (ECDSA.sol line 139, ecrecover) and reverts InvalidSignature unless the recovered address equals the private state variable signer (Banksy.sol line 30). Under EIP-8151 ecrecover returns empty output for an account holding real code, so the recovery fails and whitelist mints fail for every caller until signer is changed. signer is packed with mintingOn and whitelistOn in slot 17 (0x11): at this block the slot holds signer 0x9825e451c4869f4a166552dbee1b7b5cb47aca65 with both flags false. setSigner (lines 213-215) is onlyOwner; owner() is the same address, an EOA with no code and nonce 19, so the owner can replace the signer, and setWhitelistMintStatus (lines 209-211) can switch whitelist minting back on. No other function in Banksy.sol calls recover, and there is no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: the runtime code does not contain the isValidSignature selector 0x1626ba7e, and mintWhitelist compares ECDSA.recover directly with the stored signer.
- Ruled out: Only mintWhitelist calls recover in Banksy.sol; the other owner setters do not touch signer except setSigner.
- Ruled out: This address is the deployed contract, not an unused implementation: the dossier records no proxy_of, the code is 11,412 bytes, and totalSupply is 5 from the constructor mint.
- Ruled out: Dormant at this block: whitelistOn false, mintingOn false, max_self_mintable_counter 5, totalSupply 5; the owner is a live EOA (nonce 19, no code), so the notice stands and states the dormancy.
- Ruled out: No replay or sender-gas-limit issue is claimed: the whitelist path has no recorded transactions in the dossier's scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
