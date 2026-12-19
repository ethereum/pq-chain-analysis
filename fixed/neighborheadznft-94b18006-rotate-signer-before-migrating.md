---
id: neighborheadznft-94b18006-rotate-signer-before-migrating
format: 2
title: NFT mint verifier must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Mints stop only if the verifier moves to real code; the admin can add a new verifier key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  name: NeighborheadzNFT
  code: verified
  code_url: https://etherscan.io/address/0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33c270d8f44c760819e751c928323331c3185e0f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new verifier key with setVerifier before moving the verifier account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  file: contracts/NeighborheadzNFT.sol
  line: 193
  has: 'require(_verifiers[_verifiedHash.toEthSignedMessageHash().recover(sig)], "NBHZ: Unauthorized");'
  says: the mint recovers the signer with ECDSA and requires it to be a stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  file: contracts/NeighborheadzNFT.sol
  lines:
  - 224
  - 228
  has: _mintNFT(salt, sig);
  says: the public mint always goes through the signed check
  for:
  - what
- id: setter
  source: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  file: contracts/NeighborheadzNFT.sol
  lines:
  - 104
  - 106
  has: function setVerifier(address verifier_) external onlyAdmin {
  says: the admin can add a verifier key
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x33c270d8f44c760819e751c928323331c3185e0f'
  is: true
  says: the owner account holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: verifier
  call: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  fn: isVerifier(address)(bool)
  args:
  - '0x33c270d8f44c760819e751c928323331c3185e0f'
  is: true
  says: the owner account is a verifier at the block
  for:
  - action
  - evidence-2
  - what
- id: eoa
  code: '0x33c270d8f44c760819e751c928323331c3185e0f'
  is: empty
  says: the verifier account has no code at the block
  for:
  - what
- id: count
  call: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  fn: tokenCount()(uint256)
  is: 31
  says: the token counter reads 31 from a start index of 30, so one token is minted
  for:
  - what
- id: supply
  call: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  fn: totalSupply()(uint256)
  is: 5555
  says: the cap is 5,555 tokens
  for:
  - what
- id: root
  call: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  fn: preSaleRoot()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the presale check lets a holder of a verifier signature mint
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: forward
  source: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  file: contracts/NeighborheadzNFT.sol
  line: 196
  has: Address.sendValue(_fundRecipient, msg.value);
  says: each mint forwards its payment to the fund recipient
  for:
  - notes
- id: start-index
  storage: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  slot: '0xd'
  is: '0x000000000000000000000000000000000000000000000000000000000000001e'
  says: _startIndex is 30
  for:
  - what
- id: token-31
  call: '0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05'
  fn: ownerOf(uint256)(address)
  args:
  - 31
  is: '0x000000000000000000000000000000000000dEaD'
  says: token 31 exists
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
- who: r-94b18006, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: NeighborHeadz public mint needs a plain ECDSA signature from a verifier
    key the contract stores (no ERC-1271); the admin can add a verifier with setVerifier. Open question: verifiers
    are a mapping with no events, so other keys cannot be listed (candidate). One refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires a stored verifier via ECDSA.recover only (line 193); setVerifier (104-106) is onlyAdmin; owner is admin, verifier, no code; root 0, index 31<5555"
  claims: "5c7f97fe51078ea054d8b87c8e2f0fdc484b36e0f5d0905d51406ab0e91226c5"
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs an ECDSA signature from a stored verifier (line 193, no ERC-1271); the path is open (root 0, 31<5555); the admin EOA is a verifier and can call setVerifier (104-106)"
  claims: "8861b2d27d43340e4720c83f47464a99a02233de20697bed6985bfcac77b4769"
related: []
---

## What happens

Neighborheadz public mints need a signature from a verifier key the contract stores. The mint is open: one token is minted (counter starts at index 30). If the verifier account takes real code, its signatures stop counting and mints fail; EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05#code) recovers the signer with ECDSA and requires it to be a stored verifier.
- [setVerifier](https://etherscan.io/address/0x94b18006fbad07304ab3b2ebbdf3c96ac0fa9d05#code) lets the admin add a verifier; the owner account holds the admin role and is a verifier.

## Reviewer notes

### Mechanism

mint (lines 224-228) checks the presale proof (preSaleRoot reads 0x00…00 at the block), then _mintNFT (lines 187-199) hashes the caller and a salt, recovers the signer of that hash with OpenZeppelin ECDSA.recover and requires _verifiers[signer] (line 193). On success it forwards the payment to the fund recipient and mints. The constructor makes the deployer a verifier (line 36). setVerifier and revokeVerifier (lines 104-114) change the set under onlyAdmin (DEFAULT_ADMIN_ROLE). At the block the owner 0x33c270d8f44c760819e751c928323331c3185e0f has no code, is a verifier and holds DEFAULT_ADMIN_ROLE; it can call setVerifier from its own address, which keeps working after it takes code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: _mintNFT calls ECDSA.recover only (line 193), with no isValidSignature call.
- Ruled out: a closed sale: tokenCount 31 is below totalSupply 5,555 and the presale check lets the mint through, so the signed mint is open at the block.
- Ruled out: a direct path for buyers: mint always runs _mintNFT, which requires the signature; mintVIP and giveaway are admin-only mints, not a path for buyers.
- Ruled out: funds at stake here: the contract holds no ETH; each mint forwards its payment to the fund recipient (line 196).

### Questions

- Other verifier keys may have been added with setVerifier, which emits no event; only the owner's status is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
