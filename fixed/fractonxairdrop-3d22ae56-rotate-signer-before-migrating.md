---
id: fractonxairdrop-3d22ae56-rotate-signer-before-migrating
format: 2
title: FractonX airdrop signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only if a signer moves to real code unprepared; the admin, a live key, can add a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d22ae5648cb6fa9160971f4adc6212dfe6a035e'
  name: FractonXAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x694c6b95dff864d6f616f3b4326adf4f423552b2#code
  proxy_of: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  copies: 2
  family: 41dd754f76f47ee5002f91f46993163d
  upgradeable: 'yes'
  admin: '0xd826e8afa06e85fbdd39168179a9e49feeb32a01'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with setValidSigner, and remove the old one, before a signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  file: contracts/FractonXAirdrop.sol
  line: 125
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: the claim's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  file: contracts/FractonXAirdrop.sol
  line: 127
  has: return _validSigners[signer];
  says: the signature counts only if the recovered address is on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  file: contracts/FractonXAirdrop.sol
  lines:
  - 53
  - 71
  has: SafeERC20Upgradeable.safeTransfer(IERC20Upgradeable(tokenAddr), msg.sender, amount);
  says: after the signature check the claim pays ETH or the token to the caller
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile
  for:
  - what
- id: setter
  source: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  file: contracts/FractonXAirdrop.sol
  lines:
  - 130
  - 135
  has: function setValidSigner(address signer, bool isValid) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role adds or removes signers
  for:
  - action
  - evidence-1
  - justification
- id: admin
  call: '0x3d22ae5648cb6fa9160971f4adc6212dfe6a035e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x22a15393ec07b9cb2e80334f085a00b4769c71df'
  is: 'true'
  says: 0x22a1...71df holds the admin role
  for:
  - action
  - evidence-2
  - justification
- id: adminnonce
  nonce: '0x22a15393ec07b9cb2e80334f085a00b4769c71df'
  is: 178
  says: the admin account has sent 178 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d22ae5648cb6fa9160971f4adc6212dfe6a035e'
  is: '0'
  says: the proxy holds no ETH
  for:
  - what
- id: lifetime
  call: '0x3d22ae5648cb6fa9160971f4adc6212dfe6a035e'
  fn: sinatureLifetime()(uint256)
  is: '0'
  says: the signature lifetime is zero
  for:
  - what
- id: expiry
  source: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  file: contracts/FractonXAirdrop.sol
  lines:
  - 44
  - 49
  has: timestamp2 + sinatureLifetime > block.timestamp,
  says: a claim passes only while the signed time plus the lifetime is after the block's time
  for:
  - what
- id: withdraw
  source: '0x694c6b95dff864d6f616f3b4326adf4f423552b2'
  file: contracts/FractonXAirdrop.sol
  lines:
  - 81
  - 92
  has: external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can withdraw ETH or tokens without a signature
  for:
  - notes
- id: notsigner
  call: '0x3d22ae5648cb6fa9160971f4adc6212dfe6a035e'
  fn: isValidSigner(address)(bool)
  args:
  - '0x22a15393ec07b9cb2e80334f085a00b4769c71df'
  is: 'false'
  says: the admin's own key is not a signer
  for:
  - notes
- id: signers
  logs: '0x3d22ae5648cb6fa9160971f4adc6212dfe6a035e'
  topic: '0xfb13c8f24d8cd5ea4d48d5898d37b71b64d58fa447e5905d2007f0692d874de3'
  from: 18211034
  count: 1
  has: 44915c7a336babb1d429db57253cadc230d8da6c
  says: one SetValidSigner event since deployment, adding 0x44915c7a as a valid signer
  for:
  - what
- id: signercode
  code: '0x44915c7a336babb1d429db57253cadc230d8da6c'
  is: empty
  says: the one listed signer has no code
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
- who: r-3d22ae56, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FractonX airdrop proxy: claim recovers the signer with ECDSA only and pays only addresses on
    _validSigners, with no ERC-1271 path. One SetValidSigner event since deployment (block 18,211,035) lists 0x44915c7a,
    an account without code; none removes it (logs scanned over the whole range). DEFAULT_ADMIN_ROLE and the ProxyAdmin
    belong to one live account, which can call setValidSigner and withdraw without a signature. A migration notice:
    LOW re-rated INFORMATIONAL. The author left two questions; the reader answered the signer list with the logs
    check, and value.usd comes from the scaffold''s priced tokens. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: claim recovers via ECDSA only (FractonXAirdrop.sol:125) and checks _validSigners (127); setValidSigner (130) is admin-only, the admin is a live EOA and a rotation fixes it; no duplicate card."
  claims: "dca00f4ba7679c5f65a5bacc57900f5ff33f53422610a71a24b5697d2dd815b8"
related: []
---

## What happens

This airdrop pays a claim in ETH or tokens when an address on its signer list signs it. A signer whose account moves to real code stops being accepted; an EIP-7702 delegation keeps working. It holds no ETH; its signature lifetime is zero, so only a claim signed with a future time passes.

## Evidence

- [claim](https://etherscan.io/address/0x694c6b95dff864d6f616f3b4326adf4f423552b2#code) recovers the signer with ECDSA and pays only if it is on the list; the admin edits the list with setValidSigner.
- [The proxy](https://etherscan.io/address/0x3d22ae5648cb6fa9160971f4adc6212dfe6a035e#readProxyContract) gives its admin role to 0x22a1...71df, an account that has sent 178 transactions.

## Reviewer notes

### Mechanism

Proxy 0x3d22...035e runs FractonXAirdrop at 0x694c...52b2. claim (lines 33-74) marks (snapshotTime, token, caller) used, requires timestamp/1000 + sinatureLifetime > block.timestamp, and calls _validSignature (lines 108-128): it hashes the claim with the caller, recovers with OpenZeppelin ECDSA (ecrecover, no ERC-1271) and returns _validSigners[signer]. On success it sends ETH with send() or transfers the token to the caller. setValidSigner (lines 130-135) adds or removes signers, DEFAULT_ADMIN_ROLE only; that role is held by 0x22a1...71df, an EOA with nonce 178 that also owns the ProxyAdmin. withdraw (lines 81-92) lets the admin move ETH or tokens out without a signature, so nothing is locked. sinatureLifetime is 0 at the block; the admin can set it with setSignatureLifetime. One SetValidSigner event since deployment (block 18,211,035) adds 0x44915c7a, an account without code; none removes it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch for a signer with code: _validSignature uses ECDSA recover only (line 125), which calls ecrecover.
- Ruled out: Funds locked: withdraw (lines 81-92) lets DEFAULT_ADMIN_ROLE move ETH or tokens out without a signature.
- Ruled out: Path closed for good: sinatureLifetime is 0 but a future-dated signature still passes, and the admin can change it with setSignatureLifetime; the admin is a live EOA.
- Ruled out: Admin's own key as signer: isValidSigner(0x22a1...71df) is false at the block, so the signer list holds other keys or none.
- Ruled out: Copies: runs.tsv lists one direct copy of this code by the same deployer; its address is not in the dossier, so this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
