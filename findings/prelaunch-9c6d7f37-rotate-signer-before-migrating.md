---
id: prelaunch-9c6d7f37-rotate-signer-before-migrating
format: 2
title: Prelaunch must rotate its claim signer before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims only break if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  name: Prelaunch
  code: verified
  code_url: https://etherscan.io/address/0x9c6d7f37dd59d31528426395e86f560ee67a5e91#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7366765efedb7965197f46ffbc8d9eccc78aeb56'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with updateSigner before that signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: payday
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/Prelaunch.sol
  line: 21
  has: _checkWhitelist(msg.sender, maxAmount, nonce, signature);
  says: payday checks the whitelist signature before paying a claim
  for:
  - evidence-1
  - what
- id: pay-transfer
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/Prelaunch.sol
  line: 23
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: payday transfers the set token amount to the caller
  for:
  - what
- id: whitelist
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/WhiteListCustom.sol
  line: 40
  has: 'require(_isValidSignature(dataHash, signature), "Whitelist: INVALID_SIGNATURE");'
  says: a claim reverts with INVALID_SIGNATURE unless the signature check passes
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/WhiteListCustom.sol
  line: 19
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(ECDSA.toEthSignedMessageHash(hash), signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/WhiteListCustom.sol
  line: 20
  has: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/WhiteListCustom.sol
  line: 37
  has: abi.encode("CustomWhiteList", address(this), block.chainid, nonce, user, maxTokensAmount)
  says: the signed message binds the chain, contract, nonce, user and maximum amount
  for:
  - what
- id: ecdsa
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the recovery calls ecrecover and treats an empty result as invalid
  for:
  - evidence-1
  - what
- id: set-signer
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/Prelaunch.sol
  lines:
  - 40
  - 42
  has: function updateSigner(address _signer) external onlyOwner { _changeSigner(_signer); }
  says: updateSigner is owner-only and replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: change-signer
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: contracts/WhiteListCustom.sol
  lines:
  - 55
  - 57
  has: function _changeSigner(address _signer) internal { signer = _signer; }
  says: the helper writes the new address into the signer slot
  for:
  - action
  - evidence-2
  - what
- id: only-owner
  source: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }'
  says: onlyOwner rejects any caller other than owner()
  for:
  - evidence-2
- id: gas
  bytecode: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  has: 51602081039080840390855afa
  says: the ecrecover staticcall is given GAS, not a fixed amount
  for:
  - justification
- id: no-1271
  bytecode: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: signer-set
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  fn: signer()(address)
  is: '0xe9cb21330fec2877d4649feb412ea15b662d916a'
  says: the stored signer at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: signer-slot
  storage: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  slot: '0x1'
  is: '0x000000000000000000000001e9cb21330fec2877d4649feb412ea15b662d916a'
  says: storage slot 1 holds the stored signer and the started flag
  for:
  - what
