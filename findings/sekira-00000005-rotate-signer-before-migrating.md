---
id: sekira-00000005-rotate-signer-before-migrating
format: 2
title: SeKira presale and raffle passes stop if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000059619cdddc056910672abc90887136a95'
  name: SeKira
  code: verified
  code_url: https://etherscan.io/address/0x000000059619cdddc056910672abc90887136a95#code
  copies: 1
  upgradeable: 'no'
  admin: '0x719d131dfd468bdba4c97529eeb39d9c95db5e59'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 50
impact: liveness
action: Transfer ownership to a key that signs mint passes before moving the owner account to real code, or sell
  through the public sale.
evidence_level: source
checks:
- id: name
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: contracts/SeKira.sol
  line: 11
  has: contract SeKira is ERC721A, EIP712, IERC2981, Ownable {
  says: the verified contract is named SeKira
  for:
  - name
- id: ecdsa
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: contracts/SeKira.sol
  line: 67
  has: 'require(ecrecover(digest, v, r, s) == address(owner()), "SeKira: invalid signature");'
  says: the mint pass is recovered with ECDSA and must come from the owner, with no other check
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: contracts/SeKira.sol
  lines:
  - 85
  - 98
  has: verifySig(PRESALE_HASH, r, s, v)
  says: the paid presale mint needs the owner's pass
  for:
  - evidence-1
  - what
- id: raffle
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: contracts/SeKira.sol
  lines:
  - 101
  - 114
  has: verifySig(RAFFLE_SALE_HASH, r, s, v)
  says: the paid raffle mint needs the owner's pass
  for:
  - evidence-1
  - what
- id: public
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: contracts/SeKira.sol
  lines:
  - 117
  - 126
  has: function sekiraPublicMint(uint8 amount) external payable botDefender {
  says: the public mint needs no signature
  for:
  - action
  - evidence-2
- id: setpresale
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: contracts/SeKira.sol
  lines:
  - 210
  - 233
  has: function setRaffleSaleState(bool newState) external onlyOwner {
  says: the owner alone opens and closes the presale, raffle and public sales
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 62
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing key, to another address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x000000059619cdddc056910672abc90887136a95'
  fn: owner()(address)
  is: '0x719d131dfd468bdba4c97529eeb39d9c95db5e59'
  says: the owner whose signature the mints accept
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x719d131dfd468bdba4c97529eeb39d9c95db5e59'
  is: empty
  says: the owner is a plain account without code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x719d131dfd468bdba4c97529eeb39d9c95db5e59'
  is: 89
  says: the owner has sent 89 transactions, so it is live
  for:
  - notes
- id: config
  call: '0x000000059619cdddc056910672abc90887136a95'
  fn: _config()(uint16,uint16,uint16,uint16,uint16,uint16,uint16,bool,bool,bool)
  is:
  - '5555'
  - '55'
  - '1200'
  - '1500'
  - '1500'
  - '500'
  - '2'
  - false
  - false
  - false
  says: presale, raffle and public sale are all closed at the block
  for:
  - what
- id: supply
  call: '0x000000059619cdddc056910672abc90887136a95'
  fn: totalSupply()(uint256)
  is: '3201'
  says: 3,201 tokens minted, below the public cap of 5,500
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x000000059619cdddc056910672abc90887136a95'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: withdraw
  source: '0x000000059619cdddc056910672abc90887136a95'
  file: contracts/SeKira.sol
  lines:
  - 235
  - 236
  has: Address.sendValue(payable(msg.sender), address(this).balance);
  says: only the owner withdraws the mint proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000005, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: mint proceeds are withdrawable only by the owner (withdraw, lines 235-237) and the contract
    holds 0 ETH; whose should be operator, not users (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SeKira: presale and raffle passes must be signed by owner() (ECDSA); the live owner can transferOwnership.
    Dormant (sales off, owner can reopen). PQ-17 INFORMATIONAL. Correction by the reader after the refuter''s objection:
    whose is operator (only the owner withdraws mint proceeds).'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified SeKira: passes signed by owner() via ECDSA, no 1271; the live owner can transferOwnership; sales closed, owner can reopen (dormant); whose operator by withdraw. PQ-17 INFORMATIONAL."
  claims: "f73337c248cb4fdec389f63c10919370b9a26ed3989180deb4af25fa4ad1068d"
related: []
---

## What happens

SeKira's presale and raffle mints need a pass that the contract's owner signs with ECDSA for the buyer. Both sales are closed at this block; the owner, a plain account today, can reopen them. If the owner's account takes real code, its passes stop verifying; an EIP-7702 delegation keeps working.

## Evidence

- [verifySig](https://etherscan.io/address/0x000000059619cdddc056910672abc90887136a95#code) requires the recovered signer to equal owner() for the presale and raffle mints.
- The [owner](https://etherscan.io/address/0x719d131dfd468bdba4c97529eeb39d9c95db5e59) can transfer ownership, reopen the sales or open a public sale that needs no pass.

## Reviewer notes

### Mechanism

sekiraPresaleMint and sekiraRaffleSaleMint (SeKira.sol lines 85-115) run the verifySig modifier (lines 57-69): it hashes the sale's method hash with msg.sender under EIP-712, wraps it in the eth_sign prefix, and requires ecrecover(digest, v, r, s) == owner(). The mint then checks the sale flag in _config, the public supply cap (5,555 minus 55 reserved) and a per-buyer limit of 2. Signed path state at block 26,438,999: isPresaleActive, isRaffleSaleActive and isPublicSaleActive are all false, so the signed path is dormant; totalSupply is 3,201, below the 5,500 public cap, so supply remains. The owner (an account with no code and nonce 89) can reopen either sale with setPresaleState or setRaffleSaleState (onlyOwner), and can replace the key with transferOwnership, or remove it with renounceOwnership. Only the owner can replace the key or route around the signed path: sekiraPublicMint needs no signature once the owner opens the public sale, and sekiraDevMint mints the dev reserve on the owner's call. The contract is not upgradeable; no other role exists. Corrected by the reader after the refuter's objection: whose is operator, since only the owner withdraws the mint proceeds (lines 235-236) and the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: verifySig has none (lines 57-69).
- Ruled out: a closed-for-good path: the sale flags have owner-only setters and the owner is a live account (nonce 89, no code).
- Ruled out: a rated issue: no gas amount is fixed in the code for the recovery; the three latest calls the dossier traced are setApprovalForAll calls (direct or batched), not signed mints, and the public recovery table shows signed mints only in blocks 14,256,839 to 14,277,993, all recovering 0x705b9c9a01e27d528c9e8b4bf05b479262f2565b, the owner at block 14,277,993.
- Ruled out: holdings: the contract holds no ETH at the block (Multicall3 getEthBalance), so what is at stake is the buyers' access to signed mints, not funds held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
