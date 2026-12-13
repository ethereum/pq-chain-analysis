---
id: basedheads-42dc0cec-sender-gas-limits
format: 2
title: BasedHeads allowlist mints leave no gas for EIP-8151's dearer recovery
status: candidate
severity: LOW
justification: A real allowlist mint used its whole 141,373-gas limit; EIP-8151's recovery leaves it no gas. Senders
  set the limit.
category: breaks-at-activation
pattern: PQ-18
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
  basis: held
activity: {}
impact: liveness
action: Have senders of allowlist mints, and any mint page that sets their gas, re-estimate the limit under EIP-8151.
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
  - what
- id: gated
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  lines:
  - 262
  - 268
  has: if (!verify(signature, mintKey))
  says: every sale phase except the public one needs the signer's signature
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no gas amount is fixed in the code'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stored-once
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 114
  has: _signer = signer;
  says: the signer is written once, in the constructor
  for:
  - evidence-1
  - what
- id: nosetter
  selector: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: setSigner(address)
  absent: true
  says: 'no function sets the signer: the selector is absent from the runtime code'
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  slot: '0x12'
  is: '0x000000000000000000000000e61754ee548b7d20c1649d9e72e5024d0ab8cb4b'
  says: the stored signer at the block is 0xE61754EE548b7d20C1649D9E72E5024D0aB8CB4b
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0xe61754ee548b7d20c1649d9e72e5024d0ab8cb4b'
  is: empty
  says: the stored signer's account has no code at the block, so its signature still recovers
  for:
  - notes
- id: still
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: verify(bytes,(uint8,uint8,address))(bool)
  args:
  - '0x22f0075891f8b253210ec5822f1a8a713a28b0176fe0d01c04429742231a0c5649561f4db951f561f6fdc139cd89baa0a27e3001266c8495ac5b98a90ca1a4241c'
  - - 2
    - 1
    - '0x0f82f6b926d26621ac0acdaef7c0cf461f6430fd'
  is: true
  says: the cited mint's own signature still verifies against the stored signer
  for:
  - evidence-2
- id: tx
  tx: '0xfb4ed5ecb9494fa2299411d49e7c63d99e185ae2e1568e35f130ee2dbd0bf7c5'
  to: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  ok: true
  says: 'a 2023 allowlist mint sent straight to this contract: limit 141,373 gas, all of it used'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-eoa
  code: '0x0f82f6b926d26621ac0acdaef7c0cf461f6430fd'
  is: empty
  says: the mint's sender has no code, so the gas limit was its own
  for:
  - notes
- id: state
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: getSaleState()(uint8)
  is: 0
  says: the sale is closed at the block
  for:
  - evidence-3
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
- id: mintreverts
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  data: '0xcf1d5b660000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f82f6b926d26621ac0acdaef7c0cf461f6430fd000000000000000000000000000000000000000000000000000000000000004122f0075891f8b253210ec5822f1a8a713a28b0176fe0d01c04429742231a0c5649561f4db951f561f6fdc139cd89baa0a27e3001266c8495ac5b98a90ca1a4241c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xcbbf1113'
  says: a mint with this transaction's arguments reverts at the supply cap at the block
  for:
  - evidence-3
- id: owner
  call: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  fn: owner()(address)
  is: '0x951c5d048448aa5b888f03b2d5b2870b88e9ca64'
  says: the owner at the block is 0x951C5d048448Aa5B888f03b2D5b2870B88e9cA64
  for:
  - notes
- id: owner-live
  nonce: '0x951c5d048448aa5b888f03b2d5b2870b88e9ca64'
  is: 20
  says: 'the owner is a live account: 20 transactions sent by the block'
  for:
  - notes
