---
id: launchpadtechieverse-cb2bb2ac-rotate-signer-before-migrating
format: 2
title: Techieverse presale stops if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the presale signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  name: LaunchpadTechieverse
  code: verified
  code_url: https://etherscan.io/address/0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb5738b9bcbab111b5b256b6988fd725528c5502f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  file: LaunchpadTechieverse.sol
  lines:
  - 330
  - 332
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address is compared with the stored presaleSignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  file: LaunchpadTechieverse.sol
  lines:
  - 369
  - 372
  has: '"SIGNATURE_VALIDATION_FAILED"'
  says: presaleMint reverts when the signature does not come from the signer
  for:
  - evidence-1
  - what
- id: mint
  source: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  file: LaunchpadTechieverse.sol
  line: 374
  has: _safeMint(msg.sender, numTokens);
  says: the signed presale mints tokens to the buyer
  for:
  - whose
- id: setter
  source: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  file: LaunchpadTechieverse.sol
  lines:
  - 314
  - 320
  has: presaleSignerAddress = _presaleSignerAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  fn: isPresaleActive()(bool)
  is: true
  says: the presale is open at the block
  for:
  - what
- id: signer
  storage: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  slot: 13
  is: '0x00000000000000000000000086810fa5962ac4b6d4e01942140bfc17fca75af5'
  says: the stored presale signer is 0x86810fa5962ac4b6d4e01942140bfc17fca75af5
  for:
  - what
- id: signercode
  code: '0x86810fa5962ac4b6d4e01942140bfc17fca75af5'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b'
  fn: owner()(address)
  is: '0xb5738b9bcbab111b5b256b6988fd725528c5502f'
  says: the owner who can call setPresaleSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb5738b9bcbab111b5b256b6988fd725528c5502f'
  min: 262
  says: the owner is a live account that has sent transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb2bb2ac, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Techieverse launchpad (HeyMint): presale mints require an OpenZeppelin ECDSA signature from the
    stored presale signer, no ERC-1271; setPresaleSignerAddress lets the owner (account without code, 262 transactions)
    replace it. Presale open at the block (1,111 of 3,456, not paused). Migration notice, PQ-17, INFORMATIONAL (from
    LOW). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and require show presale mints need the stored signer's ECDSA signature; setPresaleSignerAddress is the owner's; active reads the presale open at the block"
  claims: "dfa8f4151a52598f745e5de10941763ac67c2d4abe0cc88da7743fd1deaa5465"
related: []
---

## What happens

This NFT contract's presale, open at this block, mints only when a stored signer key has signed the buyer's allowance with ECDSA. If that signer's account takes real code, every presale mint fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xcb2bb2acad114ee09a316e017b93b2262e1f4c2b#code) compares the ECDSA-recovered address with the stored presale signer and reverts on a mismatch.
- The [owner](https://etherscan.io/address/0xb5738b9bcbab111b5b256b6988fd725528c5502f) can replace the signer with setPresaleSignerAddress.

## Reviewer notes

### Mechanism

presaleMint (lines 338-379) requires isPresaleActive, per-transaction and per-address limits, payment, that messageHash equals keccak256(msg.sender, maximumAllowedMints), and verifySignerAddress (lines 325-333), which recovers the eth-signed message hash with OpenZeppelin ECDSA.recover and compares it with presaleSignerAddress (storage slot 13). A mismatch reverts SIGNATURE_VALIDATION_FAILED. setPresaleSignerAddress (lines 314-320, onlyOwner) replaces the key. At block 26,438,999 the presale is active, the presale price is 0, total supply is 1,111 of 3,456, the contract is not paused, the signer 0x8681...5af5 has no code and nonce 0, and the owner 0xb573...502f is an EOA with nonce 262.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignerAddress has none (lines 330-332).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which uses the ecrecover built-in with all gas.
- Ruled out: a closed path: the presale is active at the block and the owner is a live EOA.
- Ruled out: a direct path beside the signature: mint() is a public sale without signature but it is off at the block (isPublicSaleActive false); the owner could open it or gift tokens instead.
- Ruled out: withdraw() pays out with a 2,300-gas send; the contract holds 0 ETH at the block, and that is a separate question about the payout address, not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
