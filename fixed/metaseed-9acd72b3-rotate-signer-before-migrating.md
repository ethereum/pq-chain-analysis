---
id: metaseed-9acd72b3-rotate-signer-before-migrating
format: 2
title: Metaseed whitelist minting fails once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist minting stops once the signer's account takes real code; the admin can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  name: Metaseed
  code: verified
  code_url: https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner to replace the whitelist signer with a key whose account has not taken real code before the
  signer's account does.
evidence_level: source
checks:
- id: whitelist-code
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: contracts/Metaseed.sol
  lines:
  - 128
  - 131
  has: if ( Signature.verify(maxAmount, msg.sender, signature) != signer[Phases.WHITELIST] ) revert InvalidSignature();
  says: whitelistMint requires the recovered signature to equal signer[Phases.WHITELIST], else InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-mapping
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: contracts/Metaseed.sol
  line: 43
  has: mapping(Phases => address) public signer;
  says: signer is a public mapping from phase to a stored address
  for:
  - what
- id: payload
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: '@sigpub/signatures-verify/Signature.sol'
  lines:
  - 6
  - 8
  has: bytes32 payloadHash = keccak256(abi.encode(target, amount)); bytes32 messageHash = keccak256(abi.encodePacked("\x19Ethereum
    Signed Message:\n32", payloadHash));
  says: the signed hash covers the caller address and the allowed amount
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: '@sigpub/signatures-verify/Signature.sol'
  line: 15
  has: return ecrecover(messageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: set-signer
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: contracts/Metaseed.sol
  lines:
  - 170
  - 175
  has: function setSigner( Phases _p, address value ) external onlyRole(DEFAULT_ADMIN_ROLE) { signer[_p] = value;
    }
  says: setSigner replaces a stored phase signer and requires DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-role
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 69
  - 72
  has: modifier onlyRole(bytes32 role) { _checkRole(role); _; }
  says: onlyRole checks the caller holds the role before running the function
  for:
  - action
  - evidence-2
  - what
- id: admin-role
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  is: true
  says: 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: payee
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: _payees(uint256)(address)
  args:
  - 1
  is: '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  says: the second payee is 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e, the creator account
  for:
  - admin
- id: admin-code
  code: '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  is: empty
  says: the admin account holds no code at the block
  for:
  - action
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  min: 1
  says: the admin account has sent transactions
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: owner()(address)
  is: '0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb'
  says: owner() is 0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb, a different account
  for:
  - notes
- id: owner-not-admin
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb'
  is: false
  says: the owner() account does not hold DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: set-signer-admin
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  data: '0x2f74c45400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  reverts: false
  says: a setSigner call from the admin account succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-owner
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  data: '0x2f74c45400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb'
  reverts_with: 'AccessControl: account'
  says: a setSigner call from the owner account reverts missing role
  for:
  - notes
- id: signer
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: signer(uint8)(address)
  args:
  - 1
  is: '0x2729a377700e44925873964b232f4025674b284f'
  says: the whitelist signer stored at the block is 0x2729a377700e44925873964b232f4025674b284f
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  slot: '0xf36d6bc9642eb6fb6ee9998b09ce990566df752ab06e11f8de7ab633bbd57b8f'
  is: '0x0000000000000000000000002729a377700e44925873964b232f4025674b284f'
  says: the whitelist signer storage slot holds that address
  for:
  - what
- id: signer-code
  code: '0x2729a377700e44925873964b232f4025674b284f'
  is: empty
  says: the signer account holds no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0x2729a377700e44925873964b232f4025674b284f'
  is: 0
  says: the signer account has sent no transactions
  for:
  - notes
- id: whitelist-open
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: phase(uint8)(bool)
  args:
  - 1
  is: true
  says: the whitelist phase is open at the block
  for:
  - evidence-3
  - what
- id: closed-false
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: phase(uint8)(bool)
  args:
  - 0
  is: false
  says: the closed flag is false at the block
  for:
  - evidence-3
  - what
- id: total-supply
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: totalSupply()(uint256)
  is: 564
  says: 564 tokens exist at the block
  for:
  - notes
- id: signer-probe
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  data: '0xa751a75b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419ad75a7737896129cfd7b860d7e59e8f78da164f7c29bcdbad321a538f7055eb4366c409a3b7179d41aed29e2461617f78715b75ae3cb7969b5f950201f404651b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9669c6bdb5823126b5861d7cedeedf6a2661e880'
  override:
    '0x9acd72b329db822dfd77e88ce8db7016e693c5c8':
      stateDiff:
        '0xf36d6bc9642eb6fb6ee9998b09ce990566df752ab06e11f8de7ab633bbd57b8f': '0x0000000000000000000000009669c6bdb5823126b5861d7cedeedf6a2661e880'
  reverts: false
  says: with the signer slot set to a test key, its signature mints through whitelistMint
  for:
  - what
- id: signer-mismatch
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  data: '0xa751a75b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000419ad75a7737896129cfd7b860d7e59e8f78da164f7c29bcdbad321a538f7055eb4366c409a3b7179d41aed29e2461617f78715b75ae3cb7969b5f950201f404651b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9669c6bdb5823126b5861d7cedeedf6a2661e880'
  reverts_with: '0x8baa579f'
  says: with the stored signer, the same signature reverts InvalidSignature
  for:
  - what
- id: no-1271
  bytecode: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: code-here
  code: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  is: contract
  bytes: 17275
  says: this address runs the deployed contract code itself
  for:
  - notes
- id: public-phase
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: phase(uint8)(bool)
  args:
  - 2
  is: true
  says: the public phase is open at the block
  for:
  - notes
- id: public-price
  call: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  fn: price(uint8)(uint256)
  args:
  - 2
  is: 70000000000000000
  says: public minting costs 0.07 ETH per token
  for:
  - notes
- id: public-mint
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: contracts/Metaseed.sol
  lines:
  - 106
  - 115
  has: function mint( uint amount ) external payable canMint(amount, price[Phases.PUBLIC]) nonReentrant { require(
    phase[Phases.PUBLIC] && !phase[Phases.CLOSED], 'Public mint is not open' ); _safeMint(msg.sender, amount); }
  says: mint is a payable public sale that charges price[Phases.PUBLIC] per token
  for:
  - notes
- id: canmint
  source: '0x9acd72b329db822dfd77e88ce8db7016e693c5c8'
  file: contracts/Metaseed.sol
  lines:
  - 55
  - 62
  has: modifier canMint(uint amount, uint256 p) { uint256 supply = totalSupply(); if (amount > maxPerTx) revert
    InvalidAmount(maxPerTx); if (msg.value != p * amount) revert InvalidOffer(p * amount, msg.value); if (supply
    + amount > MAX_SUPPLY) revert ExceededMaxSupply(); if (msg.sender != tx.origin) revert InvalidSource(); _; }
  says: canMint requires msg.value equal to price times amount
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
- who: r-9acd72b3-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Metaseed 0x9acd72b3: whitelistMint (Metaseed.sol 117-137) requires phase[WHITELIST] true and phase[CLOSED]
    false and reverts InvalidSignature unless Signature.verify(maxAmount, msg.sender, signature) == signer[Phases.WHITELIST]
    (128-131); Signature.verify (Signature.sol 5-15) hashes keccak256(abi.encode(target, amount)) with the eth_sign
    prefix and returns ecrecover. At the block phase[WHITELIST] is true, phase[CLOSED] false, signer[WHITELIST]
    0x2729a377700e44925873964b232f4025674b284f holds no code (nonce 0). setSigner (170-175) is onlyRole(DEFAULT_ADMIN_ROLE);
    0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e holds DEFAULT_ADMIN_ROLE (hasRole true), holds no code, nonce 53;
    setSigner simulated from it succeeds and from a non-admin reverts; owner() 0x2229... cannot call setSigner.
    No ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: whitelistMint (Metaseed.sol 117-137) requires phase[WHITELIST] and not phase[CLOSED] and reverts InvalidSignature unless Signature.verify(maxAmount, msg.sender, signature) == signer[Phases.WHITELIST] (128-131); Signature.verify (Signature.sol 5-15) hashes keccak256(abi.encode(target, amount)) with the eth_sign prefix and returns ecrecover. The whitelist phase is open, the signer account 0x2729...284f holds no code (nonce 0), and setSigner is onlyRole(DEFAULT_ADMIN_ROLE) whose holder 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e holds no code and has nonce 53; setSigner simulated from the admin succeeds, from a non-admin reverts; owner() 0x2229... cannot call setSigner. No ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "41d6cc6a86151612fd8aa40525550a358a9b0d8dce8d6a3495b3171bf9eafbdc"
related: []
---

## What happens

Whitelist minting compares a recovered signature over the caller and amount with a stored signer. The whitelist phase is open, and the admin can replace the signer with setSigner. If the signer's account takes real code, the signature recovers no address and whitelist mints fail until replaced.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code) recovers an ECDSA signature over the caller and allowed amount and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8#code) lets the admin replace the signer; the admin account holds no code and has sent transactions.
- The whitelist phase is open at this block and the signer account holds no code, as [the contract](https://etherscan.io/address/0x9acd72b329db822dfd77e88ce8db7016e693c5c8) shows.

## Reviewer notes

### Mechanism

whitelistMint (Metaseed.sol lines 117-137) requires phase[WHITELIST] and not phase[CLOSED] and reverts InvalidSignature unless Signature.verify(maxAmount, msg.sender, signature) equals signer[Phases.WHITELIST] (lines 128-131). Signature.verify (Signature.sol lines 5-15) hashes keccak256(abi.encode(target, amount)) with the eth_sign prefix and returns ecrecover(messageHash, v, r, s). At the block phase[WHITELIST] is true, phase[CLOSED] is false, and signer[WHITELIST] is 0x2729a377700e44925873964b232f4025674b284f (storage slot 0xf36d6bc9...), an account with no code. Under EIP-8151 ecrecover returns empty output for an account holding real code (an EIP-7702 delegation still recovers), so the compare fails and whitelist mints revert InvalidSignature for every caller until setSigner replaces the key. setSigner (lines 170-175) is onlyRole(DEFAULT_ADMIN_ROLE); at the block 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e holds that role (creator, EOA with no code, nonce 53) and a simulated setSigner call from it succeeds, while owner() 0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb does not hold the role and its call reverts. With the signer slot overridden to a test key, that key's signature over (caller, 1) succeeds through whitelistMint; the same calldata against the stored signer reverts 0x8baa579f. The contract has 564 tokens and no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: the runtime code contains neither 0x1626ba7e nor 0x20c13b0b, and whitelistMint compares the ecrecover result directly with signer[Phases.WHITELIST].
- Ruled out: Not a fixed-gas or sender-gas-limit finding: the ecrecover builtin is called with the compiler's normal gas forwarding and the contract fixes no gas; no replay is claimed.
- Ruled out: Not a signature rechecked after others relied on it: whitelistMint checks the signature and mints in the same call, and the role admin can replace the stored signer without the signer migrating.
- Ruled out: Not an unused implementation: no proxy, this address runs 17,275 bytes of code, totalSupply is 564, and phase[WHITELIST] is true with phase[CLOSED] false at the block.
- Ruled out: The owner() address 0x22291086a1d5ad54e14ad34ac6e335a0ecb159eb does not hold DEFAULT_ADMIN_ROLE and its setSigner call reverts; the creator 0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e holds the role and its setSigner call succeeds.
- Ruled out: Public mint (mint, 0.07 ETH, phase[PUBLIC] true at the block) is a separate paid sale, not the free whitelist quota; airdrop is admin-only.
- Ruled out: The row records no calls in the 90 days to the block, but the whitelist phase is open and the admin key is live, so the path is live, not closed.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
