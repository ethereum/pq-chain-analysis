---
id: plagueshareholders-0f729b59-signer-upgrade-only
format: 2
title: Plague Shareholders stop minting if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the signer takes real code, holders cannot mint or move; they cannot make it vouch, and only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f729b59358cb3f45b50e4a828644925acfe291f'
  name: PlagueShareholders
  code: verified
  code_url: https://etherscan.io/address/0xf7c8c299460c717c47ba64410d277d7a63e7bbdf#code
  proxy_of: '0xf7c8c299460c717c47ba64410d277d7a63e7bbdf'
  copies: 1
  upgradeable: 'yes'
  admin: '0xea9b1ed511632e48ddd3e5a231cd2f5f3a3a4a9b'
value:
  usd: 1022
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the proxy to an implementation with a new signer before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xf7c8c299460c717c47ba64410d277d7a63e7bbdf'
  file: contracts/PlagueShareholders.sol
  line: 301
  has: return ECDSA.recover(_hashTypedDataV4(_digest), _signature.v, _signature.r, _signature.s);
  says: the signature is recovered with ECDSA only, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: mint-check
  source: '0xf7c8c299460c717c47ba64410d277d7a63e7bbdf'
  file: contracts/PlagueShareholders.sol
  line: 128
  has: if (signedBy != _signer) revert InvalidSignature();
  says: mint reverts unless the recovered address is the signer
  for:
  - evidence-1
  - what
- id: immutable
  source: '0xf7c8c299460c717c47ba64410d277d7a63e7bbdf'
  file: contracts/PlagueShareholders.sol
  line: 42
  has: address private immutable _signer;
  says: the signer is fixed in the implementation's code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0xf7c8c299460c717c47ba64410d277d7a63e7bbdf'
  file: contracts/PlagueShareholders.sol
  line: 287
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can authorise an upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0f729b59358cb3f45b50e4a828644925acfe291f'
  fn: plagueSigner()(address)
  is: '0xe4ddf29e2288e4eE546403C06F6C66180119404b'
  says: the signer this proxy uses is 0xe4dd...404b
  for:
  - what
- id: signer-eoa
  code: '0xe4ddf29e2288e4ee546403c06f6c66180119404b'
  is: empty
  says: the signer's account holds no code
  for:
  - what
- id: owner
  call: '0x0f729b59358cb3f45b50e4a828644925acfe291f'
  fn: owner()(address)
  is: '0xeA9B1Ed511632e48dDD3E5A231cd2f5F3A3a4a9b'
  says: the proxy's owner is 0xeA9B...a4a9b
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xea9b1ed511632e48ddd3e5a231cd2f5f3a3a4a9b'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: supply-then
  call: '0x0f729b59358cb3f45b50e4a828644925acfe291f'
  fn: nextTokenId()(uint256)
  is: 676
  at: 24501220
  says: the next token id was 676 at block 24,501,220
  for:
  - what
- id: supply-now
  call: '0x0f729b59358cb3f45b50e4a828644925acfe291f'
  fn: nextTokenId()(uint256)
  is: 676
  says: the next token id is still 676 at the pinned block, so nothing was minted in between
  for:
  - what
- id: "who-sends"
  source: "0xf7c8c299460c717c47ba64410d277d7a63e7bbdf"
  file: "contracts/PlagueShareholders.sol"
  lines: [119, 126]
  has: "keccak256(abi.encode(_MINT_HASH, msg.sender, shares"
  says: "mint is external and the signed hash names its sender: the holder sends it"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0xf7c8c299460c717c47ba64410d277d7a63e7bbdf"
  file: "contracts/PlagueShareholders.sol"
  line: 171
  has: "function withdrawAll(address payable to) external onlyOwner {"
  says: "the owner withdraws the whole ETH balance"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f729b59, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Plague Shareholders stop minting if the signer''s account takes real code. The contract mints and
    moves its shareholder tokens only when one fixed signer signs with ECDSA. That signer has no code, and only
    an owner upgrade can replace it. If it takes real code, mint and move stop. No token was minted after block
    24,501,220. Filed INFORMATIONAL PQ-17 (signer-upgrade-only), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers via ECDSA and requires signedBy == immutable _signer (PlagueShareholders.sol:128,42), replaceable only by owner upgrade (line 287); all checks ok."
  claims: "f936d67fb8ffc497e7d5c0c41bfb47fed72748eac2ab7c9c719b9a87e3abf25b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders send the key's signature and lose the mint or move; _signer is immutable; only an owner upgrade changes it; they cannot make the key vouch"
  claims: "a79e8c7f7452fecf2b616d8ff61ed215520e59366fd8e793fc18871d9c3e34af"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders send the key's signature and lose the mint or move; _signer is immutable; only an owner upgrade changes it; they cannot make the key vouch"
  claims: "d928ec5228a952ec80d095e2328a180e2a7b85977285a7b85cabb1b2f970755c"
related: []
---

## What happens

The contract mints and moves its shareholder tokens only when one fixed signer signs with ECDSA. If its account takes real code, holders cannot mint or move and cannot make it vouch; only an owner upgrade replaces it. No token was minted after block 24,501,220.

## Evidence

- [mint](https://etherscan.io/address/0xf7c8c299460c717c47ba64410d277d7a63e7bbdf#code) recovers the signer with ECDSA and rejects any other address; there is no ERC-1271 call.
- [The signer](https://etherscan.io/address/0xf7c8c299460c717c47ba64410d277d7a63e7bbdf#code) is an immutable of the implementation, and only the owner can authorise an upgrade.

## Reviewer notes

### Mechanism

mint (lines 119-140) and move (142-160) call _recoverSigner (299-302), which is ECDSA.recover over the EIP-712 digest, and revert InvalidSignature unless the result equals _signer. _signer is an immutable set in the implementation's constructor (lines 42, 78-80), so no function replaces it; the proxy's owner can point the UUPS proxy at a new implementation (_authorizeUpgrade, line 287, onlyOwner). The recovered address is never asked through ERC-1271. Under EIP-8151 a signer account that takes real code recovers nothing, so both functions revert until an upgrade. nextTokenId has been 676 since block 24,501,220, the last recovery the study saw; the contract holds ETH (mint fees) that the owner takes with withdraw/withdrawAll, which need no signature. Amended text: holders send the key's signature and lose their mint or move when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The owner can upgrade the proxy: an update path, not a direct replacement of the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recoverSigner has none (lines 299-302).
- Ruled out: a mint or move that skips the signature: both revert unless signedBy equals _signer (lines 128, 153); the owner has no other mint.
- Ruled out: ETH locked: withdraw and withdrawAll are onlyOwner and need no signature (lines 164-177).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
