---
id: 100yearsofwomen-9d4cf3e1-rotate-signer-before-migrating
format: 2
title: 100 Years of Women presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Passes fail only once the signer key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  name: _100YearsOfWomen
  code: verified
  code_url: https://etherscan.io/address/0x9d4cf3e110279a140108f4b5725a2741d555041c#code
  copies: 4
  family: a00d010f0580de13c16329c0b0d58413
  upgradeable: 'no'
  admin: '0xe4784e4c0af675b48d7c2b2dafed8a27686d3682'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  file: _100YearsOfWomen.sol
  lines:
  - 350
  - 352
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the pass is recovered with ECDSA and compared with the stored presaleSignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  file: _100YearsOfWomen.sol
  lines:
  - 389
  - 394
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint mints only after the signer check passes
  for:
  - evidence-1
  - what
- id: presale-gate
  source: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  file: _100YearsOfWomen.sol
  line: 364
  has: require(isPresaleActive, "PRESALE_IS_NOT_ACTIVE");
  says: presaleMint needs the presale to be on
  for:
  - what
- id: setstate
  source: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  file: _100YearsOfWomen.sol
  lines:
  - 281
  - 287
  has: function setPresaleState(bool _saleActiveState) external onlyOwner {
  says: the owner opens or closes the presale
  for:
  - what
- id: setter
  source: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  file: _100YearsOfWomen.sol
  lines:
  - 334
  - 340
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress, onlyOwner, replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: gift
  source: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  file: _100YearsOfWomen.sol
  lines:
  - 192
  - 207
  has: function gift(address[] calldata receivers, uint256[] calldata mintNumber)
  says: the owner can mint to any address without a pass
  for:
  - what
- id: public
  source: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  file: _100YearsOfWomen.sol
  lines:
  - 251
  - 271
  has: require(isPublicSaleActive, "PUBLIC_SALE_IS_NOT_ACTIVE");
  says: the public mint needs no pass once the owner opens the public sale
  for:
  - what
- id: signer-slot
  storage: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  slot: '0xe'
  is: '0x000000000000000000000000014a114b456e24243900353c4d5fde147cdb97cf'
  says: the stored presale signer is 0x014a114b456e24243900353c4d5fde147cdb97cf
  for:
  - what
- id: signer-code
  code: '0x014a114b456e24243900353c4d5fde147cdb97cf'
  is: empty
  says: the signer's account has no code at the block, so its passes recover today
  for:
  - what
- id: presale-off
  call: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  fn: isPresaleActive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is minted at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x9d4cf3e110279a140108f4b5725a2741d555041c'
  fn: owner()(address)
  is: '0xE4784E4c0af675b48D7c2B2DafED8A27686D3682'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xe4784e4c0af675b48d7c2b2dafed8a27686d3682'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xe4784e4c0af675b48d7c2b2dafed8a27686d3682'
  min: 621
  says: the owner has sent at least 621 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d4cf3e1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 100 Years of Women NFT 0x9d4cf3e1 (HeyMint): the presale mint checks a pass signed with ECDSA against
    the stored signer 0x014a (no code, no ERC-1271); the owner can replace it with setPresaleSignerAddress. INFORMATIONAL
    PQ-17 migration notice. Path dormant, not closed: presale and public sale off and totalSupply 0 at the block;
    the owner, a live account (621 transactions), can reopen the presale with setPresaleState. Holds 0 ETH. Refuter
    agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer is ECDSA-only with no ERC-1271 (lines 350-352); presale is off, owner EOA with nonce 621 can reopen it (281-287) and rotate the key (334-340): dormant, as stated"
  claims: "6fea5fb5c28cc64a6ad996d34c8b2bd6837f2de5e25b868c70e8fae5a139b63b"
related: []
---

## What happens

This NFT contract mints presale tokens to buyers holding a pass signed by one stored key. The presale is off and nothing is minted; the owner can reopen it, and can also mint by gift or a public sale. If the key's account takes real code, passes fail; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0x9d4cf3e110279a140108f4b5725a2741d555041c#code) accepts a pass only if its ECDSA signer equals the stored presale signer.
- [setPresaleSignerAddress](https://etherscan.io/address/0x9d4cf3e110279a140108f4b5725a2741d555041c#code) lets the owner, an account without code that sends transactions, replace that key.
- [isPresaleActive](https://etherscan.io/address/0x9d4cf3e110279a140108f4b5725a2741d555041c#readContract) reads false and totalSupply reads 0.

## Reviewer notes

### Mechanism

presaleMint (lines 358-399) requires isPresaleActive (line 364), per-address and supply caps, the exact price, that messageHash equals keccak256(msg.sender, maximumAllowedMints), and verifySignerAddress (lines 345-353): the ECDSA signer of the eth-signed messageHash must equal presaleSignerAddress (slot 14, 0x014a114b...97cf, no code, nonce 0). Nothing asks ERC-1271. setPresaleSignerAddress (lines 334-340, onlyOwner) replaces the key; setPresaleState (lines 281-287, onlyOwner) opens or closes the presale. The owner 0xe4784e4c...3682 has no code and nonce at least 621. At the block the presale is off, the public sale is off and totalSupply is 0, so the signed path is dormant and the owner can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySignerAddress compares only the ECDSA-recovered address (lines 350-352).
- Ruled out: a closed path: isPresaleActive is false, but setPresaleState (onlyOwner) reopens it and the owner is an account without code with nonce at least 621.
- Ruled out: a direct path for the same act: the owner's gift (lines 192-207) and the public mint (lines 251-276, when the owner opens it) mint without a pass, but not as allowlisted presale mints at the presale price; the signer itself has no direct call, so this stays a stored-key notice.
- Ruled out: a break with nobody migrating: the recovery goes through OpenZeppelin ECDSA.recover with all gas forwarded; the dossier lists no replays and no recoveries for this address.
- Ruled out: the three other addresses running this code family: not read here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
