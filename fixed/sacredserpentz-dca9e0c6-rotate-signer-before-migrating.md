---
id: sacredserpentz-dca9e0c6-rotate-signer-before-migrating
format: 2
title: Serpentz whitelist mints stop if a signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can set a new signer key at any
  time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  name: SacredSerpentz
  code: verified
  code_url: https://etherscan.io/address/0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9fad080681e7fb2a1a7023af19eeadc07c119f79'
value:
  usd: 16
  whose: operator
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Replace a signer key with changeVIPSignerAddress or changeWLSignerAddress before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  line: 1038
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: vipsig
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  lines:
  - 2428
  - 2433
  has: if(signerAddressVIP != keccak256(
  says: VIPMint reverts unless the recovered address is the stored VIP signer
  for:
  - evidence-1
  - justification
  - what
- id: wlsig
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  lines:
  - 2460
  - 2465
  has: if(signerAddressWL != keccak256(
  says: WLMint reverts unless the recovered address is the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: vipstep
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  line: 2426
  has: if(sellingStep != Step.VIPSale) revert("VIP Mint is not open");
  says: VIPMint is open only at step VIPSale (1)
  for:
  - what
- id: wlstep
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  line: 2457
  has: if(sellingStep != Step.WhitelistSale) revert("WL Mint not live.");
  says: WLMint is open only at step WhitelistSale (2)
  for:
  - what
- id: step
  call: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  fn: sellingStep()(uint8)
  is: 3
  says: the sale is at step PublicSale, so both signed mints are closed
  for:
  - what
- id: setstep
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  lines:
  - 2476
  - 2477
  has: function setStep(uint _step) external onlyOwner {
  says: the owner sets the sale step
  for:
  - evidence-2
  - what
- id: rotate-vip
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  line: 2408
  has: function changeVIPSignerAddress(address newSigner) external onlyOwner{
  says: the owner replaces the VIP signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-wl
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  line: 2412
  has: function changeWLSignerAddress(address newSigner) external onlyOwner{
  says: the owner replaces the whitelist signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  fn: owner()(address)
  is: '0x9fad080681e7fb2a1a7023af19eeadc07c119f79'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x9fad080681e7fb2a1a7023af19eeadc07c119f79'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x9fad080681e7fb2a1a7023af19eeadc07c119f79'
  is: 13
  says: the owner has sent transactions; it is a live key
  for:
  - justification
  - what
- id: signer-vip
  storage: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  slot: 16
  is: '0x000000000000000000000000d88306b19a660836379dab1845624b3a87998917'
  says: the stored VIP signer is set
  for:
  - what
- id: signer-wl
  storage: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  slot: 17
  is: '0x0000000000000000000000006d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: the stored whitelist signer is set
  for:
  - what
- id: team
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  lines:
  - 2400
  - 2401
  has: PaymentSplitter(_team, _teamShares)
  says: the contract's ETH is split among team payees set at construction
  for:
  - whose
- id: release
  source: '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  file: SacredSerpentz.sol
  lines:
  - 2506
  - 2508
  has: release(payable(payee(i)));
  says: releaseAll pays the held ETH out to the payees
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1'
  is: 8800000000000000
  says: the contract holds 0.0088 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-dca9e0c6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sacred Serpentz: VIP and WL mints need an ECDSA signature from one of two stored signer keys,
    no ERC-1271; the live owner can replace either key and reopen the sales. PQ-17 migration notice, INFORMATIONAL
    from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VIPMint/WLMint compare ecrecover with slots 16/17; owner-only setters and setStep; sellingStep 3; owner EOA nonce 13"
  claims: "5966ee12d780b5bfac15240980f47c8024dccf8219991f9fe15f0e27b9d99272"
related: []
---

## What happens

This NFT lets VIP and whitelist wallets mint with an ECDSA signature from one of two stored signer keys. Both signed sales are closed at the block, as the public sale is open; the owner can reopen them. A signer whose account takes real code is refused until the owner sets a new key.

## Evidence

- [VIPMint and WLMint](https://etherscan.io/address/0xdca9e0c6d45eeee6cbbeaae37ba2f310230d27d1#code) recover the signature with ECDSA and compare it with the stored signer key.
- The [owner](https://etherscan.io/address/0x9fad080681e7fb2a1a7023af19eeadc07c119f79) replaces either key with changeVIPSignerAddress or changeWLSignerAddress, and opens a sale with setStep.

## Reviewer notes

### Mechanism

VIPMint (lines 2425-2438) and WLMint (lines 2452-2471) hash the caller's address as an Ethereum signed message, recover the signer with OpenZeppelin ECDSA (ecrecover, line 1038) and revert unless it equals signerAddressVIP or signerAddressWL (storage slots 16 and 17). Each also requires sellingStep to be VIPSale or WhitelistSale. At the block sellingStep is 3 (PublicSale), so neither signed mint is open; the owner, an EOA with nonce 13, can call setStep to reopen either and changeVIPSignerAddress or changeWLSignerAddress (onlyOwner) to replace either key. The ETH held is released to the PaymentSplitter payees set at construction as the team.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the signed mints compare only the ECDSA recovery with the stored key (lines 2428-2433, 2460-2465).
- Ruled out: a closed path: the signed sales are closed at the block, but the owner is a live EOA (nonce 13) and setStep can reopen them; VIP supply (1,582 minted of 1,888) is not exhausted.
- Ruled out: unset or contract keys: slots 16 and 17 hold the two EOAs (no code) that the public recovery table shows were recovered in 2022.
- Ruled out: a gas fault: the recovery goes through Solidity's ecrecover with all gas; no copies of this code are known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
