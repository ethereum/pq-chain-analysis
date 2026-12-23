---
id: contract-345ad4c6-fixed-signer
format: 2
title: NFT mints stop if the fixed mint signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  code: bytecode
  code_url: https://etherscan.io/address/0x345ad4c6da90078b9028eab8e2a1d210a176f0c8#code
  copies: 3
  family: 02994d0c8356d9a4826b17d0e8334777
  upgradeable: 'no'
  admin: '0x026257ea5fa0cab3fe1e7c80effc203a207afc2c'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: 'Keep the mint signer''s account free of real code: no function replaces that key, so a new signer needs
  a new deployment.'
evidence_level: bytecode
checks:
- id: mint
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 63e110ec8314610711
  says: the dispatcher routes selector 0xe110ec83, the signed mint function, to its body
  for:
  - what
- id: sigcmp
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 600d546040516001600160a01b03909116906119b59083906119af9061199490879060200161379e565b60405160208183030381529060405280519060200120612498565b906124d3565b6001600160a01b0316146119ff57
  says: the mint path loads slot 13, recovers the signer of the hashed nonce and continues only if the two are equal
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 70496e76616c6964205369676e6174757265
  says: the failing branch reverts with the text Invalid Signature
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: slot13
  storage: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  slot: '0xd'
  is: '0x000000000000000000000000daa503bb46582a30cbbb8fa9ac2288744781cf1d'
  says: slot 13, the key the mint compares with, holds 0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: empty
  says: 'the stored signer has no code: an ECDSA key controls it'
  for:
  - evidence-2
- id: no-set
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 600d8054
  absent: true
  says: no code reads slot 13 to rewrite it, as the contract's address setters do for their slots
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-sstore
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 600d55
  absent: true
  says: no code stores directly to slot 13
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - action
- id: no-1271
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: cap
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 600a60070154826014546112449190613786565b111561128f57
  says: the mint reverts when the mint count (slot 20) plus the quantity exceeds slot 17, the maximum
  for:
  - what
- id: cap-slot
  storage: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  slot: '0x11'
  is: 300
  says: the maximum number of tokens is 300
  for:
  - what
- id: root-setter
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 5b610ecb611e6a565b600c5556
  says: updateSaleConfigRoot runs the owner check (0x1e6a) and stores to slot 12, the sale root, not slot 13
  for:
  - what
- id: root-needed
  bytecode: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  has: 5b600c546112d357
  says: the mint goes on only if slot 12, the sale root, is set
  for:
  - what
- id: owner
  call: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  fn: owner()(address)
  is: '0x026257ea5fa0cab3fe1e7c80effc203a207afc2c'
  says: the owner who sets the sale root
  for:
  - what
- id: owner-eoa
  code: '0x026257ea5fa0cab3fe1e7c80effc203a207afc2c'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x026257ea5fa0cab3fe1e7c80effc203a207afc2c'
  min: 9
  says: the owner has sent transactions
  for:
  - what
- id: minted-before
  call: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  fn: mintCount()(uint256)
  is: 193
  at: 16092181
  says: 193 minted just before the last mint
  for:
  - what
- id: minted-after
  call: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  fn: mintCount()(uint256)
  is: 194
  at: 16092183
  says: 194 minted by block 16,092,183
  for:
  - what
- id: minted-2024
  call: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  fn: mintCount()(uint256)
  is: 194
  at: 24700000
  says: still 194 at block 24,700,000
  for:
  - what
- id: minted-now
  call: '0x345ad4c6da90078b9028eab8e2a1d210a176f0c8'
  fn: mintCount()(uint256)
  is: 194
  says: 'still 194 at the card''s block: no mint since December 2022'
  for:
  - what
- id: "who-sends"
  tx: "0xbbb00baef53226a31325a3936e4bd0c8e2cb10b56e3223bbb7b6c996a3fd1555"
  to: "0x345ad4c6da90078b9028eab8e2a1d210a176f0c8"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-345ad4c6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card must say the mint is dormant: no mint since block 16,092,183 (December 2022),
    and the owner can restart it by posting a new sale-config root (updateSaleConfigRoot) (the card was edited after
    this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HOTATENENE NFT (unverified): mints only when signed by the key in slot 13, which no runtime code
    writes. Moved from rotate-signer-before-migrating to fixed-signer (PQ-17), INFORMATIONAL, candidate on bytecode;
    updateSaleConfigRoot writes the sale root (slot 12), not the signer. Refuter''s objection resolved: the card
    now says minting is dormant (194 of 300, none since December 2022) and that the live owner can reopen sales,
    backed by the refuter''s checks.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint compares recovered signer with slot 13 (sigcmp), which holds an EOA key; runtime code only SLOADs slot 13 (0x10a0, 0x196b), no SSTORE or delegatecall, so no function replaces it."
  claims: "62dee5c6f7f4dd22e175c954b5c54e5b974b2d893de399bb75425f971ef39fda"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "36fe26fb43327491b9fcf21b8582690ebcc85135d5f0abde402da7684c78a1a8"
related: []
---

## What happens

This NFT mints only with a signature from one key set at deployment; no function replaces it. If that account takes real code, mints fail. Minters cannot make it vouch. Minting is dormant (194 of 300 tokens, none since December 2022); the owner, an account without code, can reopen sales.

## Evidence

- [The mint check](https://etherscan.io/address/0x345ad4c6da90078b9028eab8e2a1d210a176f0c8#code) recovers the signer of a one-time nonce and reverts with "Invalid Signature" unless it is the stored key.
- [The stored key](https://etherscan.io/address/0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d) is an account without code; no function of the contract writes it.

## Reviewer notes

### Mechanism

The mint function (selector 0xe110ec83, unverified bytecode) first requires that the mint count (194) plus the quantity stays within the cap in slot 17 (300), then checks a sale config against a Merkle root, per-wallet limits and the ETH charge, then requires that the nonce string was not redeemed, and at 0x196b loads slot 13, hashes the nonce (keccak of abi.encodePacked), applies the eth-signed-message prefix and recovers the signer with OpenZeppelin ECDSA (ecrecover precompile at 0x2d4c, all gas forwarded). It reverts with "Invalid Signature" unless the result equals slot 13, which holds 0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d. Each step is a require in sequence; no branch skips the signature. The selector list has no other mint function. No runtime code writes slot 13: the SSTOREs of the setters write slots 0 (ownership), 10 (fee recipient), 11, 12 (sale config root), 14 (base URI), 15, 16 (platform owner and royalty), 9, 7, 19, 20 and mappings; the slot is set only at construction. The EIP-1967 slot is empty and the code has no delegatecall, so it is not upgradeable. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a setter for the signer: no PUSH1 0x0d before an SSTORE or a read-modify-write of slot 13 anywhere in the runtime code; updatePlatformOwner writes slot 16, updateFeeToAddress slot 10, updateSaleConfigRoot slot 12, updateBaseURI slot 14.
- Ruled out: a rotate-signer notice, as the row claimed: updateSaleConfigRoot changes the Merkle root of sale configs, not the signer, so the key is fixed for this deployment.
- Ruled out: whether a sale window is open at the block: the windows are inside the Merkle-committed sale configs and cannot be read on chain; the last signed mints the public table records are from November 2022 (blocks 16,076,510 to 16,092,182). Two other addresses run the same code; they are not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
