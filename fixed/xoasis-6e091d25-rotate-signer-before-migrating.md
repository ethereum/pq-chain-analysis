---
id: xoasis-6e091d25-rotate-signer-before-migrating
format: 2
title: Xoasis pre-sale refuses its signer once that account has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  name: Xoasis
  code: verified
  code_url: https://etherscan.io/address/0x6e091d256e99d5ab1c713f2477207c046073829c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19ae194c6d56b67ba6f5b635d9dbb0530feac481'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code, if the pre-sale
  reopens.
evidence_level: source
checks:
- id: recover
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: Xoasis.sol
  line: 98
  has: return ECDSA.recover(hash, signature);
  says: the buyer's signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: Xoasis.sol
  line: 82
  has: require(signer == signatureWallet(msg.sender, signature), "NOT AUTHORIZED TO PRE SALE MINT");
  says: preSaleMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is turned into InvalidSignature
  for:
  - what
- id: revert
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: recover reverts on InvalidSignature
  for:
  - what
- id: setsigner
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: Xoasis.sol
  lines:
  - 171
  - 173
  has: function setSigner(address newSigner) external onlyOwner { signer = newSigner; }
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: Xoasis.sol
  lines:
  - 147
  - 149
  has: function togglePreSale() external onlyOwner { preSaleOpen = !preSaleOpen; }
  says: the owner opens and closes the pre-sale
  for:
  - action
  - evidence-2
  - what
- id: gate
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: Xoasis.sol
  line: 79
  has: require(preSaleOpen, "XOASIS PRE SALE HAS NOT OPEN YET");
  says: preSaleMint needs the pre-sale open
  for:
  - what
- id: cap
  source: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  file: Xoasis.sol
  lines:
  - 25
  - 29
  has: uint256 public maxSupplyAmount = 11111;
  says: the supply cap on the pre-sale path is 11,111 tokens (line 81 adds one per pre-sale mint)
  for:
  - what
- id: signer
  call: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  fn: signer()(address)
  is: '0xeafb2019a8e7ddfb52763d6b0d49f53983bc0764'
  says: the stored signer key is set, not zero
  for:
  - what
- id: signercode
  code: '0xeafb2019a8e7ddfb52763d6b0d49f53983bc0764'
  is: empty
  says: the signer's account has no code, so it still signs
  for:
  - what
- id: owner
  call: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  fn: owner()(address)
  is: '0x19ae194c6d56b67ba6f5b635d9dbb0530feac481'
  says: the owner that can call setSigner and togglePreSale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale
  call: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  fn: preSaleOpen()(bool)
  is: false
  says: the pre-sale is closed
  for:
  - what
- id: supply
  call: '0x6e091d256e99d5ab1c713f2477207c046073829c'
  fn: totalSupply()(uint256)
  is: 3049
  says: 3,049 tokens are minted, below the cap of 11,111
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6e091d25, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Xoasis: pre-sale mints count only when the buyer''s signature recovers to the stored signer,
    which the owner replaces with setSigner. The pre-sale is closed at the block with 3,049 of 11,111 minted; the
    owner, an account with no code, can reopen it. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice.
    The refuter agreed after one read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint compares the recovered address with the stored signer (recover, compare); owner-only setSigner and togglePreSale; pre-sale closed, 3,049 minted (presale, supply)"
  claims: "ebac58aba5bd20c8350f006c9ff97d6af9188f194b64760de1cdcecc317b3052"
related: []
---

## What happens

The Xoasis NFT pre-sale mints only for buyers with an ECDSA signature from its stored signer. If the signer's account takes real code, pre-sale mints fail until the owner sets a new signer; an EIP-7702 delegation still works. The pre-sale is closed, 3,049 of 11,111 minted; the owner can reopen it.

## Evidence

- [preSaleMint](https://etherscan.io/address/0x6e091d256e99d5ab1c713f2477207c046073829c#code) requires the address recovered from the buyer's signature to equal the stored signer.
- The [owner](https://etherscan.io/address/0x19ae194c6d56b67ba6f5b635d9dbb0530feac481) can replace the signer with setSigner and reopen the pre-sale with togglePreSale.

## Reviewer notes

### Mechanism

preSaleMint (Xoasis.sol, lines 78-89) is gated by contractVerify (tx.origin == msg.sender), preSaleOpen, a one-time mark per buyer (preSaleMinted), the supply cap totalSupply() + maxPreSaleMint <= maxSupplyAmount (11,111, no setter) and the price. signatureWallet (lines 91-99) hashes the buyer's address as an Ethereum signed message and recovers it with OpenZeppelin ECDSA.recover; line 82 requires the result to equal the stored signer. Under EIP-8151 ecrecover returns nothing for a signer with real code; ECDSA.tryRecover turns the zero address into InvalidSignature and recover reverts with 'ECDSA: invalid signature', so every pre-sale mint reverts. setSigner (lines 171-173, onlyOwner) replaces the key; togglePreSale (lines 147-149, onlyOwner) opens and closes the sale. publicSaleMint, giftMint and mintTo need no signature. At block 26,438,999 the pre-sale is closed, 3,049 of 11,111 tokens are minted, the signer is set and its account has no code, and the owner is non-zero: the path is dormant and the owner can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a voided-voucher reading (a signature checked after others relied on it): the buyer's signature is checked in the same call that mints and takes payment, and the owner can replace the signer, so migrating takes nothing a buyer already acted on.
- Ruled out: an ERC-1271 path for a signer with real code: preSaleMint has none (lines 78-99).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 169).
- Ruled out: a closed-for-good path: maxSupplyAmount (line 25) and maxPreSaleMint (line 29) have no setter, so the path stays open only while totalSupply() is below 11,111; the owner can reopen the sale with togglePreSale.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
