---
id: silvertoken-65259408-rotate-signer-before-migrating
format: 2
title: Silvertoken buying and converting stop if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code; the owner can first pass ownership to
  another address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x652594082f97392a1703d80985ab575085f34a4e'
  name: SilverToken
  code: verified
  code_url: https://etherscan.io/address/0x652594082f97392a1703d80985ab575085f34a4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b836160caba8c75b5808c662d49c68a6580d12f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Call transferOwnership to a plain address before the owner's account takes real code; the signed purchase
  and conversion need one.
evidence_level: source
checks:
- id: ecdsa
  source: '0x652594082f97392a1703d80985ab575085f34a4e'
  file: SilverToken.sol
  line: 861
  has: return ecrecover(_hash, v, r, s);
  says: signatures are recovered with the ecrecover precompile and nothing asks the owner's code
  for:
  - evidence-1
  - what
- id: buy
  source: '0x652594082f97392a1703d80985ab575085f34a4e'
  file: SilverToken.sol
  line: 1079
  has: return hash.toEthSignedMessageHash().recover(signature) == owner;
  says: the purchase signature is valid only if the recovered address is the owner
  for:
  - evidence-1
  - what
- id: convert
  source: '0x652594082f97392a1703d80985ab575085f34a4e'
  file: SilverToken.sol
  line: 1097
  has: return hash.toEthSignedMessageHash().recover(signature) == owner;
  says: the conversion signature is valid only if the recovered address is the owner
  for:
  - evidence-1
  - what
- id: purchase-fn
  source: '0x652594082f97392a1703d80985ab575085f34a4e'
  file: SilverToken.sol
  lines:
  - 1020
  - 1032
  has: function purchase(uint256 tokens, uint256 fee, uint256 timestamp, bytes signature) public payable purchasable
    whenNotPaused
  says: buying sends ETH to the contract, needs an owner-signed quote and pays from the owner's balance
  for:
  - what
