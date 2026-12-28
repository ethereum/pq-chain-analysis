---
id: tokendistributor-de3e5a99-fixed-signer
format: 2
title: GTC claims stop if the fixed claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  name: TokenDistributor
  label: 'Gitcoin: GTC Distributor'
  code: verified
  code_url: https://etherscan.io/address/0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims are wanted, or deploy a new distributor.
evidence_level: source
checks:
- id: recover
  source: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  file: TokenDistributor.sol
  lines:
  - 371
  - 372
  has: return untrusted_signer == signer;
  says: isSigned recovers the signature with ECDSA and compares it with the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  file: TokenDistributor.sol
  line: 216
  has: address immutable public signer;
  says: the signer is immutable, so no function can replace it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  file: TokenDistributor.sol
  line: 262
  has: signer = _signer;
  says: the signer is set once, in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  file: TokenDistributor.sol
  line: 307
  has: require(isSigned(eth_signed_message_hash_hex, eth_signed_signature_hex)
  says: claimTokens requires a signature by the signer
  for:
  - evidence-2
  - what
- id: merkle
  source: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  file: TokenDistributor.sol
  line: 332
  has: require(MerkleProof.verify(merkleProof, merkleRoot, leaf)
  says: claimTokens also requires a Merkle proof
  for:
  - what
- id: pay
  source: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  file: TokenDistributor.sol
  lines:
  - 301
  - 338
  has: require(IERC20(token).transfer(user_address, user_amount)
  says: the claim pays the claimant, who must be the caller
  for:
  - evidence-2
  - what
  - whose
- id: signer
  call: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  fn: signer()(address)
  is: '0x2A864f9B07c51480C62FE09601d4469DC95296f7'
  says: the claim signer at the block
  for:
  - action
  - evidence-1
- id: signer-code
  code: '0x2a864f9b07c51480c62fe09601d4469dc95296f7'
  is: empty
  says: the signer's account has no code at the block, so its signatures still count
  for:
  - what
- id: balance
  call: '0xde30da39c46104798bb5aa3fe8b9e0e1f348163f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  is: 0
  says: the distributor holds no GTC at the block
  for:
  - what
- id: token
  call: '0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e'
  fn: token()(address)
  is: '0xDe30da39c46104798bB5aA3fe8B9e0e1F348163F'
  says: the token the distributor pays out, the GTC token
  for:
  - what
- id: "who-sends"
  source: "0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e"
  file: "TokenDistributor.sol"
  line: 301
  has: "require(msg.sender == user_address, 'TokenDistributor: Must be msg sender.');"
  says: "claimTokens acts for its sender: claimants send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-de3e5a99, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenDistributor (verified): claimTokens pays GTC only for a signature recovered by ECDSA to
    an immutable signer 0x2a86...96f7 (no code, nonce 0), no setter, proxy or owner. Holds 0 GTC, so dormant, not
    closed: claims have no deadline (and after 30 days anyone can sweep GTC to the timelock). Re-rated MEDIUM to
    INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenDistributor (verified): claimTokens pays GTC only for a signature recovered by ECDSA to an immutable signer 0x2a86...96f7 (no code, nonce 0), no setter, proxy or owner. Holds 0 GTC, so dormant..."
  claims: "f626a1c710263a76add6fadc312d3133c9aa0f7f50a3d656fb84aa1c50564023"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer read by call, codeless; holds no GTC, and anyone can send unclaimed GTC to the timelock (transferUnclaimed), so no claimant deposit sits behind it; INFORMATIONAL and third-party hold"
  claims: "de600f130f4cdb79421fd71fbc1ebc153e94e3f9fc30b0b30395e3a741732631"
related: []
---

## What happens

This distributor pays GTC to a claimant only with a claim signed by one key set at deployment, plus a Merkle proof. If that key's account takes real code, every claim fails. Claimants cannot make it vouch. It holds no GTC at this block, so no claim can pay until tokens are sent to it.

## Evidence

- [isSigned](https://etherscan.io/address/0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e#code) recovers the signature with ECDSA and compares it with the immutable signer set in the constructor.
- [claimTokens](https://etherscan.io/address/0xde3e5a990bce7fc60a6f017e7c4a95fc4939299e#code) requires that signature before it transfers the claimed GTC to the caller.

## Reviewer notes

### Mechanism

claimTokens (lines 288-340) requires msg.sender == user_address, an unclaimed user_id, isSigned(hash, signature), a digest rebuilt from the claim fields, a leaf rebuilt from user_id and amount, and a Merkle proof against the immutable root; it then calls delegateOnDist on the token and transfers user_amount to the caller. isSigned (lines 370-373) recovers with OpenZeppelin ECDSA and compares with the immutable signer, set once in the constructor (line 262). No function writes the signer. transferUnclaimed (lines 358-364) lets anyone send the whole GTC balance to the timelock once 30 days have passed since deployTime (1621867707, May 2021). At the block the contract holds 0 GTC, so claims are dormant; tokens sent to it would let unclaimed users claim again, until someone sweeps them. The signer account has no code and nonce 0 at the block. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or second signer: isSigned compares only ECDSA.recover with signer (lines 370-373); claimTokens has no other way to pay.
- Ruled out: a setter or upgrade: signer is immutable (line 216), the code is not a proxy and owner()/admin() do not answer.
- Ruled out: path closed for good: claimTokens has no deadline in its requires (lines 298-332); only the balance is 0, and anyone can send GTC to the contract, so the path can reopen.
- Ruled out: key already a contract: the signer has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
