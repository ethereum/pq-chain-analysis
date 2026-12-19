---
id: vault-19445125-rotate-signer-before-migrating
format: 2
title: Vault stops accepting its admin's signatures if that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin account takes real code; the operator's owner can replace the admin key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x19445125529bc6cffc63fbc27defd7d6c00d2f69#code
  copies: 3
  family: 013ae3ffd6edc5a3c7b022dac737479f
  upgradeable: config-only
  admin: '0x566ea6ee61dc2c643fae9c45c81db71980374640'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the operator's ADMIN address with setAddress before the current admin account takes real code.
evidence_level: source
checks:
- id: operator
  call: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  fn: operator()(address)
  is: '0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751'
  says: the Vault's operator is the Operator contract that stores its ADMIN address
  for:
  - what
- id: verify-data
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  lines:
  - 606
  - 612
  has: address signer = ECDSA.recover(signedData, signature); address admin = IOperator(operator).getAddress("ADMIN");
    if (signer != admin) revert Errors.NotAdmin();
  says: _verifyData recovers the signer with ECDSA and requires it to equal the operator's ADMIN address
  for:
  - evidence-1
  - justification
  - what
- id: create-stv
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  line: 142
  has: _verifyData(data, signature);
  says: createStv checks the admin signature before creating an STV
  for:
  - evidence-1
  - what
- id: create-stv-deposit
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  line: 178
  has: _verifyData(validateData, signature);
  says: createStvWithDeposit checks the admin signature before creating an STV
  for:
  - evidence-1
  - what
- id: deposit-to
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  line: 254
  has: _verifyData(exchangeData, signature);
  says: depositTo checks the admin signature before depositing for another trader
  for:
  - evidence-1
  - what
- id: create-stv-account
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  lines:
  - 149
  - 151
  has: StvInfo memory stv = Generate.generate(capacityOfStv, msg.sender, op, maxFundraisingPeriod); stvId = stv.stvId;
    IStvAccount(stvId).createStv(stv);
  says: createStv deploys and initialises a new STV account
  for:
  - what
- id: ecdsa-recover
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 153
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery result becomes address(0) and an invalid-signature error
  for:
  - what
- id: ecdsa-revert
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts with invalid signature when no address is recovered
  for:
  - what
- id: admin-addr
  call: '0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751'
  fn: getAddress(string)(address)
  args:
  - ADMIN
  is: '0x0fa641d90789dce95c83b35e1a52504ebed0b55b'
  says: the operator's stored ADMIN key is 0x0fa641D90789DcE95c83b35E1A52504eBeD0B55B
  for:
  - action
  - evidence-1
  - what
- id: admin-code
  code: '0x0fa641d90789dce95c83b35e1a52504ebed0b55b'
  is: empty
  says: the admin key's account has no code at the block
  for:
  - notes
- id: admin-nonce
  nonce: '0x0fa641d90789dce95c83b35e1a52504ebed0b55b'
  is: 149
  says: the admin key has sent transactions, so it is live
  for:
  - notes
- id: owner-addr
  call: '0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751'
  fn: getAddress(string)(address)
  args:
  - OWNER
  is: '0x566ea6ee61dc2c643fae9c45c81db71980374640'
  says: the operator's owner is 0x566EA6Ee61dC2c643fae9C45c81db71980374640
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-code
  code: '0x566ea6ee61dc2c643fae9c45c81db71980374640'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x566ea6ee61dc2c643fae9c45c81db71980374640'
  is: 67
  says: the owner account is live
  for:
  - action
  - evidence-2
