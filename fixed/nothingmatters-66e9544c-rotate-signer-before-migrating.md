---
id: nothingmatters-66e9544c-rotate-signer-before-migrating
format: 2
title: Presale mints stop if the presale signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  name: NothingMatters
  code: verified
  code_url: https://etherscan.io/address/0x66e9544cf81cd244bf03337117f04b81c1180fc7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb47012f0572e41b5eef79eb401bae6fa931311d4'
value:
  usd: 208
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  line: 577
  has: _messageHash.toEthSignedMessageHash().recover(_signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ec
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  line: 576
  has: presaleSignerAddress ==
  says: the recovered address must equal the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  lines:
  - 627
  - 630
  has: SIGNATURE_VALIDATION_FAILED
  says: presaleMint reverts unless the signature check passes
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  slot: 9
  is: '0x00000000000000000000000014705d808d3390888ea6caf15c9b30ca004eddab'
  says: the stored presale signer is 0x14705d...ddab
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x14705d808d3390888ea6caf15c9b30ca004eddab'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - what
- id: setter
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  line: 462
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  lines:
  - 457
  - 460
  has: onlyOwner
  says: only the owner can call setPresaleSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  fn: owner()(address)
  is: '0xb47012f0572e41b5eef79eb401bae6fa931311d4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb47012f0572e41b5eef79eb401bae6fa931311d4'
  is: empty
  says: the owner is a plain account, not a zero or contract address
  for:
  - action
  - evidence-2
  - justification
- id: pre1
  call: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: presale for token 1 is closed
  for:
  - what
- id: pre2
  call: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 2
  is: false
  says: presale for token 2 is closed
  for:
  - what
- id: pub1
  call: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  fn: tokenPublicSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: public sale for token 1 is closed
  for:
  - what
- id: pub2
  call: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  fn: tokenPublicSaleActive(uint256)(bool)
  args:
  - 2
  is: false
  says: public sale for token 2 is closed
  for:
  - what
- id: reopen
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  lines:
  - 468
  - 476
  has: tokenPresaleSaleActive[_tokenId] = _saleActiveState;
  says: setTokenPresaleState (onlyOwner) opens or closes a presale
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  line: 682
  has: 'payoutAddresses[i].call{value: amount}("");'
  says: withdraw sends the contract's ETH to the payout addresses
  for:
  - whose
- id: withdraw-owner
  source: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  file: NothingMatters.sol
  line: 677
  has: function withdraw() external onlyOwner nonReentrant {
  says: only the owner can withdraw
  for:
  - whose
- id: payout
  call: '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  fn: payoutAddresses(uint256)(address)
  args:
  - 0
  is: '0x10de7a90d29de2a6711bf97ef8b77702dbad842f'
  says: the first payout address
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66e9544cf81cd244bf03337117f04b81c1180fc7'
  is: 115000000000000000
  says: the contract holds 0.115 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-66e9544c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nothing Matters (HeyMint template): presale mints accept only the stored signer in slot 9 (no
    code), checked with ECDSA; the owner (no code, never sent a tx, presumed live) can replace it with setPresaleSignerAddress.
    Sales closed but reopenable. The old note''s operator-filter functions do not set the signer. INFORMATIONAL
    PQ-17 migration notice; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs ECDSA recovery equal to stored presaleSignerAddress (NothingMatters.sol:576-577, 627-630), no ERC-1271; owner (plain account) can replace it (457-463) and reopen presale"
  claims: "a9266cf0c0cf2f51d764adba7c8b1592dab284abe747e4a026510eca13ff733c"
related: []
---

## What happens

Presale mints need a signature from one stored signer key, checked with ECDSA; the owner can replace the key. If that account takes real code (an EIP-7702 delegation still works), presale mints fail until the owner sets a new key. It is idle: presale and public sale are closed for tokens 1 and 2.

## Evidence

- [presaleMint](https://etherscan.io/address/0x66e9544cf81cd244bf03337117f04b81c1180fc7#code) requires that the signature recovered with ECDSA is the stored presale signer; it has no ERC-1271 path.
- [setPresaleSignerAddress](https://etherscan.io/address/0x66e9544cf81cd244bf03337117f04b81c1180fc7#code) lets the owner, a plain account, replace the signer; the owner can also reopen a presale.

## Reviewer notes

### Mechanism

presaleMint (lines 583-643) checks the sale flag and window for the token id, the per-address and supply limits and the price, that the message hash is keccak256(sender, maximum mints, token id), and then verifySignerAddress (lines 571-578): the hash, prefixed as an Ethereum signed message, is recovered with OpenZeppelin ECDSA and must equal presaleSignerAddress (storage slot 9, 0x14705d...ddab, an account with no code and nonce 0 at the block). setPresaleSignerAddress (lines 457-463, onlyOwner) replaces the key with any non-zero address. The owner is 0xb470...11d4, an account with no code. tokenPresaleSaleActive and tokenPublicSaleActive are false for tokens 1 and 2 (supplies 21 and 32); setTokenPresaleState (onlyOwner) can reopen a presale. The contract is not paused. The signer's default address is a constant in the launchpad's template; who holds it is not shown.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignerAddress has none (lines 571-578).
- Ruled out: the functions the earlier note named (revokeOperatorFilterRegistry, updateOperatorFilterRegistryAddress) change the operator filter, not the signer; only setPresaleSignerAddress does.
- Ruled out: a gas amount fixed in the code: the recovery uses the ecrecover builtin through OpenZeppelin ECDSA, with no gas argument.
- Ruled out: a direct path: public minting (mintToken, crossmintToken) and the owner's giftTokens need no signature, but they do not give the presale's price and allowlist limits.
- Ruled out: use: transaction 0xc09fe7bb173d47f23254e17a1a4c5c0b991bc47c79e29124246dc4b579492b87 to this address succeeded at block 17,014,433; the dossier lists 30 recoveries of the stored signer in April 2023 and no call in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
