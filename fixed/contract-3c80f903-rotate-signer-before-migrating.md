---
id: contract-3c80f903-rotate-signer-before-migrating
format: 2
title: Wallet signatures stop when a stored signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The wallet trusts a stored signer role; the owner can grant it to a new key before the signer's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c80f90378ad4ed242d0077f09cf874a7450ab8d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the funds-manager role to a new key and revoke the old one before a signer's account takes real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  fn: isValidSignature(bytes32,bytes)
  says: the wallet's code carries the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: helper
  bytecode: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  has: 169d987463bcc89a07c9d7d9f9f912d22d4019d0
  says: the wallet's code names the ECDSA recovery helper at 0x169d...19d0
  for:
  - evidence-1
  - what
- id: helper-ecrecover
  bytecode: '0x169d987463bcc89a07c9d7d9f9f912d22d4019d0'
  has: 60015afa
  says: the helper calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - what
- id: role-owner
  storage: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  slot: '0xeb1d092da1aed81a8d9a3e9aaae1e92b8d8494d1f3a978701d0b93d88596c4b6'
  is: 1
  says: the owner 0x6b0cac holds the funds-manager role in the wallet's role mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: accepts-role
  call: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1c8aff950685c2ed4bc3174f3472287b56d9517b9c948127319a09a7a36deac8'
  - '0x73eebf81a611136662d65778960c853fdcaf6eca86793ed9cabc30f2195937af78a07e601627da5b4cc80c0ab35f6894da19b4a01759d90c101d9c9dd1c6745d1b'
  is: '0x1626ba7e'
  override:
    '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d':
      stateDiff:
        '0xffa19b49df5eb01e2a7e8640528c14f1b49702324b824306a078c409dea50e5f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a signature from a key granted the funds-manager role returns the ERC-1271 magic value
  for:
  - action
  - evidence-2
  - what
- id: rejects-no-role
  call: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1c8aff950685c2ed4bc3174f3472287b56d9517b9c948127319a09a7a36deac8'
  - '0x73eebf81a611136662d65778960c853fdcaf6eca86793ed9cabc30f2195937af78a07e601627da5b4cc80c0ab35f6894da19b4a01759d90c101d9c9dd1c6745d1b'
  is: '0xffffffff'
  says: the same signature without the role returns the ERC-1271 failure value
  for:
  - evidence-2
  - justification
  - what
- id: setrole-owner
  call: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  data: '0x1c7ef7f99d98d3d08f0062b192694645e127c98e5f96f3bbec331d061acaac3ace2327f9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6b0cac6f8bd60750314f925b1cd1a87ec1ec8fff'
  is: 0x
  says: the owner can call the role setter to grant the funds-manager role to a new key
  for:
  - action
  - evidence-2
  - justification
- id: setrole-denied
  call: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  data: '0x1c7ef7f99d98d3d08f0062b192694645e127c98e5f96f3bbec331d061acaac3ace2327f9000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: a random caller cannot call the role setter
  for:
  - notes
- id: execute-owner
  call: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  data: '0xc728b5ac0000000000000000000000003231cb76718cdef2155fc47b5286d82e6eda273f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000006b0cac6f8bd60750314f925b1cd1a87ec1ec8fff0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b0cac6f8bd60750314f925b1cd1a87ec1ec8fff'
  is: 0x
  says: the owner can call the wallet's execute function to transfer its EURe
  for:
  - evidence-2
- id: owner-slot
  storage: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  slot: '0x1'
  is: '0x0000000000000000000000006b0cac6f8bd60750314f925b1cd1a87ec1ec8fff'
  says: slot 1 holds the owner address 0x6b0cac...8fff
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x6b0cac6f8bd60750314f925b1cd1a87ec1ec8fff'
  is: empty
  says: the owner address has no code at the block
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x6b0cac6f8bd60750314f925b1cd1a87ec1ec8fff'
  min: 1
  says: the owner address has sent transactions
  for:
  - notes
