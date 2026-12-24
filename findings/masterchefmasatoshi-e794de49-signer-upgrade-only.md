---
id: masterchefmasatoshi-e794de49-signer-upgrade-only
format: 2
title: NFT allowlist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, minters lose the mint and can't make it vouch; only an upgrade replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xe794de49ec33837c8b410742c96b9fbc6e9248f3"
  name: "MasterchefMasatoshi"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe794de49ec33837c8b410742c96b9fbc6e9248f3#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xf26e734f8f5eacf21c91d1dfc0f2db56c3d64cdb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Install delegate code that sets a new allowlist signer before reopening the allowlist mint with a signer that has
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  line: 181
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the stored signer is compared with the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  line: 146
  has: require(verifyAddressSigner(messageHash, signature), "f");
  says: mintAllowList requires the signer's signature
  for:
  - evidence-1
  - what
- id: cap
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  line: 144
  has: require(totalSupply() + amount <= maxPossibleSupply, "m");
  says: the allowlist mint cannot exceed the supply cap
  for:
  - what
- id: supply
  call: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 tokens are minted
  for:
  - justification
  - what
- id: cap-value
  call: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  fn: maxPossibleSupply()(uint256)
  is: 1000
  says: the cap is 1,000, so it is reached
  for:
  - justification
  - what
- id: status
  call: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  fn: mintStatus()(uint8)
  is: 3
  says: the mint status is Finished
  for:
  - what
- id: signer-set
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  line: 95
  has: signerAddress = _signerAddress;
  says: the constructor sets the signer; no other line of this contract writes it
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  slot: '0x10'
  is: '0x000000000000000000000000e9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  says: the stored signer is 0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c
  for:
  - what
- id: signer-code
  code: '0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: set-delegate
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  lines:
  - 122
  - 124
  has: function setDaoDelegate(address _daoDelegate) external onlyOwner {
  says: the owner can point the delegate at new code
  for:
  - action
  - evidence-2
  - justification
- id: fallback
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  line: 196
  has: 'let result := delegatecall(gas(), sload(daoDelegate.slot), ptr, calldatasize(), 0, 0)'
  says: unknown calls run the delegate's code in this contract's storage
  for:
  - action
  - evidence-2
- id: owner
  call: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  fn: owner()(address)
  is: '0xf26e734f8f5eacf21c91d1dfc0f2db56c3d64cdb'
  says: the owner that can set the delegate
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0xf26e734f8f5eacf21c91d1dfc0f2db56c3d64cdb'
  says: the owner is an account that sends transactions
  for:
  - action
  is: 186
- id: public
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  lines:
  - 160
  - 166
  has: require(mintPrice * amount <= msg.value, "a");
  says: mintPublic mints without a signature at mintPrice
  for:
  - what
- id: price
  call: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  fn: mintPrice()(uint256)
  is: 1000000000000000
  says: the public price is 0.001 ETH
  for:
  - what
- id: price-al
  call: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  fn: allowListMintPrice()(uint256)
  is: 1000000000000000
  says: the allowlist price is the same
  for:
  - what
- id: who-sends
  source: '0xe794de49ec33837c8b410742c96b9fbc6e9248f3'
  file: contracts/MasterchefMasatoshi.sol
  line: 145
  has: require(hashMessage(msg.sender, address(this)) == messageHash, "i");
  says: the signed data names the caller, so the user sends the call
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constructor-set signer; sold out and finished, and no function of its own raises the cap, but the owner can install delegate code that writes its storage, so the path is dormant, as on its parent"
  claims: "477821a5e1109831aa2cba4ade3e9e613157f841e03331d09f5269f9745b57bd"
related:
- masterchefmasatoshi-34cadc2f-signer-upgrade-only
---

## What happens

This NFT's allowlist mint needs a signature from one stored key, recovered with ECDSA. If that key's account takes real code, allowlist mints fail. It is sold out (1,000 of 1,000) and its sale marked finished. A public mint at the same price needs no signature. Minters can't make the key vouch.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xe794de49ec33837c8b410742c96b9fbc6e9248f3#code) compares the stored signer with the address ECDSA recovers; mintAllowList requires it.
- [The contract](https://etherscan.io/address/0xe794de49ec33837c8b410742c96b9fbc6e9248f3#code) sets the signer only in its constructor; the owner can install delegate code with setDaoDelegate.

## Reviewer notes

### Mechanism

Same code as the card masterchefmasatoshi-34cadc2f-signer-upgrade-only; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: supply 1000; cap-value 1000; owner 0xf26e734f8f5eacf21c91d1dfc0f2db56c3d64cdb; owner-live 186; price 1000000000000000; price-al 1000000000000000.

### Checks

- eth_getCode at block 26,690,000: 24,485 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,690,000: 0xf26e734f8f5eacf21c91d1dfc0f2db56c3d64cdb
- Sourcify for 0xe794de49ec33837c8b410742c96b9fbc6e9248f3: verified, name MasterchefMasatoshi
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Copy differs: supply reads 1,000 here where the card reads 6,969; the text above uses the copy's value.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of masterchefmasatoshi-34cadc2f-signer-upgrade-only, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142).
