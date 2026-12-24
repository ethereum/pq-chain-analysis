---
id: basedheads-42dc0cec-fixed-signer
format: 2
title: BasedHeads' fixed mint signer must not move its account to real code
status: confirmed
severity: INFORMATIONAL
justification: "Only allowlist and supporter mints need the key; the owner can open the public phase, which needs no signature."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  name: BasedHeads
  code: verified
  code_url: https://etherscan.io/address/0x42dc0cecefbaf8e81d631a75fa212510c347f66b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x951c5d048448aa5b888f03b2d5b2870b88e9ca64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 319
impact: liveness
action: Keep the mint signer's account free of real code; otherwise open the public phase with setSaleState
  and setSaleStateLimits.
evidence_level: source
checks:
- id: verify
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 305
  has: return ECDSA.recover(digest, signature) == _signer;
  says: the mint signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gated
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  lines:
  - 263
  - 268
  has: if (!verify(signature, mintKey))
  says: every sale phase except the public one needs the signer's signature
  for:
  - what
- id: once
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 114
  has: _signer = signer;
  says: the signer is set once, in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosetter
  selector: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: setSigner(address)
  absent: true
  says: 'no function sets the signer: the selector is absent from the runtime code'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 157
  has: if (signer == address(0))
  says: a recovery that returns no address reverts, and the mint with it
  for:
  - what
- id: stored
  storage: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  slot: '0x12'
  is: '0x000000000000000000000000e61754ee548b7d20c1649d9e72e5024d0ab8cb4b'
  says: the stored signer at the block is 0xE61754EE548b7d20C1649D9E72E5024D0aB8CB4b
  for:
  - evidence-2
- id: signer-eoa
  code: '0xe61754ee548b7d20c1649d9e72e5024d0ab8cb4b'
  is: empty
  says: the signer's account has no code at the block, so it can sign today
  for:
  - action
  - evidence-2
- id: still
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: verify(bytes,(uint8,uint8,address))(bool)
  args:
  - '0x22f0075891f8b253210ec5822f1a8a713a28b0176fe0d01c04429742231a0c5649561f4db951f561f6fdc139cd89baa0a27e3001266c8495ac5b98a90ca1a4241c'
  - - 2
    - 1
    - '0x0f82f6b926d26621ac0acdaef7c0cf461f6430fd'
  is: true
  says: a 2023 allowlist mint's signature still verifies against the stored signer
  for:
  - evidence-2
- id: minttx
  tx: '0xfb4ed5ecb9494fa2299411d49e7c63d99e185ae2e1568e35f130ee2dbd0bf7c5'
  to: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  ok: true
  says: a real mint to this contract went through in 2023
  for:
  - evidence-2
- id: state
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: getSaleState()(uint8)
  is: 0
  says: the sale is closed at the block
  for:
  - what
- id: supply
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: totalSupply()(uint256)
  is: 10000
  says: all 10,000 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: max
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 88
  has: uint256 private constant MAX_SUPPLY = 10_000;
  says: the maximum supply is 10,000
  for:
  - evidence-3
  - what
- id: owner
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: owner()(address)
  is: '0x951c5d048448aa5b888f03b2d5b2870b88e9ca64'
  says: the owner at the block, an account with no code
  for:
  - what