- id: setstate
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  line: 159
  has: function setSaleState(SaleState saleState) external onlyOwner {
  says: the owner can set any sale phase
  for:
  - notes
- id: burn
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: contracts/BasedHeads.sol
  lines:
  - 278
  - 280
  has: function burnBasedHead(uint256 tokenId) external {
  says: a token holder can burn a token
  for:
  - notes
- id: burncount
  source: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  file: erc721a/contracts/ERC721A.sol
  line: 981
  has: _burnCounter++;
  says: a burn lowers the total supply
  for:
  - notes
- id: supporter-limit
  storage: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  slot: '0xd8b2bced50346359af71f91110b86cdf684b6ab1c6ca64a7583c044d5c24de5c'
  is: 150
  says: the supporter phase's limit is 150 mints
  for:
  - notes
- id: supporter-used
  storage: '0x42dc0cecefbaf8e81d631a75fa212510c347f66b'
  slot: '0x7a6340a7048c03c55288da75abed74d2ce9194201bafb03be53c0a7cca591495'
  is: 54
  says: 54 supporter mints were made, leaving 96
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42dc0cec-gas, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BasedHeads, verified source: the cited allowlist mint 0xfb4ed5ec (block 16,349,086, 2023-01-06, MintKey
    saleState 2) carried a 141,373 gas limit and used all 141,373, with its signature still recovering to the stored
    signer; the recovery forwards all remaining gas, so EIP-8151''s dearer recovery leaves it none. No EIP-8151
    replay of the transaction is in the dossier or the published record, so the card is a candidate with that under
    Questions and the failure is arithmetic from zero slack, not a measured revert. The gas figures rest on the
    transaction read, not on any check kind, which the card says. The path is dormant but restartable: the allowlist
    limit is used up (9,600 of 9,600) and supply is at 10,000, while the live owner can set the phase and raise
    the limit and a burn drops below the cap. The address''s fixed-signer card is named only in the notes and nothing
    from it is carried. The refuter agreed. LOW, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real allowlist mint used its whole 141,373-gas limit while the recovery forwards all remaining gas, so the change's dearer recovery leaves it none; the sale is closed and the path restartable by the owner."
  claims: "d91e9a11a6a87f8f65663487cc8ed2ac55a93e48043c8737bb53c78967ff882f"
related: []
---

## What happens

BasedHeads' allowlist mints check an ECDSA signature from one key stored at deployment, recovered with all remaining gas. A 2023 allowlist mint sent here used its whole 141,373-gas limit, leaving no gas for a dearer recovery. The sale is closed and all 10,000 tokens are minted at the block.

## Evidence

- [The mint](https://etherscan.io/address/0x42dc0cecefbaf8e81d631a75fa212510c347f66b#code) recovers each allowlist mint's signature with ECDSA, compares it with the signer stored at deployment, and gives the recovery all remaining gas.
- [This allowlist mint](https://etherscan.io/tx/0xfb4ed5ecb9494fa2299411d49e7c63d99e185ae2e1568e35f130ee2dbd0bf7c5) was sent straight to this contract with a 141,373-gas limit and used all of it; its signature still recovers to the stored signer.
- [The sale](https://etherscan.io/address/0x42dc0cecefbaf8e81d631a75fa212510c347f66b#code) is closed and all 10,000 tokens are minted at the block; a mint with this transaction's arguments reverts at the supply cap.

## Reviewer notes

### Mechanism

mintBasedHeads (BasedHeads.sol lines 245-276) takes an EIP-712 MintKey and, whenever the sale state is not open, requires verify(signature, mintKey) (lines 262-268). verify (lines 290-306) rebuilds the digest and returns ECDSA.recover(digest, signature) == _signer (line 305); the library calls ecrecover (ECDSA.sol line 152) by STATICCALL to address 1 with GAS, so no gas amount is fixed in the code. _signer is written only in the constructor (line 114) and is 0xE61754EE548b7d20C1649D9E72E5024D0aB8CB4b at the block, an account with no code, so the recovery still returns it and only its price changes. The cited transaction (block 16,349,086, 2023-01-06) from 0x0f82F6B926D26621ac0ACdAeF7C0Cf461f6430fD, an account with no code, calls this contract directly with an allowlist MintKey (2, 1, its own address) and a gas limit of 141,373; its receipt uses 141,373, the whole limit, with one Transfer log. At the block the sale state is closed and totalSupply is 10,000 of MAX_SUPPLY 10,000, so a mint with these arguments reverts at the supply cap; the owner can set a phase and a burn lowers the supply. The published replay record holds no run of this transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only recovery is a STATICCALL to address 1 given GAS (bytecode), so the sender's limit decides.
- Ruled out: a bundled step that checks the same signature: the transaction calls this contract directly and its receipt holds one log, this contract's Transfer; the mint makes one recovery.
- Ruled out: code at the recovered signer as the cause: the stored signer has no code at the block, so the recovery still returns it and only costs more.
- Ruled out: the path closed for good: the sale is closed and all 10,000 tokens are minted at the block, but the owner is a live account that can set a sale phase and a burn lowers the total supply, so a mint can open again.
- Ruled out: the fixed-signer notice on this address: filed as its own card, not carried here.
- Ruled out: copies: the dossier lists none; this card is about this address alone.

### Questions

- Replay 0xfb4ed5ecb9494fa2299411d49e7c63d99e185ae2e1568e35f130ee2dbd0bf7c5 with run eip8151 (and eip8151_more_gas): the published record has none, so that it runs out under EIP-8151 and how much more gas it needs are not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
