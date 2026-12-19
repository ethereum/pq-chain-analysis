---
id: badges1155-04dfce4c-rotate-signer-before-migrating
format: 2
title: Badge claims fail if the stored signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the admin can set a new signer with setSignerAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  name: Badges1155
  code: verified
  code_url: https://etherscan.io/address/0x04dfce4c65af6aba4aac907fcf6435454612786b#code
  copies: 8
  family: dc9667be19efe09942e994ee26ea359a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the backend signer key's account takes real code, set a new signer key with setSignerAddress.
evidence_level: source
checks:
- id: ecdsa
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: contracts/Badges1155.sol
  lines:
  - 69
  - 73
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: claimBadge hashes the caller and badge id and recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: contracts/Badges1155.sol
  line: 74
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: the recovered signer must equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: contracts/Badges1155.sol
  lines:
  - 77
  - 80
  has: _mint(msg.sender, badgeId, 1, "");
  says: a valid claim marks the badge claimed and mints one to the caller
  for:
  - what
- id: ozzero
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: setter
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: contracts/Badges1155.sol
  lines:
  - 57
  - 59
  has: function setSignerAddress(address _signerAddress) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin role holder replaces the signer key
  for:
  - action
  - evidence-2
  - justification
- id: backend
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: contracts/Badges1155.sol
  line: 17
  has: Backend signs claim permissions
  says: the source says the team's backend signs claims
  for:
  - action
- id: signer
  call: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: the stored signer key is set
  for:
  - what
- id: signercode
  code: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  is: empty
  says: the signer key's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  is: 0
  says: the signer key's account has sent no transaction
  for:
  - notes
- id: admin
  call: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 'true'
  says: the deployer holds the admin role
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the deployer is an account with an EIP-7702 delegation
  for:
  - action
  - evidence-2
  - justification
- id: adminnonce
  nonce: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 292
  says: the deployer has sent 292 transactions
  for:
  - notes
- id: creation
  tx: '0xb19d581b6295588cdffdf4f45db1d7f8ef9529c7b9cea7beec830f6085808273'
  ok: true
  says: the deployer's transaction that created this contract
  for:
  - evidence-2
- id: minter
  call: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 'true'
  says: the deployer holds the minter role
  for:
  - notes
- id: signerminter
  call: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1b4b46351887d8426e406782055a10dd902d74ae'
  is: 'false'
  says: the signer key holds no minter role
  for:
  - notes
- id: signeradmin
  call: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1b4b46351887d8426e406782055a10dd902d74ae'
  is: 'false'
  says: the signer key holds no admin role
  for:
  - notes
- id: directmint
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: contracts/Badges1155.sol
  lines:
  - 88
  - 92
  has: onlyRole(MINTER_ROLE)
  says: a minter mints by a direct call, without a claim record
  for:
  - notes
- id: no1271
  bytecode: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  has: 631626ba7e
  absent: true
  says: the runtime never pushes the ERC-1271 selector
  for:
  - notes
- id: nopause
  selector: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  fn: paused()
  absent: true
  says: the contract has no paused() function
  for:
  - notes
- id: ecrecover
  source: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a Solidity ecrecover call with all remaining gas
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: proxy
  code: '0x04dfce4c65af6aba4aac907fcf6435454612786b'
  is: contract
  bytes: 7375
  says: the address holds the contract's own 7,375-byte runtime
  for:
  - notes
- id: copy1
  call: '0x6c9081f10751575b551597d05da5c730b7677364'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: another badge contract uses the same signer key
  for:
  - notes
- id: copy3
  call: '0x6580c409583fc08681dbdc73997810760f6555c2'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: another badge contract uses the same signer key
  for:
  - notes
- id: copy4
  call: '0x099b29563b09ed848591fa13e231389e6417c518'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: another badge contract uses the same signer key
  for:
  - notes
- id: copy5
  call: '0x92ab838e43fdc7618272e327172a2acf46f3275f'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: another badge contract uses the same signer key
  for:
  - notes
