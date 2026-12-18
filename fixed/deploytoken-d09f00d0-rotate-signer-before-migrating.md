---
id: deploytoken-d09f00d0-rotate-signer-before-migrating
format: 2
title: DeployToken's mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints work until the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd09f00d03adb33623b89637717258f4169af71d4'
  name: DeployToken
  code: verified
  code_url: https://etherscan.io/address/0xd09f00d03adb33623b89637717258f4169af71d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x988e6ee6f1678220aa5d5464a3f5e2571529df4b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: hash
  source: '0xd09f00d03adb33623b89637717258f4169af71d4'
  file: src/contracts/DeployToken.sol
  lines:
  - 93
  - 107
  has: require(_isValidSigner(hash, signature), ErrNotSigner);
  says: mintAddresses requires a valid signer signature before minting
  for:
  - what
- id: recover
  source: '0xd09f00d03adb33623b89637717258f4169af71d4'
  file: src/contracts/DeployToken.sol
  lines:
  - 197
  - 201
  has: return recoveredAddress == signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd09f00d03adb33623b89637717258f4169af71d4'
  file: src/contracts/DeployToken.sol
  lines:
  - 188
  - 190
  has: function setSignerAddress(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fromcontract
  source: '0xd09f00d03adb33623b89637717258f4169af71d4'
  file: src/contracts/DeployToken.sol
  lines:
  - 115
  - 116
  has: require(msg.sender == mintableContract, ErrInvalidMintable);
  says: mintableContract mints the same tokens without a signature
  for:
  - what
- id: signer-slot
  storage: '0xd09f00d03adb33623b89637717258f4169af71d4'
  slot: 5
  is: '0x000000000000000000000000ee8b8089f55baa2b9cf9cbe0aaa5b0207a03ef54'
  says: the stored signer is set
  for:
  - what
- id: signer-code
  code: '0xee8b8089f55baa2b9cf9cbe0aaa5b0207a03ef54'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: owner
  call: '0xd09f00d03adb33623b89637717258f4169af71d4'
  fn: owner()(address)
  is: '0x988e6ee6f1678220aa5d5464a3f5e2571529df4b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x988e6ee6f1678220aa5d5464a3f5e2571529df4b'
  min: 67
  says: the owner has sent transactions
  for:
  - action
  - justification
- id: mintable
  call: '0xd09f00d03adb33623b89637717258f4169af71d4'
  fn: mintableContract()(address)
  is: '0x988e6ee6f1678220aa5d5464a3f5e2571529df4b'
  says: the mint contract is the owner itself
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
- who: r-d09f00d0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: DeployToken signed mints check the stored signer; owner can setSignerAddress and
    can mint directly. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "fe1199b64d4151df65ea5881ac54abfbe2331ccc4ab01bd5e2b8c702de50361f"
related: []
---

## What happens

DeployToken mints address tokens to a buyer if a stored signer key approves the purchase with ECDSA. If that signer's account moves to real code, signed mints fail; an EIP-7702 delegation keeps working. The owner can replace the signer, and as the mint contract it can also mint without a signature.

## Evidence

- [_isValidSigner](https://etherscan.io/address/0xd09f00d03adb33623b89637717258f4169af71d4#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xd09f00d03adb33623b89637717258f4169af71d4#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

mintAddresses (DeployToken.sol, lines 86-108) hashes chain id, caller, maxTimestamp, cost and nonces, and requires _isValidSigner (lines 192-202): the stored signer must be set, and the ECDSA recovery of the eth-signed hash must equal it. It then requires block.timestamp <= maxTimestamp and msg.value >= cost, and mints one token per address derived from the deployer's salt. No pause flag or role guards this path. At the block the signer (storage slot 5) is 0xee8b...ef54, an account with no code and nonce 0, so presumed live. setSignerAddress (lines 188-190) is onlyOwner; the owner 0x988e...df4b is an account with no code and nonce 67. mintAddressesFromContract (lines 110-117) lets mintableContract mint the same tokens without a signature; at the block mintableContract is the owner. mintOwnAddresses mints other tokens, derived from the caller's own salt, so it is not the same act.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isValidSigner has none (lines 192-202), it uses ECDSA recover only.
- Ruled out: a pause or closed sale: no pause flag exists; the deadline and price are per signature.
- Ruled out: unset key: the signer slot holds a nonzero address with no code.
- Ruled out: a gas amount fixed in code: the recovery goes through the library's ecrecover, which forwards all gas.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, so no party holds an earlier signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
