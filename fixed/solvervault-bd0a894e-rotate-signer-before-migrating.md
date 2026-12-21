---
id: solvervault-bd0a894e-rotate-signer-before-migrating
format: 2
title: SolverVault's signer and admin keys must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Each check fails only once the signer's or the admin's account takes real code; both keys can be
  replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  name: SolverVault
  code: verified
  code_url: https://etherscan.io/address/0x057c47b5550b4a5db3d6b43f3d264135b5f76b27#code
  proxy_of: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  copies: 4
  family: f2d6dbad3cf0b59e3e1f7ce70695ba42
  upgradeable: 'yes'
  admin: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
value:
  usd: 30416
  whose: operator
  basis: held
activity:
  txs_90d: 2576
impact: liveness
action: Before either account takes real code, rotate the signer through SignerRegistry and have its Safe replace
  the admin with setAdmin.
evidence_level: source
checks:
- id: gw-src
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  line: 203
  has: require(gasWallets[msg.sender], 'Not gas wallet');
  says: execute accepts calls only from whitelisted gas wallets
  for:
  - what
- id: verify-src
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  line: 262
  has: require(ECDSA.recover(digest, signature) == signer, 'Bad signature');
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setter
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  lines:
  - 289
  - 291
  has: function setSigner(address _signer) external onlyOwner { _setSigner(_signer);
  says: the vault's owner replaces the signer with setSigner
  for:
  - justification
  - what
- id: inventory
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  line: 24
  has: Holds market-making inventory on one EVM chain.
  says: the vault holds the operator's market-making inventory
  for:
  - whose
- id: signer
  call: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  fn: signer()(address)
  is: '0xf8221a35d90558fedfeeb7272f8b8cc34d38cb6f'
  says: the stored signer is 0xf822...cb6f
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xf8221a35d90558fedfeeb7272f8b8cc34d38cb6f'
  is: empty
  says: the signer has no code, so its signatures recover today
  for:
  - evidence-1
  - what
- id: owner
  call: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  fn: owner()(address)
  is: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  says: the vault's owner is SignerRegistry 0x1612...8fde
  for:
  - justification
  - what
- id: reg-targets
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: targets()(address[])
  is:
  - '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  says: SignerRegistry's only target is this vault
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reg-install
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 285
  has: ISignerTarget(_targets[i]).setSigner(newSigner);
  says: rotations and owner settings install the signer on every target
  for:
  - action
  - evidence-2
  - justification
  - what
- id: by-owner
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 192
  has: function setSignerByOwner(address newSigner) external onlyOwner nonReentrant {
  says: the registry's owner sets a signer without admin signatures
  for:
  - action
  - evidence-3
  - justification
- id: reg-owner
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: owner()(address)
  is: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  says: SignerRegistry's owner is the Safe 0x36bb...fd6f
  for:
  - action
  - evidence-3
- id: safe-threshold
  call: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 owner approvals
  for:
  - evidence-3
- id: safe-owners
  call: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  fn: getOwners()(address[])
  is:
  - '0x0a3bfacee82650fd7e538829842aae97c40c8bb2'
  - '0x749b50a054fe23b497f10850239e50335247f030'
  - '0x9920c45570dc76acb48b215308b7d3791e3518ce'
  says: the Safe has three owners
  for:
  - notes
- id: by-owner-call
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  from: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  data: '0xdeabfe46000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: setSignerByOwner called from the Safe succeeds at the block
  for:
  - action
  - evidence-3
  - justification
- id: rescue-call
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  from: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  data: '0x1cff79cd000000000000000000000000bd0a894e8f8919be0b9eb0f034d1db4e1ac415cf000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000648671d23b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000036bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f00000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe runs the vault's rescue of 1 wei through the registry's execute
  for:
  - notes
- id: tx-rot
  tx: '0xa1dae8034299218c9f035ecabb6453a3136c7e15f8d308519714e7ad929acdc9'
  to: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  ok: true
  says: a rotate call to SignerRegistry, sent by its gas wallet, succeeded
  for:
  - action
  - evidence-2
- id: rot-log
  logs: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  topic: '0x9eaa897564d022fb8c5efaf0acdb5d9d27b440b2aad44400b6e1c702e65b9ed3'
  from: 26427574
  to: 26427574
  count: 1
  has: f8221a35d90558fedfeeb7272f8b8cc34d38cb6f
  says: in that block the vault logged SignerSet for the current signer
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  is: '647693376342180008'
  says: the vault holds about 0.648 ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  is: '23341170445'
  says: the vault holds 23,341.170445 USDC
  for:
  - whose
- id: reg-nonce
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: nonce()(uint256)
  is: 5
  says: SignerRegistry has applied rotations up to nonce 5
  for:
  - notes
- id: ivs-src
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  lines:
  - 136
  - 137
  has: if (err != ECDSA.RecoverError.NoError || !_isTrustedSigner(recovered)) return 0xffffffff;
  says: isValidSignature vouches only when the recovered address is trusted
  for:
  - evidence-1
  - what
- id: trusted-src
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  line: 181
  has: return _adminFlag(o, account) == 1 && _adminFlag(o, address(0)) == 0;
  says: a trusted key is an admin of the owner, SignerRegistry
  for:
  - evidence-1
  - what
- id: ivs-live
  call: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0xffffffff'
  says: isValidSignature answers at the block, refusing an empty signature
  for:
  - notes
- id: admin
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: isAdmin(address)(bool)
  args:
  - '0x9920c45570dc76acb48b215308b7d3791e3518ce'
  is: true
  says: 0x9920...18ce is an admin of SignerRegistry
  for:
  - evidence-1
  - what
- id: admin-count
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: adminCount()(uint256)
  is: 1
  says: SignerRegistry has one admin
  for:
  - what
- id: admin-zero
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  fn: isAdmin(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: isAdmin(0) is false, so the vault trusts the registry's admins
  for:
  - what
- id: admin-code
  code: '0x9920c45570dc76acb48b215308b7d3791e3518ce'
  is: empty
  says: the admin has no code, so its signatures recover today
  for:
  - evidence-1
- id: set-admin
  source: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  file: contracts/signerRegistry/SignerRegistry.sol
  line: 212
  has: function setAdmin(address admin, bool allowed) external onlyOwner {
  says: the registry's owner adds or removes admins
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-admin-call
  call: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
  from: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  data: '0x4b0bddd2000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: setAdmin called from the Safe succeeds at the block
  for:
  - action
  - evidence-3
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for a recovered account with real code; a delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bd0a894e-rot-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SolverVault proxy (4 addresses): execute (gas wallets only) requires an ECDSA signature from
    the stored signer 0xf822...cb6f; isValidSignature vouches only for messages recovering to SignerRegistry''s
    admin 0x9920...18ce. Neither has code. The signer rotates through SignerRegistry (rotate, or setSignerByOwner
    from its 2-of-3 Safe); the Safe replaces the admin with setAdmin and can rescue funds. Operator inventory (~0.648
    ETH, 23,341 USDC). LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected that the isValidSignature admin check
    was missing; the author added it; the same refuter agreed.'
related: []
---

## What happens

SolverVault runs a gas wallet's execute only if an ECDSA signature recovers to its stored signer, and its isValidSignature vouches only for messages signed by SignerRegistry's admin. If either account takes real code it is refused until replaced; an EIP-7702 delegation keeps working.

## Evidence

- [execute and isValidSignature](https://etherscan.io/address/0x057c47b5550b4a5db3d6b43f3d264135b5f76b27#code) need ECDSA recovery to the stored signer, or to SignerRegistry's admin; neither asks that account.
- [A rotation](https://etherscan.io/tx/0xa1dae8034299218c9f035ecabb6453a3136c7e15f8d308519714e7ad929acdc9) sent through SignerRegistry installed the current signer on this vault in block 26,427,574.
- SignerRegistry's owner, [a 2-of-3 Safe](https://etherscan.io/address/0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f), can set the signer with setSignerByOwner and replace the admin with setAdmin.

## Reviewer notes

### Mechanism

The proxy delegates to SolverVault 0x057c47b5...6b27. execute (lines 194-223) is open to gas wallets (line 203) and _verify (lines 260-263) requires ECDSA.recover(digest, signature) == signer; ECDSA.recover calls ecrecover. isValidSignature (lines 132-139) recovers a plain-text message's signature with tryRecover and returns 0x1626ba7e only if _isTrustedSigner (lines 177-182) accepts it: the owner itself, or an address the owner's isAdmin calls true while isAdmin(0) is false. SignerRegistry, the owner, has one admin, 0x9920c45570dc76acb48b215308b7d3791e3518ce, without code. Neither check asks the account by code size or ERC-1271, so under EIP-8151 a key whose account has real code is refused; a delegated account still recovers. The vault's setSigner (lines 289-291) is owner-only; the registry installs signers through rotate (admin signatures plus the new key's AcceptSigner, relayed by a gas wallet) or setSignerByOwner from its Safe 0x36bb43be...fd6f (threshold 2), and replaces admins with setAdmin; both owner calls succeed from the Safe at the block. Funds do not wait on either key: the Safe runs the vault's rescue through the registry's execute, which succeeds at the block for 1 wei.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a signed shortcut beside a direct call: the signer cannot send execute itself, only whitelisted gas wallets can, so the signature gates the gas wallet's act; this is a stored key, not a lost shortcut.
- Ruled out: locked funds: rescue is owner-only, and the Safe reaches it through SignerRegistry's execute (a call for 1 wei succeeds at the block); that execute refuses setSigner, renounceOwnership, upgradeToAndCall with data and moving a target out, not rescue.
- Ruled out: isValidSignature (lines 132-139) vouches for plain-text messages and moves no funds; who relies on its answers is not shown here. The registry's own use of the same admin key is filed as signerregistry-1612c1db-rotate-signer-before-migrating.
- Ruled out: a gas failure with nobody migrating: replays of executes revert under EIP-8151 alone at their gas wallet's limit; that is the separate row sender-gas-limits for this address (card solvervault-bd0a894e-sender-gas-limits), not folded here.
- Ruled out: other addresses of this code: the dossier says four addresses run it but lists none; this card reads only this address, the one target of SignerRegistry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