- id: convert-fn
  source: '0x652594082f97392a1703d80985ab575085f34a4e'
  file: SilverToken.sol
  lines:
  - 1100
  - 1110
  has: isConvertSignatureValid(
  says: the conversion function requires the owner-signed quote
  for:
  - what
- id: transfer
  source: '0x652594082f97392a1703d80985ab575085f34a4e'
  file: SilverToken.sol
  line: 327
  has: function transferOwnership(address _newOwner) public onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x652594082f97392a1703d80985ab575085f34a4e'
  fn: owner()(address)
  is: '0x1b836160caba8c75b5808c662d49c68a6580d12f'
  says: the owner the signatures are compared with
  for:
  - evidence-2
  - justification
  - what
- id: owner-plain
  code: '0x1b836160caba8c75b5808c662d49c68a6580d12f'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x1b836160caba8c75b5808c662d49c68a6580d12f'
  is: 107
  says: the owner key has sent transactions, so its holder can act
  for:
  - action
- id: can-purchase
  call: '0x652594082f97392a1703d80985ab575085f34a4e'
  fn: canPurchase()(bool)
  is: true
  says: buying is switched on
  for:
  - what
- id: can-convert
  call: '0x652594082f97392a1703d80985ab575085f34a4e'
  fn: canConvert()(bool)
  is: true
  says: converting is switched on
  for:
  - what
- id: paused
  call: '0x652594082f97392a1703d80985ab575085f34a4e'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65259408, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Silvertoken SLVT (verified source, 1,125 lines): the ETH purchase and the SLVT-to-Silverdollar
    conversion each require an ECDSA signature that recovers the single stored owner (a codeless live EOA, nonce
    107), both paths on and not paused at the block; transferOwnership is one-step and owner-only, so the holder
    can move ownership to a plain address before that account takes real code. Re-rated LOW to INFORMATIONAL: PQ-17
    migration notice — if the owner''s account takes real code both functions revert for every user; an EIP-7702
    delegation keeps working; no ERC-1271 path, no fixed recovery gas, no signature-free buy or convert (mint is
    owner-only). Dormancy stated: the signed paths look unused lately (the 90-day traces are router settlements
    that do not reach them; the recovery table''s last owner recovery is at block 24,515,499) — a window claim a
    check cannot back, kept in the Reviewer notes. The same key is the paired SilverDollar''s owner (its own confirmed
    card); rotating one does not rotate the other. The 520 recorded recoveries 2019 to 24,515,499 all return the
    owner. Author and refuter agree (18 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks re-ran ok; source lines 861/1079/1097/327 show both live paths gated only on the stored owner key; no ERC-1271, no unsigned twin, no other card filed."
  claims: "0cca9c007bc0580bdc273fc8519ba3c2df4c2abcaabb291aff01e4f82fd393b0"
related: []
---

## What happens

Silvertoken sells SLVT for ETH and converts it to Silverdollars only with its owner's ECDSA signature. The owner is an account without code and both paths are on; if it takes real code, its signature stops counting and both functions revert for every user. An EIP-7702 delegation keeps working.

## Evidence

- [isSignatureValid and isConvertSignatureValid](https://etherscan.io/address/0x652594082f97392a1703d80985ab575085f34a4e#code) need an ECDSA signature that recovers the owner.
- [transferOwnership](https://etherscan.io/address/0x652594082f97392a1703d80985ab575085f34a4e#code) lets the owner hand ownership, and signing, to another address.

## Reviewer notes

### Mechanism

purchase (line 1020) is payable and requires isSignatureValid (lines 1063-1079), which hashes the contract, the buyer, the ETH value, the token amount, the fee and a timestamp, allows 10 minutes, and returns hash.toEthSignedMessageHash().recover(signature) == owner (line 1079). convertToSLVD (lines 1100-1110) requires isConvertSignatureValid the same way (lines 1082-1097). ECRecovery.recover (lines 827-863) calls the ecrecover precompile (line 861) and returns the zero address on failure, so if the owner account holds real code the comparison fails and both functions revert. owner is set in the constructor and replaced only by transferOwnership (line 327, onlyOwner), so the owner is the single signing key. The owner is a code-less account with nonce 107 at the block. The contract holds no ETH or tokens: purchase forwards the buyer's ETH to the fee address (line 1032) and pays tokens out of the owner's own balance (line 1030). The dossier's 90-day read shows the token trading on Uniswap V3 and CoW (transactions 0x511ac5dd2733168923e35eab4c7fec53ec6b13a55981a63137a5ff7173b5a153, 0x8358f764b2f3feedcd64705db97c12b2b5da05a8da56cde8eac2d2ef381db530, 0xa9ef6ad4ebfc060fe0d77a5d8e7d67cdd4e404c17fca0d3123932fa50e397c9b) and no traced call reaching the signed functions; the public recovery table holds 520 owner recoveries from 2019 to block 24,515,499. The same key is the stored owner of the paired SilverDollar, judged on its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: none; recover is plain ecrecover (lines 827-863).
- Ruled out: a fixed gas amount for the recovery: the recovery is a plain library call forwarding all gas, and the scanner records no constant (not a re-runnable check).
- Ruled out: a signature another party holds and acts on later: each signature is checked in the transaction that uses it, within 10 minutes of its timestamp (lines 1068, 1087).
- Ruled out: an unsigned path for the same acts: purchase and convertToSLVD have none; the owner's mint and settings are direct calls that sell and convert nothing.
- Ruled out: the sender's gas limit: no replay is published for this address, and its own transfer path recovers nothing.
- Ruled out: the template's stored signer other than the owner: the only comparison is the single stored owner (lines 1079, 1097); the whitelist only waives fees (lines 990-1007, 1112-1115).
- Ruled out: this address not in use: the dossier's read shows five calls in the last 90 days and the token trading on Uniswap V3 and CoW; the family is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