- id: copy6
  call: '0x53d188fb9013b02fbf9619c25141972fc5b34ba4'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: another badge contract uses the same signer key
  for:
  - notes
- id: copy7
  call: '0x65574ea4d707adad36811da5a39145150663a041'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: another badge contract uses the same signer key
  for:
  - notes
- id: copy8
  call: '0xf34ddccd976b5ea9d52cda9184a80709eb1ba80e'
  fn: signerAddress()(address)
  is: '0x1b4b46351887d8426e406782055a10dd902d74ae'
  says: another badge contract uses the same signer key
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
- who: r-04dfce4c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Badges1155 0x04dfce4c is a standalone ERC-1155 contract. claimBadge hashes msg.sender and badgeId,
    recovers the signer with OZ ECDSA.recover (which reverts on a zero recovery) and requires it to equal the stored
    signerAddress 0x1b4b...74ae. At block 26438999 that signer has no code and nonce 0. setSignerAddress is DEFAULT_ADMIN_ROLE
    only. The deployer 0x6759...1b0f is an EIP-7702-delegated account with nonce 292, holds the admin and minter
    roles, and created this contract in block 24194427. There is no pause, so claims are live while the signer is
    set. The contract has no ERC-1271 path, and the signer key holds no role. Rated INFORMATIONAL migration notice,
    PQ-17 rotate-signer-before-migrating. Seven other copies from the same deployer return the same signer. The
    refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live ECDSA-only badge claims, a stored signer and an admin rotation path; PQ-17 fits, and no duplicate is filed."
  claims: "8cb28b279dd4c96a9f545760d6723c4959c8722563e8a0b81f82e1de12beb6bd"
related: []
---

## What happens

This badge contract mints a badge to a caller that shows an ECDSA signature of its address and badge id by one stored signer key, which is set at the block. If that key's account takes real code, every claim fails; an EIP-7702 delegation keeps working.

## Evidence

- [claimBadge](https://etherscan.io/address/0x04dfce4c65af6aba4aac907fcf6435454612786b#code) recovers the signer of the caller's address and badge id with ECDSA and requires it to equal signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x04dfce4c65af6aba4aac907fcf6435454612786b#code) replaces the key; the [deployer](https://etherscan.io/address/0x6759a93330364a4fbb7f3c4c67874360881c1b0f), an account with an EIP-7702 delegation, holds the admin role.

## Reviewer notes

### Mechanism

claimBadge(badgeId, signature) requires hasClaimed[msg.sender][badgeId] to be false, hashes msg.sender and badgeId with the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal the stored signerAddress. It then marks the claim and mints one badge to the caller. OpenZeppelin tryRecover returns InvalidSignature when ecrecover gives the zero address, and recover reverts with ECDSAInvalidSignature, so a signer whose account has real code makes every claim revert. signerAddress is 0x1b4b...74ae at the block, an account without code that has sent no transaction. setSignerAddress is restricted to DEFAULT_ADMIN_ROLE; the deployer 0x6759...1b0f, which holds that role and the minter role, is an account with an EIP-7702 delegation that has sent 292 transactions. The contract has no pause, so claims are open while the signer is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: claimBadge recovers with ECDSA only, and the runtime has no isValidSignature selector push.
- Ruled out: the same act by the signer key directly: the signer key holds neither the minter nor the admin role; a minter can mint by a direct call, but that is a different act paid by the minter and not recorded as a claim.
- Ruled out: an unused implementation: this is a standalone contract, not a proxy target, with its own signer and admin set at the block.
- Ruled out: a gas budget fixed in code: ecrecover is called from Solidity with all remaining gas.
- Ruled out: other copies: 0x6c90...7364, 0x6580...55c2, 0x099b...c518, 0x92ab...275f, 0x53d1...4ba4, 0x6557...a041 and 0xf34d...a80e answer signerAddress with the same key; each is a separate contract with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
