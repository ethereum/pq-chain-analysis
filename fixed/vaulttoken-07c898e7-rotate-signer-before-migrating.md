---
id: vaulttoken-07c898e7-rotate-signer-before-migrating
format: 2
title: Vault token's fee-signed withdrawals stop if the fee signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee signer's account takes real code; the admin Safe can set a new fee signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07c898e77310870770f88d18a01009cb65a1c1a9'
  name: VaultToken
  code: verified
  code_url: https://etherscan.io/address/0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e#code
  proxy_of: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  copies: 3
  family: 6a3c0249bf4247339303d218c76cf945
  upgradeable: 'yes'
  admin: '0xc0a7c631f50abaaab9942839720803e16a24172d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Set a new fee signer with setFeeSigner before the current fee signer's account moves to real code.
evidence_level: source
checks:
- id: signed-send
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 188
  - 195
  has: bytes calldata _signature
  says: a second send function takes a backend signature over the approved fee
  for:
  - what
- id: validate
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  line: 398
  has: ECDSA.validateSigner(hash, _signature, $.feeSigner);
  says: the signature must recover to the stored fee signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/common/ECDSA.sol
  line: 36
  has: signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: unsigned
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  line: 296
  has: '} else _validateFees(_sendParam, _fee);'
  says: an unsigned send queues the withdrawal after checking the full quoted fee instead
  for:
  - what
- id: pull
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  line: 299
  has: _transfer(msg.sender, address(this), amount);
  says: a queued withdrawal moves the holder's own tokens
  for:
  - whose
- id: setter
  source: '0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 403
  - 408
  has: $.feeSigner = _feeSigner;
  says: setFeeSigner, restricted to DEFAULT_ADMIN_ROLE, replaces the fee signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x07c898e77310870770f88d18a01009cb65a1c1a9'
  slot: '0xe0913ae125bb6bd87bc7d157a02ebd350d4fb7b6de4f250370254c3648545404'
  is: '0x00000000000000000000000088909ed19313d67b48c808cc2855237249a320c3'
  says: the fee signer stored at the block is 0x88909ed19313d67b48c808cc2855237249a320c3
  for:
  - action
  - what
- id: signer-code
  code: '0x88909ed19313d67b48c808cc2855237249a320c3'
  is: empty
  says: the fee signer has no code at the block
  for:
  - notes
- id: admin-role
  call: '0x07c898e77310870770f88d18a01009cb65a1c1a9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc0a7c631f50abaaab9942839720803e16a24172d'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE, which may call setFeeSigner
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xc0a7c631f50abaaab9942839720803e16a24172d'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 signatures
  for:
  - evidence-2
- id: name
  call: '0x07c898e77310870770f88d18a01009cb65a1c1a9'
  fn: name()(string)
  is: 'Zircuit Finance Vault Token: USDC'
  says: the token names itself a Zircuit Finance vault token
  for:
  - what
- id: unpaused
  call: '0xa39e03c2dd4a2ce57c9cfcef10caf94e33f9073c'
  fn: paused()(bool)
  is: false
  says: the factory that gates sends is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-07c898e7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: the link goes to the proxy''s own verified source, an older VaultToken with no fee
    signer or ecrecover; it should link the implementation 0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e''s verified
    source (VaultToken.sol line 398, ECDSA.sol line 36) (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Zircuit VaultToken checks withdrawal fee quotes against one stored
    fee signer (ecrecover), replaceable by the admin Safe (setFeeSigner); the unsigned send stays open. Reader corrected
    evidence-1 per the refuter''s one objection: it now links the implementation 0xba25342c''s verified source.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: implementation VaultToken.sol 398 ecrecover vs stored fee signer, admin Safe setFeeSigner; unsigned send stays open; not paused"
  claims: "209a55f86106cd37e2819a3ecd5ee0cec1ac6e6b029ff8132fde68ead9ac295d"
related: []
---

## What happens

Holders of this Zircuit vault token can queue a withdrawal with a backend quote that a stored fee signer key signs with ECDSA. If that key's account takes real code, signed withdrawals revert; an EIP-7702 delegation keeps working, and the unsigned send that pays the full quoted fee stays open.

## Evidence

- The implementation's [verified source](https://etherscan.io/address/0xba25342cf57b04b14b0d6aa432ea0315e8e21f7e#code) recovers the quote signature with ecrecover and requires the stored fee signer.
- setFeeSigner, open to the admin role held by a [Safe needing 3 signatures](https://etherscan.io/address/0xc0a7c631f50abaaab9942839720803e16a24172d), replaces the key.

## Reviewer notes

### Mechanism

send(..., _approvedValue, _deadline, _signature) (VaultToken.sol 188-213) calls _sendInternal with _useFeeSignature true. When the destination is the vault composer, _enqueueWithdrawal (276-322) calls _validateSignature (373-399), which hashes this address, chainid, sender, sendParam, approved value and deadline, marks the hash used, and calls ECDSA.validateSigner (ECDSA.sol 7-24) against $.feeSigner; tryRecover calls ecrecover (line 36) and reverts on zero. Under EIP-8151 a fee signer with real code recovers nothing, so validateSigner reverts. The three-argument send (155-178) takes the unsigned branch, _validateFees (296, 602-634), which needs the full LayerZero quote. setFeeSigner (403-408) is onlyRole(DEFAULT_ADMIN_ROLE). At block 26,438,999 feeSigner (slot ...5404) is 0x88909e...20c3, an account with no code and nonce 0 (signs off chain, presumed live); DEFAULT_ADMIN_ROLE and UPGRADE_MANAGER are held by Safe 0xc0a7...172d (threshold 3); the factory is not paused; 23 withdrawals have been queued.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch for the fee signer: validateSigner has none (ECDSA.sol 7-24).
- Ruled out: A later re-check of the quote signature (rechecked-later): the signature is checked only in the call that queues the withdrawal (VaultToken.sol 398); processing reads only the stored signedQuote flag.
- Ruled out: Path closed: the factory's paused() is false and the fee signer is set to an account without code at the block.
- Ruled out: Breaks by itself: the recovery is a plain ecrecover with all gas forwarded; no fixed gas amount; the dossier lists no replays.
- Ruled out: Copies: the dossier notes 2 more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
