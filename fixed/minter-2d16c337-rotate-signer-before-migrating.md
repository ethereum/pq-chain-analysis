---
id: minter-2d16c337-rotate-signer-before-migrating
format: 2
title: Minter signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Only breaks if a signer moves its account to real code; the admin can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  name: Minter
  code: verified
  code_url: https://etherscan.io/address/0x2d16c3377e78f7df956d5d2eb297aca3ce28675b#code
  copies: 5
  family: a157e5b668ceda5a8ecf84242d78e0ee
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner before any current signer account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  file: contracts/Minter.sol
  line: 248
  has: address signer = ECDSA.recover(digest, _signature);
  says: verifyTypedDataHash recovers the waitlist voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  source: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  file: contracts/Minter.sol
  line: 250
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered account must hold the stored signer role
  for:
  - evidence-1
  - justification
  - what
- id: private
  source: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  file: contracts/Minter.sol
  line: 159
  has: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), "bad sig");
  says: privateMint requires the waitlist voucher signature
  for:
  - evidence-1
  - what
- id: private2
  source: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  file: contracts/Minter.sol
  line: 214
  has: require(verifyTypedDataHash(domainSeparator, _waitlist, _signature), "bad sig");
  says: privateMintERC20 uses the same waitlist voucher signature check
  for:
  - notes
- id: addsigner
  source: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  file: contracts/Minter.sol
  lines:
  - 97
  - 99
  has: function addSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) { _grantRole(SIGNER_ROLE, _signer);
    }
  says: addSigner lets the admin grant the signer role to a new account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstage
  source: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  file: contracts/Minter.sol
  lines:
  - 126
  - 129
  has: function setStage(Stage _stage) public onlyRole(DEFAULT_ADMIN_ROLE) { stage = _stage; emit ChangeStage(_stage);
    }
  says: setStage lets the admin change the sale stage
  for:
  - evidence-2
  - what
- id: admin
  call: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8'
  is: true
  says: 0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8 holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8'
  is: 101
  says: the admin account has sent 101 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x9939e067aa953211962a9a48469951449e714b26'
  is: true
  says: 0x9939e067aa953211962a9a48469951449e714b26 holds the signer role at the block
  for:
  - action
  - evidence-3
- id: signercode
  code: '0x9939e067aa953211962a9a48469951449e714b26'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
- id: signernonce
  nonce: '0x9939e067aa953211962a9a48469951449e714b26'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-3
- id: stage
  call: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  fn: stage()(uint8)
  is: 0
  says: the sale stage is CLOSED at the block
  for:
  - what
- id: paused
  call: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: erc20addr
  call: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  fn: erc20Address()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the ERC-20 token address is zero at the block
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: tokensupply
  call: '0xea1231fafc6180b249deab8faedec2620dc37bea'
  fn: totalSupply()(uint256)
  is: 0
  says: the token this minter mints has no supply at the block
  for:
  - notes
- id: noproxy
  storage: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: mintercode
  code: '0x2d16c3377e78f7df956d5d2eb297aca3ce28675b'
  is: contract
  bytes: 12227
  says: the address holds 12,227 bytes of contract code at the block
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the EIP-8151 specification keeps recovering an EIP-7702 delegation indicator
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
- who: r-2d16c337, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Minter''s private-mint waitlist check trusts an ECDSA key holding the signer role, and the live
    admin can add a signer and reopen the stage. The study filed the row LOW; a notice that breaks only when that
    key holder moves its own account to real code is INFORMATIONAL under PQ-17, and the refuter agreed on every
    part. The stage is closed at the block and the admin can reopen it, so the card states the dormancy. No correction
    to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: Minter.sol 248-250 recovers the voucher signer and checks SIGNER_ROLE; addSigner and the live admin are read at the block; stage is CLOSED."
  claims: "179a993c8b4c8f84a1a857f5830299426f3f46805850cf57780f91a613fc5e80"
related: []
---

## What happens

Private minting checks a waitlist voucher's ECDSA signer against the signer role. If a signer's account takes real code, vouchers it signed stop passing until the admin adds a new signer; an EIP-7702 delegation still works. The sale is closed at the block, but a live admin account can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x2d16c3377e78f7df956d5d2eb297aca3ce28675b#code) recovers each voucher's signer with ECDSA and requires that account to hold the signer role.
- `addSigner` grants the signer role; the [admin](https://etherscan.io/address/0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8) has no code and can call it and `setStage`.
- The signer role is held by an [account](https://etherscan.io/address/0x9939e067aa953211962a9a48469951449e714b26) with no code that has never sent a transaction.

## Reviewer notes

### Mechanism

verifyTypedDataHash (Minter.sol lines 246-251) hashes the Waitlist struct with EIP-712 and recovers its signer with ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 152); it returns hasRole(SIGNER_ROLE, signer). privateMint (line 159) and privateMintERC20 (line 214) require this check. SIGNER_ROLE is an AccessControl role: addSigner (lines 97-99) grants it and revokeRole revokes it, both restricted to DEFAULT_ADMIN_ROLE. At block 26,438,999 SIGNER_ROLE is held by 0x9939e067aa953211962a9a48469951449e714b26 (no code, nonce 0) and DEFAULT_ADMIN_ROLE by 0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8 (no code, nonce 101); stage is CLOSED (0), paused() is false, and setStage (lines 126-129) is admin-only. No ERC-1271 path exists. Under EIP-8151 a recovered account with real code returns no address, so the recovery fails and the signer's vouchers stop passing until a new signer is added.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: no ERC-1271 path: verifyTypedDataHash compares the recovered address only with hasRole(SIGNER_ROLE, signer) (Minter.sol lines 246-251).
- Ruled out: no fixed gas on the recovery: ECDSA.sol line 152 calls ecrecover directly, so the extra 3,100 gas of EIP-8151 changes the price but not the result for an account with no code; no replay of this address is in the dossier.
- Ruled out: the closed stage is not permanent: DEFAULT_ADMIN_ROLE is held by 0x1c4feaca0468d2d1dc00472d14b2f93b68af4ad8, an account with no code and nonce 101, and setStage is restricted to DEFAULT_ADMIN_ROLE (Minter.sol lines 126-129).
- Ruled out: the signer is set and live: 0x9939e067aa953211962a9a48469951449e714b26 holds SIGNER_ROLE at the block, has no code and has never sent a transaction (nonce 0).
- Ruled out: privateMintERC20 is disabled at the block because erc20Address is the zero address; the admin can set it with setERC20Address (Minter.sol lines 111-114), and privateMint is the signed path in use.
- Ruled out: not a proxy: the EIP-1967 implementation slot is zero and the address holds 12,227 bytes of code; other addresses run the same code, and this card covers this address alone.
- Ruled out: the contract holds no ETH and the token it mints has no supply at the block (call checks); value.usd is 0 and whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
