---
id: vaultv2-fba69f9a-rotate-signer-before-migrating
format: 2
title: Vault refuses a signer's claims once that signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves to real code; any signer can add a new key with addSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0xfba69f9a77cab5892d568144397dc6a2068eced3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x45cb16e730587212e47d2df4d18a159c08b0f15b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new ECDSA signer with addSigner before moving either signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  file: src/VaultV2.sol
  lines:
  - 95
  - 106
  has: ecrecover(
  says: claim requires the address recovered with ecrecover to be in the signer list
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  file: src/VaultV2.sol
  line: 112
  has: TransferHelper.safeTransfer(token, _msgSender(), amount);
  says: claim transfers the signed amount of the token to the caller
  for:
  - what
- id: add
  source: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  file: src/common/roles/SignerRole.sol
  line: 28
  has: function addSigner(address account) public onlySigner {
  says: any current signer can add a signer
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  fn: isSigner(address)(bool)
  args:
  - '0x45cb16e730587212e47d2df4d18a159c08b0f15b'
  is: true
  says: the owner account is a signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x45cb16e730587212e47d2df4d18a159c08b0f15b'
  is: empty
  says: that signer has no code at the block
  for:
  - notes
- id: tokens
  call: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  fn: getAllTokens()(address[])
  is:
  - '0x99BB69Ee1BbFC7706C3ebb79b21C5B698fe58EC0'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the vault has enabled three tokens
  for:
  - what
- id: bal-dhb
  call: '0x99bb69ee1bbfc7706c3ebb79b21c5b698fe58ec0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  is: 0
  says: the vault holds no DHB
  for:
  - what
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  is: 0
  says: the vault holds no USDC
  for:
  - what
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  is: 0
  says: the vault holds no USDT
  for:
  - what
- id: paused
  call: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: signer2
  call: '0xfba69f9a77cab5892d568144397dc6a2068eced3'
  fn: isSigner(address)(bool)
  args:
  - '0x741b3dc282b78c2486981ceb7fa62f382500113b'
  is: true
  says: 0x741b…113b is a signer at the block
  for:
  - action
  - what
- id: signer2-code
  code: '0x741b3dc282b78c2486981ceb7fa62f382500113b'
  is: empty
  says: that signer has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x45cb16e730587212e47d2df4d18a159c08b0f15b'
  is: 5
  says: the owner signer has sent 5 transactions
  for:
  - notes
- id: signer2-nonce
  nonce: '0x741b3dc282b78c2486981ceb7fa62f382500113b'
  is: 0
  says: the second signer has never sent a transaction
  for:
  - notes
- id: added
  tx: '0x9fb2f97152be93f8b6da9c02070cd6da6e2d64e104f874925e06f9321eddf0ff'
  ok: true
  says: the transaction that added both signers succeeded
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
- who: r-fba69f9a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: the vault has two signers and only the migrating signer''s claims stop; the title should
    say e.g. ''Vault refuses a signer''s claims once that signer moves its account to code'' (the card was edited
    after this answer)'
- who: reader-115, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VaultV2: claim pays tokens only on an ECDSA signature from one of its two signers (the owner
    0x45cb and 0x741b, read from SignerAdded logs, confirmed at the block), no ERC-1271 path. PQ-17 migration notice,
    re-rated LOW to INFORMATIONAL: a signer whose account takes real code stops counting, and either signer can
    add a new key with addSigner first. Correction from the refuter''s objection: the title now says one signer''s
    claims stop, since the other keeps working. The rest held.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (VaultV2.sol:95-112) pays only on an ecrecover'd isSigner, no ERC-1271 or other exit; both signers true and codeless at the block; addSigner (SignerRole:28) is onlySigner"
  claims: "dfcbb79120636a498067c5c2e28a9b1ca73441f99c2874fdd9135b9203da8a61"
related: []
---

## What happens

This vault pays tokens to a caller who shows an ECDSA signature from one of its two signers, its owner 0x45cb…f15b or 0x741b…113b. If a signer moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working. It holds none of its three enabled tokens today.

## Evidence

- [claim](https://etherscan.io/address/0xfba69f9a77cab5892d568144397dc6a2068eced3#code) recovers the signature with ecrecover and requires the signer list to hold the result; addSigner adds a signer.

## Reviewer notes

### Mechanism

claim (VaultV2.sol lines 82-114) hashes the vault, id, caller, token, chain id, amount and timestamp, recovers the signer with ecrecover and requires isSigner of the result (SignerRole, a mapping of addresses). It then marks the id used, checks the 60-second expiry and transfers the token to the caller. addSigner (SignerRole line 28) is callable by any current signer through onlySigner (line 20, msg.sender), and renounceSigner removes the caller. Two addresses are signers at the block: the owner 0x45cb…f15b (no code, nonce 5) and 0x741b…113b (no code, nonce 0, never sent a transaction, so presumed live). Both were added in tx 0x9fb2f97152be93f8b6da9c02070cd6da6e2d64e104f874925e06f9321eddf0ff at block 16,798,991; Routescan's log index lists no other SignerAdded and no SignerRemoved event up to block 26,438,999. Balances were read for the three enabled tokens only; the card makes no claim about other tokens. The vault is not paused. ecrecover is the Solidity built-in, which forwards all gas, so no fixed gas amount is involved.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim has none (lines 95-107).
- Ruled out: a fixed gas amount for the recovery: the built-in ecrecover forwards the available gas.
- Ruled out: a locked signer list after migration: addSigner checks msg.sender, so a signer whose account has real code can still add a new key by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