- id: setstate
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 159
  has: function setSaleState(SaleState saleState) external onlyOwner {
  says: the owner can set any sale phase
  for:
  - what
- id: price
  storage: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  slot: '0x07d4ff730d9753101d832555708a37d38c2c45fce8cacaefc99f06074e93fe0b'
  is: '0x11c37937e080000'
  says: the sale info's prices mapping holds 0.08 ETH for the allowlist phase
  for:
  - notes
- id: left
  storage: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  slot: '0xd8b2bced50346359af71f91110b86cdf684b6ab1c6ca64a7583c044d5c24de5c'
  is: 150
  says: the supporter phase's limit is 150 mints
  for:
  - what
- id: used
  storage: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  slot: '0x7a6340a7048c03c55288da75abed74d2ce9194201bafb03be53c0a7cca591495'
  is: 54
  says: 54 supporter mints were made, leaving 96
  for:
  - what
- id: burn
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  lines:
  - 278
  - 280
  has: function burnBasedHead(uint256 tokenId) external {
  says: a token holder can burn a token
  for:
  - what
- id: burncount
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: erc721a/contracts/ERC721A.sol
  line: 981
  has: _burnCounter++;
  says: a burn lowers the total supply
  for:
  - what
- id: reserve
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  lines:
  - 237
  - 243
  has: function reserveBasedHeads(address to, uint256 quantity)
  says: the owner can mint to any address with no signature
  for:
  - evidence-3
- id: api
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 262
  has: we need a valid signature from the API if it's not in the public phase
  says: the signature comes from the project's API
  for:
  - action
- id: pay
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 253
  has: if (getPrice() * mintKey.quantity != msg.value)
  says: the buyer pays the mint price in ETH
  for:
  - whose
- id: "who-sends"
  source: "0x42dc0cecefbaf8e81d631a75fa212510c347f66b"
  file: "contracts/BasedHeads.sol"
  line: 245
  has: "function mintBasedHeads(bytes calldata signature, MintKey calldata mintKey)"
  says: "mintBasedHeads does not test its sender: any account can send it with the signature"
  for:
  - what
  - justification
  - notes
- id: setlimit
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: setSaleStateLimits((uint256,uint256,uint256))()
  args: [[100, 9600, 150]]
  from: '0x951c5d048448aa5b888f03b2d5b2870b88e9ca64'
  is: '0x'
  says: the owner can give the public phase a limit by a direct call
  for: [what, justification, action]
- id: setopen
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: setSaleState(uint8)()
  args: [1]
  from: '0x951c5d048448aa5b888f03b2d5b2870b88e9ca64'
  is: '0x'
  says: the owner can open the public phase, which needs no signature, by a direct call
  for: [what, justification, action]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42dc0cec, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BasedHeads, verified source: its allowlist and supporter mints gate on one ECDSA signer that only
    the constructor writes (BasedHeads.sol:114), with no setSigner selector in the runtime and no ERC-1271, so a
    signer whose account takes real code stops the signed mints and nothing replaces it. The row''s own rotate-signer
    issue does not apply and the card is filed as fixed-signer; the refuter agreed after mapping every nonpayable
    selector and finding that the old row''s replaceable key was the owner, which is never recovered from a signature.
    Dormant but reopenable as the card says: getSaleState is 0, totalSupply is 10,000 of a 10,000 cap, the supporter
    limit is 150 with 54 used, and the live owner 0x951C (EOA, nonce 20) can set a sale state, while a burn lowers
    total supply. The refuter also noted that the 2023 allowlist mint used its whole 141,373-gas limit, which is
    a separate sender-gas-limits question and not this notice; a row is added for it. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint signature is recovered with ECDSA and compared with a signer written only in the constructor, and no setSigner selector exists in the runtime, so nothing replaces that key."
  claims: "5562755a81b5c1c6f0a1fd7a9b9aef61dbb2f18bdec77706a841768c24611d92"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the signed mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "ed11fc3ef706a7460d7d63925ee3c681687b2d9c8f91989b45d9e28a1b7f4263"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends setSaleStateLimits and setSaleState, direct calls, and mintBasedHeads then mints without asking for the key's signature; no wallet has to vouch."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner's direct setSaleStateLimits and setSaleState open the public phase, where mintBasedHeads skips verify (gated, setlimit, setopen); a burn is needed first for any mint, as the card says"
  claims: "cc5cfd29ea36d0a5a65626449e276c0631b80bd1df1bc128dceb7da8de0a98f5"
related: []
---

## What happens

Allowlist and supporter mints need a signature from a key fixed at deployment, so they stop if its account takes real code. The owner can open the public phase by direct calls; the same function then mints without a signature. The sale is closed and sold out, so any mint first needs a burn.

## Evidence

- [The code](https://etherscan.io/address/0x42dc0cecefbaf8e81d631a75fa212510c347f66b#code) recovers each mint signature with ECDSA and compares it with the signer set once in the constructor; no function sets it.
- [This allowlist mint](https://etherscan.io/tx/0xfb4ed5ecb9494fa2299411d49e7c63d99e185ae2e1568e35f130ee2dbd0bf7c5) was signed by 0xE61754EE548b7d20C1649D9E72E5024D0aB8CB4b, and that signature still verifies against the stored signer.
- [reserveBasedHeads](https://etherscan.io/address/0x42dc0cecefbaf8e81d631a75fa212510c347f66b#code) lets the owner mint to any address without a signature, and like every mint it is capped at 10,000, all of which are minted at the block.

## Reviewer notes

### Mechanism

mintBasedHeads (BasedHeads.sol lines 245-276) requires a signature whenever the sale state is not open (lines 263-268). verify (lines 290-306) rebuilds the EIP-712 digest of the mint key and returns ECDSA.recover(digest, signature) == _signer (line 305); OpenZeppelin's recover reverts when ecrecover returns the zero address (ECDSA.sol lines 152-157), which EIP-8151 makes happen for a recovered account with real code. _signer is written only in the constructor (line 114); no function writes it, and setSigner(address) is absent from the runtime code. At block 26,438,999 it is 0xE61754EE548b7d20C1649D9E72E5024D0aB8CB4b (slot 18), an account with no code and nonce 0, and the 2023 allowlist signature still verifies, the verify check passing that transaction's own arguments. The sale state is closed, _currentIndex is 10,001 and _burnCounter 0, so 10,000 of 10,000 tokens are minted. The sale info's mappings start at slot 21 (prices: allowlist 0.08 ETH, the amount that mint paid), so saleStateLimits is slot 23 and saleStateMintCounter slot 24: the allowlist phase is used up (9,600 of 9,600), the supporter phase has 96 of 150 left, and the public phase has a limit of zero. Any mint needs a burn first. The owner's setSaleStateLimits (230-235) can give the public phase a limit and setSaleState (159) can open it. Amended text: buyers cannot make the key vouch, but in that phase mintBasedHeads skips verify: covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verify compares only the address ECDSA.recover returns (lines 290-306).
- Ruled out: a setter for the signer: the constructor is its only writer (line 114) and setSigner(address) is absent from the runtime code.
- Ruled out: a signature-free mint today: only the public phase skips verify (lines 263-268) and its limit is zero until the owner raises it; the owner's reserveBasedHeads needs no signature but is capped by the same 10,000 supply, reached at the block.
- Ruled out: the allowlist phase as the reopenable one: its counter is at its limit, 9,600 of 9,600, and no function lowers a counter.
- Ruled out: a gas amount fixed in the code: the recovery is called without a gas limit and no gasleft or gas() appears in the source.
- Ruled out: a replay of a real mint under EIP-8151: the dossier's record has none for this code.
- Simulated with the public phase open, a limit of 100 and one token burned: mintBasedHeads with an empty signature mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: moved to fixed/: the owner can switch the signature check off by direct calls (#5040).
