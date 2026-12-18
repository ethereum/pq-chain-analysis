---
id: dachronicle-93e9df69-rotate-signer-before-migrating
format: 2
title: Paid Chronicle NFT mints stop if the agent's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the agent's account takes real code (an EIP-7702 delegation keeps working); nothing
  is locked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  name: DAChronicle
  code: verified
  code_url: https://etherscan.io/address/0x93e9df690ce849784867d4ad84d128abb16542d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the agent's signing key free of real code, or move signing to such a key, before the agent's account
  takes real code.
evidence_level: source
checks:
- id: entry-mint
  source: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  file: src/DAChronicle.sol
  line: 150
  has: ) external override onlyTreasury {
  says: delegateSafeMint can be called only by the authority's treasury
  for:
  - what
- id: entry-uri
  source: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  file: src/DAChronicle.sol
  line: 168
  has: ) external override onlyTreasury cooldownElapsed(tokenId) {
  says: delegateSetTokenURI can be called only by the treasury, after the token's cooldown
  for:
  - what
- id: recover-mint
  source: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  file: src/ERC721DelegatedActions.sol
  line: 94
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signed mint recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: agent-compare-mint
  source: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  file: src/ERC721DelegatedActions.sol
  lines:
  - 95
  - 98
  has: if (signer != owner) {
  says: the recovered signer must equal the authority's chroniclesAgent(), else the mint reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-uri
  source: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  file: src/ERC721DelegatedActions.sol
  line: 136
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signed URI update recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: agent-compare-uri
  source: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  file: src/ERC721DelegatedActions.sol
  lines:
  - 137
  - 140
  has: address owner = getAuthority().chroniclesAgent();
  says: the recovered signer of a URI update must equal the authority's chroniclesAgent()
  for:
  - action
  - evidence-1
  - what
- id: oz-ecrecover
  source: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's ECDSA library calls the ecrecover precompile, which EIP-8151 empties for accounts with real
    code
  for:
  - evidence-1
  - justification
  - what
- id: authority
  call: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  fn: getAuthority()(address)
  args: []
  is: '0x975f1dac2fc1f24a86284c9c95059f78382bbacb'
  says: the authority contract that names the agent and the treasury
  for:
  - what
- id: agent
  call: '0x975f1dac2fc1f24a86284c9c95059f78382bbacb'
  fn: chroniclesAgent()(address)
  args: []
  is: '0x1d1235f8a417f4dbd829ee7688a53686342e7833'
  says: the chronicles agent whose signature the contract requires
  for:
  - action
  - what
- id: agent-code
  code: '0x1d1235f8a417f4dbd829ee7688a53686342e7833'
  is: empty
  says: the agent account holds no code at the block, so its signatures count today
  for:
  - action
  - justification
  - what
- id: treasury
  call: '0x975f1dac2fc1f24a86284c9c95059f78382bbacb'
  fn: treasury()(address)
  args: []
  is: '0x1ea55022826e48c465b02ec8c4ca522b5e0aee82'
  says: the authority names a treasury, the caller the signed entries require
  for:
  - what
- id: cooldown-flag
  call: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  fn: s_cooldownEnabled()(bool)
  args: []
  is: false
  says: URI cooldowns are switched off at the block
  for:
  - notes
- id: t-points
  call: '0x1ea55022826e48c465b02ec8c4ca522b5e0aee82'
  fn: i_daChronicle()(address)
  args: []
  is: '0x93e9df690ce849784867d4ad84d128abb16542d9'
  says: the treasury's chronicle contract is this address
  for:
  - evidence-2
  - what
- id: t-mint-pay
  source: '0x1ea55022826e48c465b02ec8c4ca522b5e0aee82'
  file: src/DACTreasury.sol
  line: 309
  has: if (isSale && msg.value < s_nftSalePriceWEI) {
  says: a sale mint through the treasury requires the ETH price
  for:
  - evidence-2
  - what
- id: t-mint-call
  source: '0x1ea55022826e48c465b02ec8c4ca522b5e0aee82'
  file: src/DACTreasury.sol
  line: 319
  has: i_daChronicle.delegateSafeMint(isSale, to, tokenId, uri, deadline, v, r, s, beneficiary);
  says: the treasury's mintNFT calls the signed mint here
  for:
  - evidence-2
  - what
- id: t-uri-pay
  source: '0x1ea55022826e48c465b02ec8c4ca522b5e0aee82'
  file: src/DACTreasury.sol
  line: 348
  has: bool success = i_dacToken.transferFrom(msg.sender, address(this), nftSalePriceDAC);
  says: a metadata update through the treasury takes the DAC token price from the holder
  for:
  - evidence-2
  - what
- id: t-uri-call
  source: '0x1ea55022826e48c465b02ec8c4ca522b5e0aee82'
  file: src/DACTreasury.sol
  line: 354
  has: i_daChronicle.delegateSetTokenURI(applyDiscount, tokenId, newUri, deadline, v, r, s);
  says: the treasury's update calls the signed URI update here
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-93e9df69, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to rotate-signer-before-migrating, INFORMATIONAL PQ-17 (confirmed):
    DAChronicle''s paid mints and updates through its treasury need the chronicles agent''s ECDSA signature, a stored
    signer; the agent''s own direct calls take no payment. Live: the agent has no code at the block and the treasury
    points at this contract. The first card check and refuter rejected PQ-19; the card was moved to PQ-17, the refuter
    agreed and the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC721DelegatedActions.sol 94-98/136-140 require ECDSA.recover == chroniclesAgent, onlyTreasury entries; node shows agent has no code, treasury is caller, cooldowns off; no ERC-1271 in source"
  claims: "aeb549aa1da2ce98785a2316d6ccc4fe6c2c202d7e4382f062ea4a1ef57399a4"
related: []
---

## What happens

Buyers pay the treasury for sale mints and metadata updates; it passes on a message the chronicles agent signed, which this contract checks with ECDSA. The agent has no code today. If its account takes real code, its signatures stop counting and paid mints and updates stop.

## Evidence

- [delegateSafeMint and delegateSetTokenURI](https://etherscan.io/address/0x93e9df690ce849784867d4ad84d128abb16542d9#code) recover an ECDSA signature and require the chronicles agent; no ERC-1271 path.
- The [treasury](https://etherscan.io/address/0x1ea55022826e48c465b02ec8c4ca522b5e0aee82#code) takes ETH for sale mints and tokens for updates, then calls these functions with the agent's signature.

## Reviewer notes

### Mechanism

The treasury (DACTreasury, i_daChronicle = this contract) takes ETH in mintNFT (price check line 309) and tokens in updateNFTPerspectiveWithDAC (line 348), then calls delegateSafeMint (319) or delegateSetTokenURI (354) with the agent's signature. Here both entries are onlyTreasury: the authority's treasury() must be the caller (DACAccessManaged.sol 155-160). _delegateSafeMint / _delegateSetTokenURI (ERC721DelegatedActions.sol 74-103, 117-143) build an EIP-712 hash with a per-token nonce, recover it with OpenZeppelin 5.1 ECDSA.recover (plain ecrecover) and require getAuthority().chroniclesAgent(). At the block the authority 0x975f…bacb names agent 0x1d12…7833 (no code) and treasury 0x1ea5…ee82, and URI cooldowns are off, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an agent with real code: none in the source (no isValidSignature, no SignatureChecker); ECDSA.recover only.
- Ruled out: a direct twin (PQ-19): the agent's own safeMint and setTokenURI (DAChronicle.sol 180-198) mint and update without payment, so they do not replace the paid treasury flow.
- Ruled out: an implementation used through proxies: the constructor sets the authority and settings, and the treasury's immutable i_daChronicle points at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