- id: registry-gate
  call: '0xc590353e10a9e0ed5174919204d03cabce9a84ed'
  data: '0xd106e0040000000000000000000000003c80f90378ad4ed242d0077f09cf874a7450ab8d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet's permissions registry allows this account at the block
  for:
  - notes
- id: token-impl
  storage: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006f916c6eaa99073dfafeb7f210235acb6028f437'
  says: the Monerium EURe proxy runs implementation 0x6f916c6e
  for:
  - evidence-3
- id: token-name
  call: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  fn: name()(string)
  is: Monerium EURe
  says: the token at 0x39b8b638 is Monerium EURe
  for:
  - evidence-3
- id: token-recover
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: src/Token.sol
  line: 87
  has: function recover(
  says: Monerium's EURe token has a recover function
  for:
  - evidence-3
  - what
- id: token-system
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: src/Token.sol
  line: 94
  has: ) external onlySystemAccounts returns (uint256) {
  says: only a system account can call recover
  for:
  - notes
- id: token-erc1271
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: src/Token.sol
  line: 100
  has: from.isValidSignatureNow(0xb77c35c892a1b24b10a2ce49b424e578472333ee8d2456234fff90626332c50f, signature),
  says: recover checks the holder's signature over a fixed hash with ERC-1271
  for:
  - evidence-3
  - what
- id: token-burn
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: src/Token.sol
  lines:
  - 104
  - 105
  has: _burn(from, amount); _mint(to, amount);
  says: recover burns the holder's whole EURe balance and mints it to the chosen address
  for:
  - evidence-3
- id: sigcheck
  source: '0x6f916c6eaa99073dfafeb7f210235acb6028f437'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 41
  - 46
  has: abi.encodeCall(IERC1271.isValidSignature, (hash, signature))
  says: SignatureChecker asks a contract signer through ERC-1271 isValidSignature
  for:
  - evidence-3
  - what
- id: eure-balance
  call: '0x3231cb76718cdef2155fc47b5286d82e6eda273f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  is: 455142130651097349433
  says: the wallet holds EURe at the block
  for:
  - evidence-3
- id: owner-not-system
  call: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  fn: isSystemAccount(address)(bool)
  args:
  - '0x6b0cac6f8bd60750314f925b1cd1a87ec1ec8fff'
  is: false
  says: the owner is not a system account of the EURe token
  for:
  - notes
- id: recover-denied
  call: '0x39b8b6385416f4ca36a20319f70d28621895279d'
  fn: recover(address,address,bytes32,uint8,bytes32,bytes32)(uint256)
  args:
  - '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  - '0x6b0cac6f8bd60750314f925b1cd1a87ec1ec8fff'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: 'SystemRole: caller is not a system account'
  says: a random caller cannot run the EURe token's recover
  for:
  - notes
- id: impl-slot
  storage: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the wallet's EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the wallet has no upgradeToAndCall selector
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x3c80f90378ad4ed242d0077f09cf874a7450ab8d'
  fn: upgradeTo(address)
  absent: true
  says: the wallet has no upgradeTo selector
  for:
  - upgradeable
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c80f903, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended EIP-8151 (no unfixed): the wallet
    answers ERC-1271 checks by recovering the signer with ECDSA through helper 0x169d9874 and accepting it only
    when roles[FUNDS_MANAGER_ROLE][signer] is set; the owner 0x6b0cac holds the role and can grant it to a new key
    with setRole (onlyOwner) and can call execute directly. Monerium''s EURe recover calls the wallet''s ERC-1271
    check from a system account. Candidate at bytecode evidence (unverified code). Author and refuter agree; no
    reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the wallet's ERC-1271 check recovers the signer with ECDSA and accepts it only with the funds-manager role; the owner can grant the role with setRole (onlyOwner) and execute directly, so the key is replaceable by a direct call and the amended text covers it (no unfixed); candidate at bytecode evidence; no other card covers this contract."
  claims: "170beb1ef8f9835816ca543d74bad07c4bcb8e2e380cfa145bee485da8d2d0dd"
related: []
---

## What happens

This wallet answers ERC-1271 checks by recovering an ECDSA signer and accepting it only if the signer holds its funds-manager role. If the signer's account takes real code, recovery fails and Monerium's EURe token refuses the wallet until a new key gets the role; an EIP-7702 delegation still works.

## Evidence

- The wallet's [code](https://etherscan.io/address/0x3c80f90378ad4ed242d0077f09cf874a7450ab8d#code) implements ERC-1271 and recovers each signer with ECDSA through a helper library.
- A recovered signer must hold the wallet's [funds-manager role](https://etherscan.io/address/0x3c80f90378ad4ed242d0077f09cf874a7450ab8d#code); the owner holds it and can still call the wallet's execute function to move its EURe.
- Monerium's EURe token's [recover](https://etherscan.io/address/0x6f916c6eaa99073dfafeb7f210235acb6028f437#code) calls the wallet's ERC-1271 check for a contract holder, then burns the wallet's EURe to the chosen address.

## Reviewer notes

### Mechanism

The wallet is a standalone contract (12,281 bytes, unverified, no EIP-1967 implementation slot, no upgrade selector). isValidSignature (selector 0x1626ba7e) first staticcalls the permissions registry 0xc590353e with selector 0xd106e004 for address(this), which reads a bit of the registry's entry for the account; then it delegatecalls helper 0x169d9874 at selector 0x97aba7f9 (recoverSigner(bytes32,bytes)), which parses a 65-byte ECDSA signature and staticcalls the ecrecover precompile (0x01). The recovered address is accepted only when roles[FUNDS_MANAGER_ROLE][signer] at slot 3 is nonzero (the owner 0x6b0cac's slot 0xeb1d09...c4b6 holds 1); otherwise it returns 0xffffffff. setRole (0x1c7ef7f9, role, account, bool) is gated by msg.sender == slot 1 (owner) or ADMIN_ROLE and writes that mapping; transferOwnership (0x4bc853c7) sets slot 2 and acceptOwnership (0x34adc3f4) sets slot 1. execute (0xc728b5ac(address,bytes)) lets the owner call any target, including EURe.transfer. Monerium's EURe token (proxy 0x39b8b638, implementation 0x6f916c6e) recover (src/Token.sol lines 87-108) is restricted to system accounts and calls from.isValidSignatureNow(0xb77c35...c50f, signature), which for a contract calls ERC-1271 isValidSignature (SignatureChecker.sol line 42). The wallet holds 455.14 EURe at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not a proxy: the wallet's code is 12,281 bytes, its EIP-1967 implementation slot is 0, and no upgradeTo/upgradeToAndCall selector is present.
- Ruled out: the signer is live: the owner 0x6b0cac has no code and nonce 1,613 at the block.
- Ruled out: the key can be replaced by a direct call: the role setter (0x1c7ef7f9) from the owner succeeds and from a random caller reverts; the owner's entry in the role mapping is 1.
- Ruled out: the funds are not locked: execute (0xc728b5ac) from the owner calling EURe.transfer succeeds in a call.
- Ruled out: the signer cannot send the checking call: the EURe token's recover is restricted to system accounts (isSystemAccount(owner) is false), and a random caller's recover reverts; the key can still be rotated by the owner's direct call, so the amended text covers the contract.
- Ruled out: the registry gate passes at the block: d106e004 returns true; setting bit 128 of the registry entry makes isValidSignature return the failure value.
- Ruled out: an EIP-7702 delegation is not real code: EIP-8151 still recovers a delegated account; the card says so.
- Ruled out: no other caller of isValidSignature was enumerated (logs not read); the EURe token's recover path is shown by its verified source.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
