---
id: letsbtf-3c8ab2fa-rotate-signer-before-migrating
format: 2
title: LetsBTF mint signing key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  name: LetsBTF
  code: verified
  code_url: https://etherscan.io/address/0x3c8ab2fa169810cdb3471e28121c317c73adf04d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ea990ea7fa13498e8feeff6a4eba69a7ee020be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setWhitelistSigningAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  file: contracts/EIP712Signature.sol
  lines:
  - 71
  - 72
  has: if (recoveredAddress != whitelistSigningKey) { revert InvalidSignature(); }
  says: the recovered signer must equal the stored signing key, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  file: contracts/EIP712Signature.sol
  lines:
  - 50
  - 51
  has: function setWhitelistSigningAddress(address newSigningKey) external onlyOwner {
  says: the owner replaces the signing key
  for:
  - action
  - evidence-1
  - justification
- id: publicmint
  source: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  file: contracts/LetsBTF.sol
  line: 219
  has: requiresValidSignature(_signature)
  says: the public mint requires the signature check
  for:
  - what
- id: price
  source: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  file: contracts/LetsBTF.sol
  line: 92
  has: uint256 public constant MINT_PRICE = 1 ether;
  says: each token costs 1 ETH
  for:
  - what
- id: dapp
  source: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  file: contracts/LetsBTF.sol
  line: 215
  has: A valid signature generated from our dApp.
  says: the team's own dApp produces the mint signatures
  for:
  - action
- id: key
  storage: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  slot: 11
  is: '0x00000000000000000000000033a6bb17e2ec605957b9c6c595a62badbb04ec13'
  says: the signing key (whitelistSigningKey, slot 11) is set
  for:
  - what
- id: keycode
  code: '0x33a6bb17e2ec605957b9c6c595a62badbb04ec13'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: owner
  call: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  fn: owner()(address)
  args: []
  is: '0x3ea990ea7fa13498e8feeff6a4eba69a7ee020be'
  says: the owner is a live Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x3ea990ea7fa13498e8feeff6a4eba69a7ee020be'
  fn: getThreshold()(uint256)
  args: []
  is: 1
  says: the owner Safe needs one signature
  for:
  - evidence-2
- id: subid
  storage: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  slot: 19
  is: '0x00000000000000000000000000000000000000050007a120000000000000021e'
  says: chainlinkConfig holds subscription 542 (0x21e)
  for:
  - what
- id: vrf
  call: '0x271682deb8c4e0901d1a1550ad2e64d568e69909'
  fn: requestRandomWords(bytes32,uint64,uint16,uint32,uint32)(uint256)
  args:
  - '0xff8dedfbfa60af186cf3c830acbc32c05aae823045ae5ea7da1e45fbfaba4f92'
  - 542
  - 5
  - 500000
  - 1
  from: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  reverts_with: '0x1f6a65b6'
  says: the randomness request this contract makes on each mint reverts with InvalidSubscription()
  for:
  - what
- id: performmint
  source: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  file: contracts/LetsBTF.sol
  line: 238
  has: COORDINATOR.requestRandomWords(
  says: every mint requests Chainlink randomness
  for:
  - what
- id: setsubid
  source: '0x3c8ab2fa169810cdb3471e28121c317c73adf04d'
  file: contracts/LetsBTF.sol
  lines:
  - 614
  - 615
  has: chainlinkConfig.subId = _subId;
  says: the owner can set a new subscription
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
- who: r-3c8ab2fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LetsBTF: publicMint accepts only an ECDSA signature from the stored signing key, with no ERC-1271
    path. The owner, a 1-of-1 Safe, can replace it with setWhitelistSigningAddress. A migration notice: LOW re-rated
    INFORMATIONAL. Minting is stopped today (VRF subscription 542 does not exist) but the owner can set a new one
    with setSubId, so it is not closed for good. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Mint check compares the recovered signer to stored whitelistSigningKey (EIP712Signature.sol:71-72, no ERC-1271); onlyOwner setter (line 50) and a live Safe owner can rotate it; state stated as dormant."
  claims: "0d054f99d872624b1e901627518fd71c4d913d15f78a8bedb740e7c16679d606"
related: []
---

## What happens

LetsBTF sells NFTs at 1 ETH; a buyer mints only with a signature from one stored signing key. If that key's account takes real code, public minting stops; an EIP-7702 delegation keeps working. Minting fails today because its randomness subscription is invalid; the owner can set a new one.

## Evidence

- [The mint check](https://etherscan.io/address/0x3c8ab2fa169810cdb3471e28121c317c73adf04d#code) recovers the signer with ECDSA and requires the stored key; setWhitelistSigningAddress replaces it.
- [The owner](https://etherscan.io/address/0x3ea990ea7fa13498e8feeff6a4eba69a7ee020be) that can replace the key is a Safe with one signer.

## Reviewer notes

### Mechanism

publicMint (LetsBTF.sol line 219) runs the requiresValidSignature modifier (EIP712Signature.sol lines 54-74): it reverts if whitelistSigningKey is unset, builds the EIP-712 digest of Minter(msg.sender), recovers the signer with OpenZeppelin ECDSA and reverts InvalidSignature unless it equals whitelistSigningKey (slot 11, 0x33a6bb17e2ec605957b9c6c595a62badbb04ec13, no code, nonce 0 at the block). setWhitelistSigningAddress (lines 50-51) is onlyOwner; the owner is a Safe 1.3.0 with threshold 1. _performMint (line 238) asks the Chainlink VRF v2 coordinator for randomness with subscription 542, which the coordinator reports invalid (InvalidSubscription) at the block; a call to requestRandomWords from this contract reverts the same way. A test call of publicMint with the signing key overridden to a known key passed the signature and reverted with InvalidSubscription (it needed 1 ETH of value, which the checks format cannot send, so it is not a check). setSubId (lines 614-615) is onlyOwner and reopens minting. 15 of 10,000 tokens are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with real code: the modifier has none (lines 54-74).
- Ruled out: path closed for good: the VRF subscription is invalid, but the live owner Safe can set a new one with setSubId; supply is 15 of 10,000, so minting can reopen.
- Ruled out: a direct path for buyers: publicMint is the only public mint; devMint is owner-only and mints to the owner, not to buyers.
- Ruled out: a gas or replay effect without migration: no fixed gas on the recovery (OpenZeppelin ECDSA uses ecrecover with all gas); the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