- id: set-address
  source: '0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751'
  file: src/storage/Operator.sol
  lines:
  - 174
  - 177
  has: function setAddress(string calldata adapter, address addr) external onlyOwner { _setAddress(adapter, addr);
  says: setAddress replaces an address entry and is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: only-owner
  source: '0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751'
  file: src/storage/Operator.sol
  lines:
  - 47
  - 50
  has: if (msg.sender != addressValues["OWNER"]) revert Errors.NoAccess();
  says: only the stored OWNER can call setAddress
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: set-address-write
  source: '0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751'
  file: src/storage/Operator.sol
  lines:
  - 240
  - 243
  has: addressValues[adapter] = addr;
  says: _setAddress writes the addressValues entry
  for:
  - evidence-2
  - what
- id: get-address
  source: '0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751'
  file: src/storage/Operator.sol
  lines:
  - 99
  - 101
  has: return addressValues[adapter];
  says: getAddress reads the addressValues entry that setAddress writes
  for:
  - notes
- id: only-admin
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  lines:
  - 62
  - 66
  has: address admin = IOperator(operator).getAddress("ADMIN"); if (msg.sender != admin) revert Errors.NotAdmin();
  says: admin-only functions check msg.sender against the same ADMIN address
  for:
  - notes
- id: no-1271
  selector: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the Vault has no ERC-1271 signature check
  for:
  - notes
- id: no-1271-legacy
  selector: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the Vault has no legacy ERC-1271 signature check
  for:
  - notes
- id: no-proxy
  storage: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: in-use
  nonce: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  is: 11
  says: the Vault has created contracts (nonce 11), so this address was used
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: vault-only-owner
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  lines:
  - 56
  - 60
  has: address owner = IOperator(operator).getAddress("OWNER");
  says: the Vault's owner is read from the operator contract's OWNER entry
  for:
  - upgradeable
- id: set-max-period
  source: '0x19445125529bc6cffc63fbc27defd7d6c00d2f69'
  file: src/Vault.sol
  lines:
  - 119
  - 123
  has: function setMaxFundraisingPeriod(uint40 _maxFundraisingPeriod) external onlyOwner {
  says: the owner can change the Vault's maximum fundraising period
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-19445125, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter agreed; moved to rotate-signer-before-migrating (PQ-17 INFORMATIONAL): Vault createStv/createStvWithDeposit/depositTo
    check an ECDSA signature against the Operator''s stored ADMIN (0x0fa641d9..., code-less, nonce 149) with no
    ERC-1271 path; the Operator owner 0x566ea6ee... (code-less, nonce 67) can replace ADMIN with setAddress; a key
    holder whose account takes real code stops those calls until the owner rotates the key; EIP-7702 delegation
    still works. Card vault-19445125-rotate-signer-before-migrating.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: Vault _verifyData recovers ECDSA against the Operator's stored ADMIN for createStv/createStvWithDeposit/depositTo with no ERC-1271 path, and the live owner can replace ADMIN through setAddress; PQ-17 INFORMATIONAL notice with liveness impact is right."
  claims: "be32950dd69ccf2c6b254a76a19abad651fce0507088ad8fbbebb9b5dd057169"
related: []
---

## What happens

The Vault creates STV accounts and accepts deposits for another trader when the operator's admin key signs with ECDSA. If the admin account takes real code, the signature check reverts and those calls fail until the operator's owner sets a new ADMIN address. An EIP-7702 delegation keeps working.

## Evidence

- [Vault source](https://etherscan.io/address/0x19445125529bc6cffc63fbc27defd7d6c00d2f69#code): createStv, createStvWithDeposit and depositTo check an ECDSA signature against the operator's ADMIN.
- [Operator](https://etherscan.io/address/0xBBF5d32EA4A9Dc6c75BB7954c06a6F5133a47751#code): setAddress, callable only by the owner, replaces the ADMIN address; the owner is a live account.

## Reviewer notes

### Mechanism

createStv (Vault.sol line 142), createStvWithDeposit (line 178) and depositTo (line 254) call _verifyData (lines 606-612). _verifyData hashes the data with msg.sender and nonces[msg.sender], recovers the signer with ECDSA.recover (line 609) and requires it to equal IOperator(operator).getAddress("ADMIN") (lines 610-611). ECDSA.recover calls ecrecover (ECDSA.sol line 152); an empty result becomes InvalidSignature (lines 153-155) and recover reverts "ECDSA: invalid signature" (line 27). Under EIP-8151 the precompile returns nothing for an account with real code, so the admin's signature stops working. operator() is the Operator contract 0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751; its getAddress reads addressValues[adapter] (Operator.sol line 100), which setAddress writes through _setAddress (line 242). setAddress (line 174) is onlyOwner (lines 47-50); at the block OWNER is 0x566ea6ee61dc2c643fae9c45c81db71980374640 and ADMIN is 0x0fa641d90789dce95c83b35e1a52504ebed0b55b, both accounts without code. createStv deploys an StvAccount clone (lines 149-151) and the Vault's nonce is 11.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: the signer's account is never asked; neither isValidSignature selector is in the runtime code and _verifyData only calls ECDSA.recover.
- Ruled out: Direct call for the same act: every function that creates an STV or deposits for another trader calls _verifyData; the admin-only functions check msg.sender against ADMIN but do other acts, and cancelStv only cancels an existing STV.
- Ruled out: Key unset or dead: operator() is 0xbbf5d32ea4a9dc6c75bb7954c06a6f5133a47751, getAddress("ADMIN") is 0x0fa641d90789dce95c83b35e1a52504ebed0b55b (no code, nonce 149), and the owner that can call setAddress is 0x566ea6ee61dc2c643fae9c45c81db71980374640 (no code, nonce 67).
- Ruled out: Path closed: no pause or status flag guards _verifyData; createStv checks only subscriptionFundLimit <= capacityOfStv before the signature, and depositTo calls _verifyData first.
- Ruled out: Fixed or tight gas: ECDSA.recover is a Solidity call forwarding all gas, and the dossier has no replay or fixed gas amount for this address.
- Ruled out: Checked again later: the signature is verified in the same call that creates the STV or makes the deposit.
- Ruled out: Not an unused implementation: not a proxy (EIP-1967 slot empty; DELEGATECALL is library calls to Generate, Trade, SpotTrade and BytesCheck), operator set, nonce 11.
- Ruled out: Source: the Vault and the Operator are verified on Sourcify; the Vault's code is 22,483 bytes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
