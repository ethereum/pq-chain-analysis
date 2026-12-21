---
id: sappysouls-3d3ad7b0-rotate-signer-before-migrating
format: 2
title: Sappy Souls claim signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the signer moves to real code unprepared; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  name: SappySouls
  code: verified
  code_url: https://etherscan.io/address/0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03fede75ac53dad83d9c00a549f10c5b583b3447'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSignerWallet before moving the signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  file: SappySouls.sol
  lines:
  - 1899
  - 1900
  has: if(!_verify(receiverWallet, id, nonce, signature)) revert SignatureNotValid();
  says: a claim reverts while paused and needs a valid signature for the receiver
  for:
  - what
- id: verify
  source: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  file: SappySouls.sol
  lines:
  - 1849
  - 1851
  has: .recover(signature) == _signerWallet;
  says: the signature is recovered with ECDSA and compared with the stored signer only
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  file: SappySouls.sol
  lines:
  - 1830
  - 1831
  has: _signerWallet = signerWallet_;
  says: updateSignerWallet, owner only, replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: airdrop
  source: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  file: SappySouls.sol
  lines:
  - 1884
  - 1890
  has: _mint(holders[i], id, 1, "");
  says: the owner can mint to holders directly without a signature
  for:
  - what
- id: unpause
  source: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  file: SappySouls.sol
  lines:
  - 1936
  - 1937
  has: claimPaused = false;
  says: the owner can reopen claims
  for:
  - what
- id: signer
  storage: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  slot: 5
  is: '0x00000000000000000000000003fede75ac53dad83d9c00a549f10c5b583b3447'
  says: the stored signer is the owner's account
  for:
  - action
  - what
- id: owner
  call: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  fn: owner()(address)
  args: []
  is: '0x03fede75ac53dad83d9c00a549f10c5b583b3447'
  says: the owner
  for:
  - what
- id: ownercode
  code: '0x03fede75ac53dad83d9c00a549f10c5b583b3447'
  is: empty
  says: the owner and signer account has no code
  for:
  - notes
- id: ownerlive
  nonce: '0x03fede75ac53dad83d9c00a549f10c5b583b3447'
  is: 114
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  fn: claimPaused()(bool)
  args: []
  is: 'true'
  says: claims are paused at the block
  for:
  - what
- id: pausedslot
  storage: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  slot: 7
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the pause flag is set
  for:
  - what
- id: setok
  call: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  data: '0xfbfa13aa0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x03fede75ac53dad83d9c00a549f10c5b583b3447'
  is: 0x
  says: updateSignerWallet succeeds from the owner
  for:
  - action
  - evidence-1
  - justification
- id: setother
  call: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  data: '0xfbfa13aa0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: updateSignerWallet reverts from anyone else
  for:
  - action
- id: unpauseok
  call: '0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667'
  data: '0x3f4ba83a'
  from: '0x03fede75ac53dad83d9c00a549f10c5b583b3447'
  is: 0x
  says: unpause succeeds from the owner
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
- who: r-3d3ad7b0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SappySouls: _verify checks a claim signature only against one stored signer (slot 5), with ECDSA
    alone. The signer is the owner''s own account (no code, nonce 114), and the owner can replace it with updateSignerWallet.
    Claims are paused, but the owner can unpause or mint directly. A migration notice: LOW re-rated INFORMATIONAL.
    The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: _verify (SappySouls.sol:1849-1851) compares the ECDSA recovery only with _signerWallet (slot 5 = owner, no code); onlyOwner updateSignerWallet (1830) rotates it; pause state stated; no duplicate."
  claims: "65adf9a34564d25dd9153f1128eb718770059ed088ea0c5a4df4806e1867faa8"
related: []
---

## What happens

Sappy Souls mints a non-transferable token to a wallet that shows an ECDSA signature from one stored key, today the owner's account. If that account moves to real code, claims fail; an EIP-7702 delegation keeps working. Claims are paused at the block; the owner can reopen them, or mint directly.

## Evidence

- [_verify](https://etherscan.io/address/0x3d3ad7b00e885d3d969e03bfcbaed80fb3df6667#code) recovers the signature and compares it with the stored signer; the owner can replace it with updateSignerWallet.

## Reviewer notes

### Mechanism

claimSappySoulsToWallet (receiver, id, nonce, signature) reverts while claimPaused is set, then calls _verify, which hashes (receiver, signVersion, id, nonce), applies the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA and compares with _signerWallet (storage slot 5). On a match and an unused nonce it mints one token of id to the receiver. _signerWallet was set to the deployer in the constructor and equals the owner 0x03fe...3447 at the block, an account with no code and 114 sent transactions. updateSignerWallet (onlyOwner) replaces the signer; updateSignVersion changes the signed version string. The owner can also mint with airdropSappySouls without a signature and pause or unpause claims. Transfers and approvals revert by design.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for a signer with code: _verify compares only the recovered address (lines 1849-1851).
- Ruled out: Closed path: claims are paused (claimPaused true, slot 7 = 1), but the owner is a live account with no code and unpause succeeds from it in a simulated call, so the path can reopen.
- Ruled out: A fixed gas amount: the recovery is the ecrecover builtin through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: Value: the address holds no ETH and no priced tokens at the block; the tokens it mints sit with holders, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