- id: signer-empty
  code: '0xe9cb21330fec2877d4649feb412ea15b662d916a'
  is: empty
  says: the signer account holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  fn: owner()(address)
  is: '0x7366765efedb7965197f46ffbc8d9eccc78aeb56'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x7366765efedb7965197f46ffbc8d9eccc78aeb56'
  is: empty
  says: the owner is an EOA with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x7366765efedb7965197f46ffbc8d9eccc78aeb56'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-guard
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  fn: updateSigner(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner cannot replace the signer
  for:
  - action
  - evidence-2
  - what
- id: update-ok
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7366765efedb7965197f46ffbc8d9eccc78aeb56'
  reverts: false
  says: the same call simulated from the owner passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: started
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  fn: prelaunchStarted()(bool)
  is: true
  says: the prelaunch is started at the block
  for:
  - evidence-3
  - what
- id: token-set
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  fn: token()(address)
  is: '0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7'
  says: the token to pay claims is set
  for:
  - evidence-3
  - what
- id: token-symbol
  call: '0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7'
  fn: symbol()(string)
  is: unUSD
  says: the set token is unUSD
  for:
  - evidence-3
  - what
- id: token-balance
  call: '0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  is: 0
  says: the contract holds no unUSD at the block
  for:
  - evidence-3
  - what
- id: owner-balance
  call: '0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7366765efedb7965197f46ffbc8d9eccc78aeb56'
  is: 197736301158633372379648454
  says: the owner holds unUSD at the block
  for:
  - notes
- id: probe-foreign
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  data: '0xad9a443c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418d69d2e3091a28c11e2f8a3af7631cbe89c7de32ea300e043d27da0c5116ef5a79efeb36e4e7819945c58b7ed87272b949dcd7fb9547a29846d5e08558369f051b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  reverts_with: 'Whitelist: INVALID_SIGNATURE'
  says: a signature from another key fails the whitelist check
  for:
  - evidence-1
  - what
- id: probe-valid
  call: '0x9c6d7f37dd59d31528426395e86f560ee67a5e91'
  data: '0xad9a443c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418d69d2e3091a28c11e2f8a3af7631cbe89c7de32ea300e043d27da0c5116ef5a79efeb36e4e7819945c58b7ed87272b949dcd7fb9547a29846d5e08558369f051b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc'
  override:
    '0x9c6d7f37dd59d31528426395e86f560ee67a5e91':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000170997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts: false
  says: with the signer slot pointed at a test key, that key's signature passes payday
  for:
  - evidence-1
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
- who: r-9c6d7f37-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Prelaunch 0x9c6d7f37: payday (Prelaunch.sol 17-24) calls _checkWhitelist (WhiteListCustom.sol 26-41),
    which requires prelaunchStarted, user == msg.sender, unused nonce, a hash of the claim fields, and _isValidSignature
    (18-24) recovering with ECDSA.tryRecover over the eth-signed hash and comparing with signer (ECDSA.sol 146-175
    treats address(0) as invalid); probes show a valid signer signature accepted and a foreign one rejected. Stored
    signer 0xe9cb21330fec2877d4649feb412ea15b662d916a holds no code; updateSigner (Prelaunch.sol 40-42) is onlyOwner;
    owner() 0x7366765efedb7965197f46ffbc8d9eccc78aeb56 holds no code, nonce 55; owner simulation of updateSigner
    succeeds, non-owner reverts ''Ownable: caller is not the owner''. prelaunchStarted true, token unUSD 0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7,
    contract holds 0 unUSD; ecrecover staticcall gets GAS; no ERC-1271 selector. PQ-17 migration notice INFORMATIONAL
    fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: payday (Prelaunch.sol 17-24) checks token and limit then calls _checkWhitelist (WhiteListCustom.sol 26-41), which requires prelaunchStarted, user == msg.sender, an unused nonce, a hash of the claim fields, and _isValidSignature (18-24) recovering with ECDSA.tryRecover over the eth-signed hash and comparing with signer; state-override probes show a valid signature from the signer is accepted and a foreign signer rejected. The stored signer 0xE9CB21330fec2877D4649fEb412eA15b662d916A holds no code; updateSigner is onlyOwner; owner() 0x7366765efedb7965197f46ffbc8d9eccc78aeb56 holds no code, nonce 55, and an owner updateSigner simulation succeeds while a non-owner reverts. Prelaunch is started, token is unUSD 0x7CaC7523771CD368f9e90f9f13D92ffA323CC0a7, and the contract holds 0 unUSD. ecrecover staticcall gets GAS; no ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "f76db8bd9649cd93e88404a03b7088d7af6452c0faeb4404298790cc189ddeff"
related: []
---

## What happens

Prelaunch pays whitelisted users unUSD on payday calls signed by its stored signer. The prelaunch is started and the token is set; the contract holds no unUSD at the block. If that signer's account takes real code, claims revert until the owner calls updateSigner; an EIP-7702 delegation still works.

## Evidence

- [Prelaunch](https://etherscan.io/address/0x9c6d7f37dd59d31528426395e86f560ee67a5e91#code) recovers each claim signature with ECDSA and requires the recovered address to equal the stored signer.
- [The stored signer](https://etherscan.io/address/0xE9CB21330fec2877D4649fEb412eA15b662d916A) holds no code at the block, and only the owner can replace it through updateSigner.
- [unUSD](https://etherscan.io/address/0x7CaC7523771CD368f9e90f9f13D92ffA323CC0a7#code) is the set token; the prelaunch is started and the contract holds no unUSD at the block.

## Reviewer notes

### Mechanism

payday (Prelaunch.sol 17-24) checks token set and the caller's limit, then calls _checkWhitelist(msg.sender, maxAmount, nonce, signature). _checkWhitelist (WhiteListCustom.sol 26-41) requires prelaunchStarted, user == msg.sender, an unused nonce, a hash of the claim fields, and _isValidSignature. _isValidSignature (18-24) recovers with ECDSA.tryRecover(toEthSignedMessageHash(hash), signature) and returns true only when error is NoError and recovered == signer; ECDSA.tryRecover (ECDSA.sol 146-175) calls ecrecover and treats address(0) as invalid. On success it records claimed[msg.sender] and transfers token to msg.sender. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so once the signer's account takes real code payday reverts with "Whitelist: INVALID_SIGNATURE" until the owner calls updateSigner (Prelaunch.sol 40-42) via _changeSigner (WhiteListCustom.sol 55-57). At the block prelaunchStarted is true, token is unUSD, signer and owner are EOAs (nonce 0, 55), and the contract holds no unUSD. Probes: a foreign signature reverts INVALID_SIGNATURE; with slot 1 pointed at a test key, that key's signature succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and _isValidSignature compares the recovered address with signer.
- Ruled out: the key not active at the block or a contract: signer() is set, it has no code (nonce 0), and slot 1 holds the same address with the started flag.
- Ruled out: a setter nobody can call: updateSigner is onlyOwner; owner() is an EOA (nonce 55); a non-owner call reverts and the call from the owner passes.
- Ruled out: a direct call without a signature: payday always calls _checkWhitelist (line 21), which requires _isValidSignature (line 40); no other function pays.
- Ruled out: a signature rechecked after another party relied on it (PQ-15): it is checked in the same payday call that pays the claim.
- Ruled out: a fixed gas amount: the ecrecover staticcall is given GAS (bytecode 51602081039080840390855afa), not a constant budget.
- Ruled out: a break under EIP-8151 with nobody migrating: the extra recovery gas is paid by the caller and no gas limit is fixed in the code.
- Ruled out: wrong code or an unused address: this address runs the verified Prelaunch code itself (no proxy), the recovery and compare are compiled into it, and the prelaunch is started with token and signer set; the dossier lists no copies.
- Ruled out: the zero token balance closes nothing: the prelaunch is started and the owner holds unUSD at the block.
- Ruled out: a second rated issue: the dossier has no replay or failing transaction, and the code fixes no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
