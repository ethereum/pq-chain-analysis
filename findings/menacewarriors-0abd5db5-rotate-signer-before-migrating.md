---
id: menacewarriors-0abd5db5-rotate-signer-before-migrating
format: 2
title: Menace Warriors whitelist signers must rotate keys before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer takes real code; the owner can replace the key first, and both signed mints
  are closed now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  name: MenaceWarriors
  code: verified
  code_url: https://etherscan.io/address/0x0abd5db5b817100c386047fc3e393713fcd7c3ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c94e8b06b26bef815eb0e332ec96835a47f29a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the owner call changeVIPSignerAddress or changeWLSignerAddress before a signer account moves to real
  code.
evidence_level: source
checks:
- id: decl
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2363
  has: contract MenaceWarriors is Ownable, ERC721A, PaymentSplitter {
  says: the contract is declared as MenaceWarriors
  for:
  - name
- id: name
  call: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  fn: name()(string)
  is: Menace Warriors
  says: the token's name is Menace Warriors
  for:
  - what
- id: ecrec
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 1037
  has: address signer = ecrecover(hash, v, r, s);
  says: signatures are recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: vipcmp
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2424
  has: if(signerAddressVIP != keccak256(
  says: VIPMint compares the recovered address with the stored VIP signer
  for:
  - evidence-1
  - justification
  - what
- id: wlcmp
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2458
  has: if(signerAddressWL != keccak256(
  says: WLMint compares the recovered address with the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: vipsig
  storage: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  slot: '0x10'
  is: '0x000000000000000000000000d88306b19a660836379dab1845624b3a87998917'
  says: the VIP signer slot holds an address
  for:
  - what
- id: wlsig
  storage: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  slot: '0x11'
  is: '0x0000000000000000000000006d5cffbcbef82b9e7e302a195ffdb282c188addb'
  says: the whitelist signer slot holds an address
  for:
  - what
- id: vipset
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2408
  has: function changeVIPSignerAddress(address newSigner) external onlyOwner{
  says: the owner replaces the VIP signer
  for:
  - action
  - justification
  - what
- id: wlset
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2412
  has: function changeWLSignerAddress(address newSigner) external onlyOwner{
  says: the owner replaces the whitelist signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  fn: owner()(address)
  is: '0x4C94e8B06B26bEF815eB0E332EC96835A47F29a9'
  says: the owner at the block is a set address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x4c94e8b06b26bef815eb0e332ec96835a47f29a9'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: ownernonce
  nonce: '0x4c94e8b06b26bef815eb0e332ec96835a47f29a9'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
- id: signercode1
  code: '0xd88306b19a660836379dab1845624b3a87998917'
  is: empty
  says: the VIP signer account has no code
  for:
  - notes
- id: signercode2
  code: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  is: empty
  says: the whitelist signer account has no code
  for:
  - notes
- id: signernonce1
  nonce: '0xd88306b19a660836379dab1845624b3a87998917'
  min: 1
  says: the VIP signer account has sent transactions
  for:
  - notes
- id: signernonce2
  nonce: '0x6d5cffbcbef82b9e7e302a195ffdb282c188addb'
  min: 1
  says: the whitelist signer account has sent transactions
  for:
  - notes
- id: no1271
  selector: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
- id: vipstep
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2422
  has: if(sellingStep != Step.VIPSale) revert("VIP Mint is not open");
  says: VIPMint requires the VIP step
  for:
  - what
- id: wlstep
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2455
  has: if(sellingStep != Step.WhitelistSale) revert("WL Mint not live.");
  says: WLMint requires the whitelist step
  for:
  - what
- id: step
  call: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  fn: sellingStep()(uint8)
  is: '3'
  says: the sale step is 3, the public sale step
  for:
  - justification
  - what
- id: stepset
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2482
  has: function setStep(uint _step) external onlyOwner {
  says: the owner sets the sale step
  for:
  - what
- id: vipclosed
  call: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  fn: VIPMint(address,uint256,bytes)
  args:
  - '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  - '1'
  - 0x
  reverts_with: VIP Mint is not open
  says: VIPMint reverts at the block because the step is not VIP
  for:
  - justification
  - what
- id: wlclosed
  call: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  fn: WLMint(address,uint256,bytes)
  args:
  - '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  - '1'
  - 0x
  reverts_with: WL Mint not live.
  says: WLMint reverts at the block because the step is not whitelist
  for:
  - justification
  - what
- id: supply
  call: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  fn: totalSupply()(uint256)
  is: '1500'
  says: 1,500 tokens are minted
  for:
  - notes
- id: capvip
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2423
  has: if(totalSupply() + _quantity > MAX_SUPPLY) revert("Max supply for VIP exceeded");
  says: VIPMint's supply cap line
  for:
  - notes
- id: capwl
  source: '0x0abd5db5b817100c386047fc3e393713fcd7c3ae'
  file: MenaceWarriors.sol
  line: 2456
  has: if(totalSupply() + _quantity > (MAX_SUPPLY - MAX_VIP)) revert("Max supply exceeded for WL exceeded");
  says: WLMint's supply cap line
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0abd5db5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled under the gate''s rule on confirmed cards (#2224): the draft keeps the same text and
    checks; value.whose stays empty because no check shows whose money is at stake, so the card carries that as
    a question and is a candidate; the author''s, refuter''s and reviewer''s earlier verdicts on the claims stand
    (a new reviewer verdict is recorded for the candidate).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim is backed: ecrecover compared with stored signers (MenaceWarriors.sol:1037,2424,2458), owner setters (2408,2412), step 3 and both mints revert at the block (rule 6 state: closed)."
  claims: "70cb8cf773a70a908ffe509fb2a214eb01424972aa5a18b55b5d4745b3ee6168"
related: []
---

## What happens

Menace Warriors checks a stored signer key, set by its owner, on its VIP and whitelist mints. A signer whose account takes real code stops counting. Both signed mints are closed now: the sale is at its public step, and the owner can change the step.

## Evidence

- [VIPMint and WLMint](https://etherscan.io/address/0x0abd5db5b817100c386047fc3e393713fcd7c3ae#code) recover the signature with ECDSA and compare it with the stored signer.

## Reviewer notes

### Mechanism

vipcmp, wlcmp and ecrec: each signed mint compares the ECDSA-recovered address with a stored signer. vipsig, wlsig: the two stored signers. vipset, wlset, owner: the owner replaces either. no1271: no ERC-1271 selector in the code. step, vipstep, wlstep, stepset, vipclosed, wlclosed: the step guard, its value, and that both mints revert at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for signers with code: no1271 shows the selector is absent from the code.
- Ruled out: Signer already has real code: signercode1 and signercode2 show both signer accounts are empty at the block; signernonce1 and signernonce2 show each has sent transactions.
- Ruled out: Owner cannot act: ownercode and ownernonce show the owner account is empty of code and has sent transactions.
- Ruled out: Cap reached: supply shows the minted supply, capvip and capwl the cap lines.

### Questions

- Whose money is at stake is not established: no check shows who holds the token or relies on the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
