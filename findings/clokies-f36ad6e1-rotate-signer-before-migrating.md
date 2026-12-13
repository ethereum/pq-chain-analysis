---
id: clokies-f36ad6e1-rotate-signer-before-migrating
format: 2
title: Clokies mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  name: Clokies
  code: verified
  code_url: https://etherscan.io/address/0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10#code
  copies: 1
  admin: '0x303ca0b8fb4046f56d35632679b5d9e01b399dd9'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 82
impact: liveness
action: Replace the mint signer with setSigner before that key's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  lines:
  - 225
  - 232
  has: _signer ==
  says: the signature over the buyer's address and phase is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: tl-sig
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  line: 82
  has: if (!_verifySignature(signature, "TIMELIST")) revert InvalidSignature();
  says: timelistMint reverts without the signer's signature
  for:
  - evidence-1
  - what
- id: pub-sig
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  line: 104
  has: if (!_verifySignature(signature, "PUBLIC")) revert InvalidSignature();
  says: publicMint reverts without the signer's signature
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  lines:
  - 196
  - 197
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setstate
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  line: 208
  has: function setSaleState(uint256 newSaleState) external onlyOwner {
  says: the owner opens or closes the sale
  for:
  - evidence-2
  - what
- id: setmax
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  lines:
  - 146
  - 147
  has: if (newMaxSupply > 8888) revert InvalidTokenCap();
  says: the owner sets the cap, at most 8,888
  for:
  - evidence-2
  - what
- id: ownermint
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  line: 114
  has: function ownerMint(address receiver, uint256 quantity) external onlyOwner {
  says: the owner mints to any address without a signature
  for:
  - evidence-2
- id: signer
  call: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  fn: signer()(address)
  is: '0x4109b80970fbfc0500c7fdfbd57a52a05fef134e'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x4109b80970fbfc0500c7fdfbd57a52a05fef134e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: state
  call: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  fn: saleState()(uint8)
  is: 0
  says: the sale state is CLOSED
  for:
  - what
- id: supply
  call: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  fn: totalSupply()(uint256)
  is: 2222
  says: 2,222 tokens exist
  for:
  - what
- id: cap
  call: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  fn: maxClokies()(uint256)
  is: 2222
  says: the cap is 2,222, so it is reached
  for:
  - what
- id: owner
  call: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  fn: owner()(address)
  is: '0x303ca0b8fb4046f56d35632679b5d9e01b399dd9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x303ca0b8fb4046f56d35632679b5d9e01b399dd9'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
  - what
- id: owner-live
  nonce: '0x303ca0b8fb4046f56d35632679b5d9e01b399dd9'
  min: 289
  says: the owner has sent transactions, so its key is live
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  is: 100000000
  says: the contract's balance of HEX, an unsolicited transfer
  for:
  - notes
- id: zkm
  call: '0xed3de063c36bc2796ddeb02a65fc37be1b50b81d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  is: '25000000000000000000000'
  says: the contract's balance of the zkmoney.org token, an unsolicited transfer
  for:
  - notes
- id: pay
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  line: 78
  has: if (msg.value != quantity * timelistPrice) revert InvalidEtherAmount();
  says: a signed mint pays its price in ETH to the contract
  for:
  - whose
- id: withdraw
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  line: 120
  has: function withdraw() public onlyOwner {
  says: only the owner withdraws the contract's ETH, split among the team and its vault
  for:
  - whose
- id: withdrawto
  source: '0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10'
  file: contracts/Clokies.sol
  lines:
  - 138
  - 139
  has: function withdrawTo(address receiver) public onlyOwner {
  says: only the owner sends the contract's ETH to an address it picks
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f36ad6e1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Clokies NFT: timelist and public mints check ECDSA against one stored signer, with no ERC-1271 path;
    the owner, a live account, can replace it with setSigner. Confirmed INFORMATIONAL PQ-17, dormant: the sale is
    closed and the 2,222 cap minted, and the owner can reopen it and raise the cap to 8,888. whose operator: mint
    payments stay in the contract and only the owner withdraws them; it holds 0 ETH. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (Clokies.sol:225-232) checks only an ECDSA recovery against _signer, setSigner (196) is onlyOwner, owner live; sale CLOSED and cap reached read, path stated dormant"
  claims: "9c182c703ba3fc33a4e048f3fa6e6b044442fad8c9ac01bfa8eb0e5cd4970b0c"
related: []
---

## What happens

Clokies sells mints only to buyers whose address its stored signer key signed. The sale is closed and its 2,222-token cap reached; the owner can reopen both, up to 8,888. If the signer's account takes real code, signed mints fail until the owner replaces the key; an EIP-7702 delegation still works.

## Evidence

- [timelistMint and publicMint](https://etherscan.io/address/0xf36ad6e1c8eac29372a636dba74ab4e4f54fcc10#code) need an open sale and an ECDSA signature of the stored signer; setSigner replaces it.
- The [owner](https://etherscan.io/address/0x303ca0b8fb4046f56d35632679b5d9e01b399dd9) sets the sale state and the cap, and can mint without a signature through ownerMint.

## Reviewer notes

### Mechanism

timelistMint (line 72) and publicMint (line 95) pass checkState, which requires msg.sender == tx.origin and saleState equal to TIMELIST or PUBLIC, then check price, wallet limits and the cap maxClokies, then _verifySignature (lines 220-233): the EIP-191 hash of the buyer's address and the phase is recovered with OpenZeppelin ECDSA and compared with _signer. No ERC-1271 path. setSigner (lines 196-198, onlyOwner) replaces _signer. setSaleState (line 208) and setMaxSupply (lines 146-148, at most 8,888) are onlyOwner. ownerMint (line 114) mints to any receiver without a signature, within the cap. At block 26,438,999: saleState 0 (CLOSED), totalSupply 2,222 = maxClokies 2,222, signer 0x4109...134e (no code, nonce 0), owner 0x303c...9dd9 (no code, nonce 289). The path is dormant; the owner can reopen it with setSaleState and setMaxSupply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only recovers with ECDSA (lines 220-233).
- Ruled out: a closed-for-good path: sale state and cap have owner setters and the owner is an account with no code that has sent 289 transactions.
- Ruled out: a key already unusable: the signer has no code at the block.
- Ruled out: a rated issue: no fixed gas amount (OpenZeppelin ECDSA uses staticcall with all gas), no replays listed, and the latest calls are setApprovalForAll, not signed mints.
- Ruled out: holdings: ETH balance is 0; it holds HEX and zkmoney.org ERC-20 balances it received; the card makes no claim about holdings or exits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
