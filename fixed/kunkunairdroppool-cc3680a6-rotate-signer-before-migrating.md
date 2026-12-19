---
id: kunkunairdroppool-cc3680a6-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if the pool's signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only once the signer key's account takes real code; the owner can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  name: KunkunAirdropPool
  code: verified
  code_url: https://etherscan.io/address/0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2d8b222bb760fb2d99a5427bf14b764d7924d50c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the old one with delSigner before the signer key's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  file: KunkunAirdropPool.sol
  line: 1668
  has: return signers.contains(ECDSA.recover(ECDSA.toEthSignedMessageHash(message), signature));
  says: the signature is recovered with ECDSA and accepted only if the address is in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: claimsig
  source: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  file: KunkunAirdropPool.sol
  lines:
  - 1775
  - 1790
  has: _signers.requireValidSignature(message, signature);
  says: claim requires a valid signer signature before it transfers tokens to the caller
  for:
  - evidence-1
  - what
- id: addsigner
  source: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  file: KunkunAirdropPool.sol
  lines:
  - 1846
  - 1848
  has: 'function addSigner(address val) public onlyOwner() { require(val != address(0), "SmallDog: val is the zero
    address"); _signers.add(val);'
  says: the owner can add a signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delsigner
  source: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  file: KunkunAirdropPool.sol
  lines:
  - 1851
  - 1853
  has: return _signers.remove(signer);
  says: the owner can remove a signer key
  for:
  - action
  - evidence-2
- id: open
  source: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  file: KunkunAirdropPool.sol
  lines:
  - 1742
  - 1749
  has: require(started, "not started");
  says: claims need started to be true, and open toggles it for the owner
  for:
  - what
- id: signers
  call: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  fn: getSigners()(address[])
  is:
  - '0xb9a5927c9c67c85a13815202e1b07671001b3572'
  says: the signer set holds one key
  for:
  - what
- id: signercode
  code: '0xb9a5927c9c67c85a13815202e1b07671001b3572'
  is: empty
  says: the signer key's account has no code
  for:
  - what
- id: started
  call: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  fn: started()(bool)
  is: false
  says: claims are switched off at the block
  for:
  - what
- id: owner
  call: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  fn: owner()(address)
  is: '0x2d8b222bb760fb2d99a5427bf14b764d7924d50c'
  says: the owner who can switch claims on and change signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x2d8b222bb760fb2d99a5427bf14b764d7924d50c'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x2d8b222bb760fb2d99a5427bf14b764d7924d50c'
  is: 18
  says: the owner has sent 18 transactions, a live key
  for:
  - what
- id: symbol
  call: '0x79fcdf38a7c75c40f45c3e2da8c0ebcb7497fd1c'
  fn: symbol()(string)
  is: KUNKUN
  says: the pool's token is KUNKUN
  for:
  - what
- id: tokenaddr
  call: '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  fn: token()(address)
  is: '0x79fcdf38a7c75c40f45c3e2da8c0ebcb7497fd1c'
  says: the token the pool pays out
  for:
  - what
- id: balance
  call: '0x79fcdf38a7c75c40f45c3e2da8c0ebcb7497fd1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0'
  is: '180881400000000000000000000000000'
  says: the pool holds 180,881,400,000,000 KUNKUN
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
- who: r-cc3680a6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: KUNKUN airdrop pool claims need one stored signer; owner can addSigner/delSigner;
    claims off but the live owner can open them. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "3743e39d298c3cd9021e045548a65e094630720026ca302035c23a1df8cf8730"
related: []
---

## What happens

This pool pays KUNKUN tokens to a claimer only with an ECDSA signature from its one listed signer key. Claims are switched off now; the owner can switch them on. If the key's account takes real code, claims fail until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [validSignature](https://etherscan.io/address/0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0#code) recovers the signer with ECDSA and accepts it only if it is in the stored signer list.
- [addSigner and delSigner](https://etherscan.io/address/0xcc3680a6bcafa82f1b07f06bffbf9d45e332fea0#code) let the owner change that list.

## Reviewer notes

### Mechanism

claim and claimWithWhiteList (lines 1775-1838) both pass the isOpen modifier (line 1743, started must be true), check the nonce is unused and the caller has not claimed, then call requireValidSignature on abi.encode(this, caller, nonce[, referrer]). validSignature (line 1668) recovers the address with OpenZeppelin ECDSA (ecrecover, line 1204) over the eth-signed hash and requires it to be in the _signers set; there is no ERC-1271 or code-size branch. On success the pool transfers KUNKUN to the caller (and a referral share). addSigner and delSigner (lines 1846-1854) are onlyOwner. At block 26,438,999: getSigners returns one key, 0xb9a5927c9c67c85a13815202e1b07671001b3572 (no code, nonce 0); started is false, so both claim functions revert with 'not started'; open (line 1747, onlyOwner) toggles started; owner is 0x2d8b222bb760fb2d99a5427bf14b764d7924d50c, an account without code with nonce 18. The pool holds 180,881,400,000,000 KUNKUN (18 decimals) of a supply of 199,882,000,000,000. claimedCount is 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validSignature (line 1668) only recovers with ECDSA and checks set membership.
- Ruled out: a gas amount fixed in the code: the recovery uses the Solidity ecrecover builtin through OpenZeppelin ECDSA (line 1204), which forwards all gas.
- Ruled out: the path being closed for good: started is false, but open (lines 1747-1748) is onlyOwner and the owner is an account without code that has sent 18 transactions.
- Ruled out: a direct path for claimers: none; the owner can move the pool's KUNKUN out with withdraw (lines 1859-1862) without a signature, which is the owner's path, not a claimer's.
- Ruled out: an unset key: getSigners returns one non-zero key without code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
