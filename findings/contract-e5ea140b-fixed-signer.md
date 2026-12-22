---
id: contract-e5ea140b-fixed-signer
format: 2
title: Paymaster's fixed signing key stops working when its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Migration notice: the fixed key works today and fails only when its holder moves that account to
  real code.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  code: bytecode
  code_url: https://etherscan.io/address/0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe24bfa481cee75e4fd64e14915e6d104f8696159'
value:
  usd: 5
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeploy the paymaster with a signing key the owner can replace, before the current signing account takes
  real code.
evidence_level: bytecode
checks:
- id: code-pm
  code: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  is: contract
  bytes: 9589
  says: the runtime code the card describes, 9,589 bytes, not a delegation
  for:
  - notes
- id: const
  bytecode: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  has: 000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b11
  says: the signing address sits in the runtime code as a pushed 32-byte constant, at the getter and at both comparisons
  for:
  - action
  - what
- id: compare
  bytecode: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  has: 6001600160a01b03167f000000000000000000000000241a4e0b1b1c9248bfdae99d08a21b803b026b116001600160a01b031614
  says: the recovered address, masked, is compared for equality with that constant; the sequence appears once per
    validate function
  for:
  - evidence-1
  - justification
  - what
- id: getter
  call: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  fn: verifyingSigner()(address)
  is: '0x241A4E0b1b1c9248BFDAe99D08A21b803B026b11'
  says: the deployed code returns that exact address as its verifying signer
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to the precompile at address 0x01 given the frame's remaining
    gas, not a fixed amount
  for:
  - notes
- id: eip191
  bytecode: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed message is built with the personal-sign prefix
  for:
  - notes
- id: sbound
  bytecode: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the signature's s value is bounds-checked against malleability
  for:
  - notes
- id: validate-sel
  selector: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the v0.6-shaped validatePaymasterUserOp is one of the code's functions
  for:
  - what
- id: no-erc1271
  selector: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check exists anywhere in the code
  for:
  - notes
- id: no-setter1
  selector: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  fn: setVerifyingSigner(address)
  absent: true
  says: no function with this selector exists in the code
  for:
  - action
- id: no-setter2
  selector: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  fn: setSigner(address)
  absent: true
  says: no function with this selector exists in the code
  for:
  - action
- id: no-setter3
  selector: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  fn: updateVerifyingSigner(address)
  absent: true
  says: no function with this selector exists in the code
  for:
  - action
- id: signer-code
  code: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: empty
  says: the signing account holds no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: 0
  says: the signing account has never sent a transaction
  for:
  - evidence-2
- id: ep-supported
  call: '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  fn: isSupportedEntryPoint(address)(bool)
  args:
  - '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  is: true
  says: the paymaster serves the canonical v0.6 entry point at that address
  for:
  - evidence-3
  - what
- id: ep-deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc'
  is: 0
  says: the paymaster's gas deposit at that entry point is 0
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5ea140b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An ERC-4337 paymaster, unverified code established by executed probes at the block (a different key''s
    well-formed signature reverts the validation with an empty reason, a malformed one reverts on the length check,
    so only a recovery to the fixed constant approves): its sponsor signature is compared against a signer fixed
    as a code constant, with no setter and no upgradeability. PQ-17, INFORMATIONAL migration notice, impact liveness,
    unfixed: third-party per the PQ-17 rulings and the batch-D ruling''s paymaster exclusion: the user who loses
    the sponsorship is neither the sender nor the signer''s holder and cannot make the paymaster''s key vouch, and
    the deposit at stake is zero (unlike the sibling paymaster card, whose owner-set signer was rotatable by direct
    call). The refuter agreed after 16 checks, tying both probe signatures to their keys. Open: the ownership of
    the about-5-dollar token the contract holds; activity rests on the census lead alone (1 caller, 12 recoveries).'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The constant-key comparison at three code sites, the no-setter resolution and the executed signature probes settle the card; the third-party reason matches the rulings' paymaster exclusion."
  claims: "f1de1ecec48131835bb47b7904b74867883120db142583a5ad4828be755a79f4"
related: []
---

## What happens

This ERC-4337 paymaster approves an operation only when its signature recovers to a fixed signer. The signing address is a constant of its code. If that account takes real code, users lose the sponsorship: the check runs where the signing code cannot vouch. Its entry point gas deposit is 0 today.

## Evidence

- [Its code](https://etherscan.io/address/0xe5ea140b9c5d6985d38332f0b2d39a1456558fdc#code) compares the recovered address with the constant 0x241a4e0b…6b11, which its verifyingSigner getter also returns.
- [The signing account](https://etherscan.io/address/0x241a4e0b1b1c9248bfdae99d08a21b803b026b11) holds no code and has never sent a transaction; an EIP-7702 delegation there would keep working.
- [It serves the canonical v0.6 entry point](https://etherscan.io/address/0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789#code); its gas deposit there is 0.

## Reviewer notes

### Mechanism

During validation of a user operation the entry point calls validatePaymasterUserOp (0xf465c77e); validatePaymasterUserOpWithoutSig (0x682fb5a2) carries the same check for operations without a sender signature. Both build the signed message with the personal-sign prefix over the operation's hash, this contract, the chain id and the gas cost (getHash, 0x80609a2d, builds the same message), split the trailing 65-byte signature off the operation's paymaster data, and recover it with a static call to the ecrecover precompile given the frame's remaining gas. The recovered value is masked to 160 bits and compared for equality with the constant 0x241a4e0b1b1c9248bfdae99d08a21b803b026b11, which sits in the runtime code as a pushed 32-byte immediate at three sites: the verifyingSigner getter and both comparisons. A match approves the operation; anything else refuses it. The signature library has no ERC-1271 branch. The code's pushed 4-byte constants, resolved by name, hold no setter for the signer, and the code is not a proxy, so a different key takes a new deployment. At the pinned block the signing account holds no code and has never sent a transaction, and the paymaster's gas deposit at its entry point is 0, so it sponsors nothing today; depositTo and the owner's withdrawTo keep that state changeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the precompile call is given the frame's remaining gas, not a number (recover check), so nothing fails on activation day with nobody migrating.
- Ruled out: An ERC-1271 path for a signing account that already has code: no such selector anywhere in the code (no-erc1271).
- Ruled out: A stored or replaceable signer: the comparison is against a code immediate, the getter returns the same constant, and no setter selector exists among the code's functions (compare, getter, no-setter1, no-setter2, no-setter3).
- Ruled out: A second path that skips the signature: the other validate function carries the identical comparison against the same constant (compare).
- Ruled out: Already-broken state: the signing account holds no code and has never sent a transaction at the block, so the paymaster works today (signer-code, signer-nonce).
- Ruled out: An upgrade path that could swap in a different key: the tool read the address as a standalone contract with empty upgrade slots, so a new deployment is the only route.

### Questions

- Which token the paymaster holds, and whose it is: the token transfer logs would show; the priced value covers one token.
- How many operations used this paymaster in the 90 days before the block: the dossier has no use data, and the census's counts for this code family (one caller, 12 recoveries in its window) are leads only.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
