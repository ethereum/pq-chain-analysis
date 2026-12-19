---
id: rareshoe-963b9e20-rotate-signer-before-migrating
format: 2
title: RareShoe presale stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  name: RareShoe
  code: verified
  code_url: https://etherscan.io/address/0x963b9e20321cab408f3b35520f0fe3f54148f508#code
  copies: 1
  upgradeable: 'no'
  admin: '0x030839c3a0f71cd56b38ffd51bda3f811a003d41'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  file: contracts/RareShoe.sol
  line: 23
  has: require(_signerAddress == recoverAddress(msg.sender, freeMints, signature), "user cannot mint");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  file: contracts/RareShoe.sol
  line: 86
  has: return ECDSA.recover(_hash(account, freeMints), signature);
  says: the signer is recovered with ECDSA
  for:
  - what
- id: presale
  source: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  file: contracts/RareShoe.sol
  lines:
  - 56
  - 59
  has: function mintPreSale(uint quantity, uint freeMints, bytes calldata signature) external payable validSignature(freeMints,
    signature) {
  says: the presale mint requires the signer's signature and payment
  for:
  - what
- id: rotate
  source: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  file: contracts/RareShoe.sol
  lines:
  - 109
  - 111
  has: function setSignerAddress(address signerAddress) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  file: contracts/RareShoe.sol
  lines:
  - 113
  - 115
  has: function withdrawAll() external onlyOwner {
  says: the mint proceeds go to the owner
  for:
  - whose
- id: signer
  storage: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  slot: '0x9'
  is: '0x0000000000000000000000003115fef0931af890bd4e600fd5f19591430663c1'
  says: the stored signer is set
  for:
  - what
- id: signereoa
  code: '0x3115fef0931af890bd4e600fd5f19591430663c1'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: owner
  call: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  fn: owner()(address)
  is: '0x030839c3a0f71cd56b38ffd51bda3f811a003d41'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownereoa
  code: '0x030839c3a0f71cd56b38ffd51bda3f811a003d41'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: ownerlive
  nonce: '0x030839c3a0f71cd56b38ffd51bda3f811a003d41'
  is: 246
  says: the owner has sent 246 transactions
  for:
  - justification
- id: price
  call: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  fn: price()(uint256)
  is: '80000000000000000'
  says: a mint costs 0.08 ETH
  for:
  - what
  - whose
- id: preopen
  call: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  fn: isPreSalesActive()(bool)
  is: 'true'
  says: the presale is open
  for:
  - what
- id: saleclosed
  call: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  fn: isSalesActive()(bool)
  is: 'false'
  says: the public sale is closed
  for:
  - what
- id: supply
  call: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  fn: totalSupply()(uint256)
  is: '2327'
  says: 2,327 tokens are minted
  for:
  - what
- id: max
  call: '0x963b9e20321cab408f3b35520f0fe3f54148f508'
  fn: MAX_SUPPLY()(uint256)
  is: '4444'
  says: the supply is capped at 4,444
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-963b9e20, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card shows an open, used presale, but no presale mint (signature recovery) is seen
    after block 13,806,630 (Dec 2021); the recent calls are NFT activity through another account. The card should
    state that the signed path has been dormant since Dec 2021 and that the live owner could still use it.'
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice. Refuter objection what-1 (presale dormant since Dec 2021) not adopted:
    the card claims only that the presale is open (checked), not that it is used, and dormancy has no re-runnable
    check (dossier gap 24.7M-26.34M, node log range limit); activity is already shown separately.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored signer replaceable by a live owner, a migration notice at INFORMATIONAL; the card claims the presale is open, not that it is used."
  claims: "0954db5ac99b50249e32321570dbdaf4a09c20780fc9cdd2a4ef43ea087b967a"
related: []
---

## What happens

RareShoe's presale mints a shoe for 0.08 ETH only with a signature from one stored signer key. The presale is open, the public sale closed, 2,327 of 4,444 minted. If the signer's account moves to real code, presale mints fail until the owner sets a new key; an EIP-7702 delegation still works.

## Evidence

- [validSignature](https://etherscan.io/address/0x963b9e20321cab408f3b35520f0fe3f54148f508#code) compares the recovered address with the stored signer; the owner replaces it with setSignerAddress.

## Reviewer notes

### Mechanism

mintPreSale (line 56) carries the validSignature modifier (lines 22-25), which requires the stored _signerAddress (slot 9, 0x3115fef0931af890bd4e600fd5f19591430663c1, an account without code) to equal recoverAddress(msg.sender, freeMints, signature). recoverAddress (line 86) uses OpenZeppelin ECDSA.recover, which calls ecrecover (ECDSA.sol line 170) with all gas and reverts on address(0). Under EIP-8151, once the signer's account has real code, the recovery returns nothing and every presale mint reverts. freeMint uses the same modifier but also needs isSalesActive, which is false at the block. setSignerAddress (lines 109-111, onlyOwner) replaces the key; the owner is 0x030839c3a0f71cd56b38ffd51bda3f811a003d41, an account without code that has sent 246 transactions. withdrawAll (lines 113-115) sends the mint proceeds to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: validSignature and recoverAddress have none (lines 22-25, 85-87).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas (ECDSA.sol line 170); no replays are listed for this code.
- Ruled out: a voucher another party already acted on: a presale signature only lets its holder mint and pay; nothing is paid before the check, and the owner can already void it with setSignerAddress or togglePreSales.
- Ruled out: a closed path: isPreSalesActive is true at the block, and the owner, a live account, can toggle both sales.
- Ruled out: a direct path: mint() sells without a signature but needs isSalesActive, false at the block; the owner can open it with toggleSales.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
