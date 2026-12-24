---
id: seizon-aadc1fe6-fixed-signer
format: 2
title: Seizon's whitelist mint stops if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  name: Seizon
  code: verified
  code_url: https://etherscan.io/address/0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67#code
  copies: 6
  family: 682c79230563c73d7b9b9837d263d661
  upgradeable: 'no'
  admin: '0x01f09730b893b2869f5ac6aa88773bb5955b88b6'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the deployer account that signs whitelist mints free of real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  file: Seizon.sol
  lines:
  - 648
  - 656
  has: ).recover(signature), "Signer address mismatch.");
  says: whitelistMint mints only when the ECDSA-recovered signer of the caller's address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  file: Seizon.sol
  lines:
  - 584
  - 657
  has: _signerAddress = msg.sender;
  says: the contract sets the signer to the deployer in its constructor; no other line of the contract writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  slot: '0xa'
  is: '0x00000000000000000000000001f09730b893b2869f5ac6aa88773bb5955b88b6'
  says: the stored signer is 0x01f09730b893b2869f5ac6aa88773bb5955b88b6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  fn: owner()(address)
  is: '0x01f09730b893b2869f5ac6aa88773bb5955b88b6'
  says: the owner is the same account as the signer
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x01f09730b893b2869f5ac6aa88773bb5955b88b6'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: supply
  call: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  fn: totalSupply()(uint256)
  is: '2059'
  says: 2,059 tokens are minted, below maxSupply 7,573, so whitelistMint can still mint
  for:
  - evidence-2
  - what
- id: maxsupply
  call: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  fn: maxSupply()(uint256)
  is: '7573'
  says: maxSupply is 7,573
  for:
  - evidence-2
  - what
- id: public
  source: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  file: Seizon.sol
  lines:
  - 641
  - 645
  has: require(msg.value >= price * numTokens, "Not enough ETH sent, check price!" );
  says: publicMint mints against payment without a signature
  for:
  - what
- id: withdraw
  source: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  file: Seizon.sol
  lines:
  - 618
  - 623
  has: function withdraw() external onlyOwner {
  says: the ETH the contract holds is sale proceeds that the owner withdraws
  for:
  - whose
- id: no-1271
  bytecode: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: stop
  source: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  file: Seizon.sol
  lines:
  - 625
  - 627
  has: function setMaxSupply(uint newMaxSupply) external onlyOwner {
  says: only the owner can set maxSupply, which both mints check (lines 642 and 649)
  for:
  - what
- id: no-pause
  source: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  file: Seizon.sol
  lines:
  - 614
  - 616
  has: isPaused = paused;
  says: setPaused only sets a flag; neither publicMint (641-645) nor whitelistMint (648-656) reads isPaused
  for:
  - what
- id: owner-live
  nonce: '0x01f09730b893b2869f5ac6aa88773bb5955b88b6'
  min: 1
  says: the owner account has sent transactions and is presumed live
  for:
  - what
- id: who-sends
  source: '0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67'
  file: 'Seizon.sol'
  line: 653
  has: 'bytes32(uint256(uint160(msg.sender)))'
  says: 'the signed data names the caller, so the user sends the call'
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-aadc1fe6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the whitelist mint is open (2,059 of 7,573) and the card must say who can stop it: the
    owner can close both mints with setMaxSupply; setPaused has no effect on minting (the card was edited after
    this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Seizon: whitelistMint needs the signer set only in the constructor (the owner''s account); no setter
    or upgrade. Moved to fixed-signer, PQ-17, INFORMATIONAL. The refuter''s one point (the owner can close both
    mints with setMaxSupply; setPaused is not read) is now stated with checks.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint compares ECDSA with the signer set only in the constructor; setMaxSupply owner-only; setPaused not read by the mints"
  claims: "0f76a0308f176d0a50b758dd8c84130c96289c4fb1de274a2422c1f27ab2b564"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "e3c14f279c5a213f33e06552cb223cdd32b00686271abbb3d96f5c9465962ea3"
related: []
---

## What happens

Seizon's whitelistMint gives free NFTs to a buyer whose address the deployer's key signed. That signer is set once at deployment; no function replaces it. Minting is open. If the signer takes real code, free mints stop and minters can't make it vouch; paid publicMint stays.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xaadc1fe68b8cacfb12a58fe99b24311c32d15e67#code) requires the ECDSA-recovered address to equal the stored signer, which only the constructor sets.
- [The signer](https://etherscan.io/address/0x01f09730b893b2869f5ac6aa88773bb5955b88b6) is the deployer and owner, an account without code; 2,059 of 7,573 tokens are minted.

## Reviewer notes

### Mechanism

whitelistMint (Seizon.sol lines 648-656) hashes msg.sender as an eth_sign message, recovers the signature with OpenZeppelin ECDSA (ecrecover at line 555) and requires the result to equal _signerAddress. _signerAddress (line 591, private, storage slot 10) is written only in the constructor (line 599) with msg.sender; no other function in the contract writes it, and transferOwnership changes only Ownable's _owner. At the block slot 10 and owner() both hold 0x01f09730b893b2869f5ac6aa88773bb5955b88b6, an account with no code and nonce 6. Both mints check only maxSupply (2,059 minted of 7,573); isPaused is written by setPaused (line 615) and read by no mint, so the signed path can still succeed. The owner, a live account (nonce 6), can close both mints with setMaxSupply (lines 625-627). publicMint (lines 641-645) mints for 0.057 ETH per token, a paid alternative, not the same free act. If the signer account takes real code under EIP-8151, ecrecover returns nothing for it and every whitelistMint reverts; nothing is locked, and withdraw sends the contract's ETH to the owner by a direct call. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code holds neither the 1626ba7e nor the 20c13b0b selector.
- Ruled out: a setter for the signer: only the constructor writes _signerAddress (line 599); setBaseUri, setPaused, setMaxSupply, withdraw and the Ownable functions do not touch it, so the row's old root issue (rotate) does not fit; it is fixed-signer.
- Ruled out: path closed: no mint reads isPaused and supply is below maxSupply at the block, so the path is open; only the owner can close it, with setMaxSupply.
- Ruled out: a proxy or implementation-only address: the code has no delegatecall and the address holds its own state (2,059 tokens minted).
- Ruled out: nothing in the code breaks under EIP-8151 by itself: the recovery forwards all gas through OpenZeppelin ECDSA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
