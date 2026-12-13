---
id: reflektor-effb66c7-rotate-signer-before-migrating
format: 2
title: Reflektor whitelist mint stops if its validator key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator key moves to real code; the owner can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  name: Reflektor
  code: verified
  code_url: https://etherscan.io/address/0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd112a479c681caf31d9e7f99bb95ca94c9b664af'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Set a new validator key with setValidator before the current validator's account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  file: Reflektor.sol
  line: 1617
  has: require(isValidSignature(keccak256(abi.encodePacked(msg.sender, qty, nonce)), proof), "Invalid Proof Signature");
  says: the whitelist mint requires a valid signature over the buyer, quantity and nonce
  for:
  - what
- id: compare
  source: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  file: Reflektor.sol
  line: 1738
  has: return merkleAddress == signed.recover(sig);
  says: the recovered signer must equal the stored validator; there is no other check
  for:
  - evidence-1
  - justification
  - what
- id: setvalidator
  source: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  file: Reflektor.sol
  lines:
  - 1742
  - 1743
  has: merkleAddress = validator;
  says: setValidator, owner-only, replaces the validator key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  file: Reflektor.sol
  line: 65
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner functions accept only the owner
  for:
  - evidence-1
- id: setphase
  source: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  file: Reflektor.sol
  lines:
  - 1699
  - 1700
  has: currentPhase = phase;
  says: setPhase, owner-only, sets the mint phase
  for:
  - what
- id: phasecheck
  source: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  file: Reflektor.sol
  line: 1612
  has: require(currentPhase == 1, "Whitelist mint is not ready yet!");
  says: the signed mint runs only in phase 1
  for:
  - what
- id: withdraw
  source: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  file: Reflektor.sol
  lines:
  - 1724
  - 1726
  has: payable(msg.sender).transfer(balance);
  says: mint payments are withdrawn by the owner
  for:
  - whose
- id: validator
  call: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  fn: merkleAddress()(address)
  is: '0xb5643df4c809609230123dfd9b4cc22d286bc747'
  says: the stored validator key
  for:
  - evidence-2
  - what
- id: validatorcode
  code: '0xb5643df4c809609230123dfd9b4cc22d286bc747'
  is: empty
  says: the validator account has no code at the block
  for:
  - notes
- id: phase
  call: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  fn: currentPhase()(uint256)
  is: '3'
  says: the mint is in phase 3, so the signed phase-one mint is closed
  for:
  - what
- id: supply
  call: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  fn: totalSupply()(uint256)
  is: '1829'
  says: 1,829 tokens minted
  for:
  - notes
- id: cap
  call: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  fn: maxPhaseOneSupply()(uint256)
  is: '3000'
  says: the phase-one cap is 3,000, above the supply
  for:
  - notes
- id: owner
  call: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  fn: owner()(address)
  is: '0xd112a479c681caf31d9e7f99bb95ca94c9b664af'
  says: the owner that can set the validator and the phase
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xd112a479c681caf31d9e7f99bb95ca94c9b664af'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xd112a479c681caf31d9e7f99bb95ca94c9b664af'
  is: 262
  says: the owner has sent 262 transactions
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: mint-tx
  tx: '0x69fe3d9d9256a44e2299bb654b4c91b09573277c7ee0c1df9976297b6f64fe90'
  to: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  ok: true
  says: a phaseOneMint call (selector 0x95e9e515) to this contract succeeded
  for:
  - evidence-2
- id: no1271
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  selector: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  fn: isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no1271shift
  bytecode: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  has: 0b135d3f
  for:
  - notes
- id: nolegacy
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the runtime code
  selector: '0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02'
  fn: isValidSignature(bytes,bytes)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-effb66c7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Reflektor (verified): the whitelist mint accepts only ecrecover equal to the stored validator
    (no code, nonce 0), with no ERC-1271 path in any form; the owner (no code, 262 transactions) can replace it
    with setValidator. The mint is closed (phase 3) but the owner can reopen it with setPhase (1,829 of a 3,000
    phase-one cap). Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed
    on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (1738) compares recover with merkleAddress, replaced by owner-only setValidator; phase 3 read so the signed mint is dormant, as the card states; owner live."
  claims: "646f04a81dc8671fd81480364a3d2e2c95b818ddf490cfd72411735251f8d127"
related: []
---

## What happens

This NFT's whitelist mint accepts a buyer only with an ECDSA signature from one validator key the owner stores. If that key's account takes real code, the mint refuses every signature until the owner sets a new key. The mint is closed at this block: the owner set phase 3 and can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0xeffb66c7b83fd47c7b35dc78cc68a28568b75f02#code) compares the recovered signer with the stored validator, which only the owner replaces with setValidator.
- A [whitelist mint](https://etherscan.io/tx/0x69fe3d9d9256a44e2299bb654b4c91b09573277c7ee0c1df9976297b6f64fe90) signed by the validator succeeded in 2022.

## Reviewer notes

### Mechanism

phaseOneMint (lines 1609-1629) requires currentPhase == 1, totalSupply <= maxPhaseOneSupply, an unused nonce, the exact price, and isValidSignature over keccak256(msg.sender, qty, nonce). isValidSignature (lines 1735-1739) wraps the hash as an eth_sign message, recovers it with OpenZeppelin ECDSA (ecrecover) and compares the result with merkleAddress. setValidator (lines 1742-1744, onlyOwner) replaces merkleAddress; setPhase (onlyOwner) picks the phase. At block 26,438,999 the phase is 3, so the signed mint is dormant; supply is 1,829 of a phase-one cap of 3,000, so setPhase(1) by the owner reopens it. The owner is an account without code that has sent 262 transactions. The validator 0xb5643d...c747 has no code and nonce 0; the study's table shows it recovered 266 times in blocks 15,869,131-15,869,732. phaseTwoMint and releaseWave mint without a signature when the owner opens them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: isValidSignature only compares the recovered address (lines 1735-1739), and neither 0x1626ba7e, its shifted form 0x0b135d3f, nor the legacy 0x20c13b0b is in the runtime code.
- Ruled out: a path closed for good: the phase is 3, but the owner is a live account with 262 transactions and can call setPhase(1); supply 1,829 is below the phase-one cap of 3,000.
- Ruled out: a failure with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, and the study lists no replay for this code.
- Ruled out: a proxy or copy: the address runs its own code with no proxy and no other copy in the study's tables.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
