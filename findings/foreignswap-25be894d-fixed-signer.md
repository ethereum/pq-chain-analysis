---
id: foreignswap-25be894d-fixed-signer
format: 2
title: Snapshot claims stop for good if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; nobody can replace that key afterwards.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  name: ForeignSwap
  code: verified
  code_url: https://etherscan.io/address/0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9#code
  copies: 3
  family: de6376b5874b2ddd138ab87c8e9650e0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  file: home/adam/axion-rnb/contracts/ForeignSwap.sol
  line: 126
  has: return ECDSA.recover(messageHash, signature) == signerAddress;
  says: the claim signature must recover with ECDSA to the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  file: home/adam/axion-rnb/contracts/ForeignSwap.sol
  lines:
  - 152
  - 155
  has: check(amount, signature)
  says: claimFromForeign requires the signature check before it mints and stakes
  for:
  - what
- id: setonce
  source: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  file: home/adam/axion-rnb/contracts/ForeignSwap.sol
  line: 67
  has: signerAddress = _signer;
  says: init writes the signer, the only write of signerAddress in the source
  for:
  - evidence-1
  - justification
  - what
- id: renounce
  source: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  file: home/adam/axion-rnb/contracts/ForeignSwap.sol
  line: 78
  has: renounceRole(SETTER_ROLE, _msgSender());
  says: init gives up the setter role of its caller
  for:
  - evidence-2
- id: nosetter
  call: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x61c92169ef077349011ff0b1383c894d86c5f0b41d986366b58a6cf31e93beda'
  is: 0
  says: no account holds SETTER_ROLE at the block
  for:
  - evidence-2
  - justification
  - what
- id: noadmin
  call: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: no account holds the admin role that could grant SETTER_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: tryinit
  call: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  fn: init(address,uint256,uint256,uint256,address,address,address,address,uint256,uint256)()
  args:
  - '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  - 1
  - 1
  - 1
  - '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  - '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  - '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  - '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  - 1
  - 1
  from: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  reverts_with: Caller is not a setter
  says: init called again, even by the signer, reverts for lack of the setter role
  for:
  - evidence-2
  - what
- id: trygrant
  call: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  fn: grantRole(bytes32,address)()
  args:
  - '0x61c92169ef077349011ff0b1383c894d86c5f0b41d986366b58a6cf31e93beda'
  - '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  from: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  reverts_with: sender must be an admin to grant
  says: granting the setter role reverts because no admin exists
  for:
  - evidence-2
  - what
- id: signer
  call: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  fn: signerAddress()(address)
  is: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - what
- id: mint
  call: '0x7d85e23014f84e6e21d5663acd8751bef3562352'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  is: true
  says: the contract still holds the minter role of the Axion token it mints
  for:
  - what
- id: live
  call: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  fn: claimFromForeign(uint256,bytes)(bool)
  args:
  - 1000000000000000000000
  - '0x84cf8c0a997d74f4667d575308157002d52cd7463f14d03390e3e4e514e3be064edde73b37e79867823066ae103d70f22c7576206f76d62846875f75359ee7a81b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: with a test key as signer, a signed claim succeeds at the block, so the path is open
  for:
  - what
- id: claimable
  call: '0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9'
  fn: getUserClaimableAmountFor(uint256)(uint256,uint256)
  args:
  - 1000000000000000000000
  is:
  - 0
  - 1000000000000000000000
  says: a claim now gives the claimant 0 and the whole amount to the auction and pool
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
- who: r-25be894d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ForeignSwap: claims need an ECDSA signature of signerAddress, set in init, which also renounced
    the setter role; nobody holds SETTER_ROLE or the admin role at the block and init and grantRole attempts revert,
    so the key cannot be replaced. Moved by the author from rotate-signer-before-migrating to fixed-signer. Claim
    path open (2,078 claimants; a test-signed claim passes). Migration notice, PQ-17, INFORMATIONAL; action and
    project left empty since the key holder is not established. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check (ForeignSwap.sol:126) needs ECDSA to recover signerAddress, set only in init (67); init and grantRole revert at the block; a signed claim with an overridden signer succeeds: live"
  claims: "411eb446d23a360cb3136af6d6b96e21605c68867632416a2649c709e743996e"
related: []
---

## What happens

ForeignSwap mints snapshot claims only when its stored signer signs the amount. That key was set once and no role is left to change it. If its account takes real code, every claim fails; an EIP-7702 delegation still works. Today a claim gives the claimant nothing; all goes to the auction and pool.

## Evidence

- [check](https://etherscan.io/address/0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9#code) accepts a claim only if ECDSA recovers the stored signerAddress, which only init sets.
- [init](https://etherscan.io/address/0x25be894d8b04ea2a3d916fec9b32ec0f38d08aa9#code) renounces the setter role; no account holds it or its admin role.

## Reviewer notes

### Mechanism

claimFromForeign (lines 147-186) requires check(amount, signature) (lines 152-155), which hashes (amount, msg.sender) and requires ECDSA.recover to equal signerAddress (line 126). OpenZeppelin's ECDSA.recover calls ecrecover only (ECDSA.sol line 64), with no ERC-1271 path. signerAddress is written only in init (line 67), which is onlySetter and renounces SETTER_ROLE at its end (line 78). At the block SETTER_ROLE and its admin role (0x00) have no members, so init and grantRole revert, and there is no upgrade path. The signer 0x849d89ff... is an account without code (nonce 44). The contract is still a minter of the AXN token, and a claim with a valid signature (signer slot replaced by a test key) succeeds at the block. Because more than 350 days have passed since start, getClaimableAmount gives the claimant amountOut 0 and the whole amount is minted to the auction and big pay day pool. 2,078 of 183,035 snapshot addresses have claimed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a setter or role that could replace the key: signerAddress is written only at line 67; SETTER_ROLE and DEFAULT_ADMIN_ROLE have 0 members; init and grantRole revert.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.recover only calls ecrecover.
- Ruled out: a closed path: the contract still holds the token's minter role and a signed claim succeeds at the block with the signer slot overridden.
- Ruled out: copies run by proxies: the run table shows none running by proxy, delegate or EIP-7702 delegation; no copy addresses are listed in the data.
- Ruled out: a rated issue: claimants hold an unspent voucher they have not acted on, so this is a notice, not a signature rechecked later; no fixed gas amount is given to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
