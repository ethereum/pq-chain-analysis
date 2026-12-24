---
id: superfatapes-e1bd5802-fixed-signer
format: 2
title: SuperFatApes raffle refuses its fixed signer once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, raffle winners lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  name: SuperFatApes
  code: verified
  code_url: https://etherscan.io/address/0xe1bd5802406d41160aae5a2cd4943e5ba230bfff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the raffle closed once its signer moves to real code; its key cannot be replaced, so mint by the public
  sale.
evidence_level: source
checks:
- id: recover
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 71
  - 73
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner compares the reference address with the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: raffle
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 128
  - 134
  has: raffleAddress,
  says: raffleMint requires the signature to recover to raffleAddress
  for:
  - evidence-1
  - what
- id: fixed
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  line: 26
  has: address private raffleAddress = 0xCCac7bB63E4FFcBE7B7473263a49565CB5019055;
  says: the raffle signer is set in the code at deployment
  for:
  - action
  - evidence-1
  - what
- id: slot
  storage: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  slot: '0x1a'
  is: '0x000000000000000000000000ccac7bb63e4ffcbe7b7473263a49565cb5019055'
  says: the raffle signer stored at the block is still the deployment key
  for:
  - what
- id: nosetter
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 240
  - 243
  has: presaleAddress = _newAddress;
  says: the only signer setter writes the presale signer, not the raffle signer
  for:
  - action
  - evidence-1
  - what
- id: nosetsel
  selector: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: setRaffleAddress(address)
  absent: true
  says: the code has no setRaffleAddress function
  for:
  - action
  - evidence-1
  - what
- id: nocode
  code: '0xccac7bb63e4ffcbe7b7473263a49565cb5019055'
  is: empty
  says: the raffle signer has no code at the block
  for:
  - action
- id: no1271
  bytecode: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: paused
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: paused()(bool)
  is: true
  says: sales are paused at the block
  for:
  - evidence-2
  - justification
  - what
- id: raffleend
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: raffleEnd()(uint256)
  is: 1646499540
  says: the raffle window ended on 2022-03-05
  for:
  - evidence-2
  - justification
  - what
- id: setraffleend
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 199
  - 201
  has: function setRaffleEnd(uint256 _end) external onlyOwner {
  says: the owner can move the raffle end
  for:
  - evidence-2
  - what
- id: unpause
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 211
  - 213
  has: function unpauseSale() external onlyOwner {
  says: the owner can unpause sales
  for:
  - evidence-2
  - what
- id: owner
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: owner()(address)
  is: '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownerlive
  nonce: '0x348f8639af6dc74ea4fa4e0ae30ca248aded08ba'
  is: 110
  says: the owner is an account that has sent 110 transactions
  for:
  - what
- id: public
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: contracts/SuperFatApes.sol
  lines:
  - 152
  - 165
  has: function publicSaleMint(uint256 amount) external payable {
  says: publicSaleMint mints without any signature when sales are not paused
  for:
  - action
  - justification
- id: publicstart
  call: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  fn: publicStart()(uint256)
  is: 1646672340
  says: the public sale start time passed in March 2022
  for:
  - action
- id: who-sends
  source: '0xe1bd5802406d41160aae5a2cd4943e5ba230bfff'
  file: 'contracts/SuperFatApes.sol'
  line: 131
  has: 'hashMessage(max, msg.sender),'
  says: 'the signed data names the caller, so the buyer sends the raffle mint'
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
reviews:
- who: r-e1bd5802, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SuperFatApes raffle signer: raffleMint accepts only a signature recovering to raffleAddress (line
    26), which no function sets in a contract that cannot be upgraded. Paused and ended, but the live owner can
    reopen it; publicSaleMint is an unsigned alternative at the same price. PQ-17 fixed-signer, INFORMATIONAL. Kept;
    the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: raffleMint requires recovery to raffleAddress (SuperFatApes.sol:128-134), set at line 26 with no setter (only setPresaleAddress, 240-243); paused and raffle end read, owner setters reopen"
  claims: "3a943ea663bd338627fb84aaa4e78688316be1e7031f93496557d679b549e97e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "6afbc1a7838003eeef924c0eb647ab7cca42df59d5dcddce72aa9fdb3a01ea59"
related:
- superfatapes-e1bd5802-rotate-signer-before-migrating
---

## What happens

SuperFatApes lets a buyer mint in its raffle only with a signature from one key set in its code, which no function replaces. Sales are paused and the raffle ended in March 2022; the owner can reopen it. If that key's account takes real code, raffle mints fail. Minters can't make the key vouch.

## Evidence

- [raffleMint](https://etherscan.io/address/0xe1bd5802406d41160aae5a2cd4943e5ba230bfff#code) accepts a mint only when the signature recovers to raffleAddress, a key set at deployment that no function changes.
- [The contract](https://etherscan.io/address/0xe1bd5802406d41160aae5a2cd4943e5ba230bfff#readContract) is paused, and its raffle window ended in March 2022; owner-only setters can unpause it and move the window.

## Reviewer notes

### Mechanism

raffleMint (SuperFatApes.sol, lines 120-150) requires paused == false, then verifyAddressSigner(raffleAddress, keccak256(abi.encode(max, msg.sender)), signature) (lines 128-134), which compares raffleAddress with the ECDSA recovery of the eth-signed hash (lines 66-74), then the raffle window (lines 136-142). raffleAddress is initialised at line 26 to 0xCCac7bB63E4FFcBE7B7473263a49565CB5019055 (storage slot 26 holds it at the block); the only signer setter is setPresaleAddress (lines 240-243), which writes presaleAddress, not raffleAddress. The contract has no proxy and cannot be upgraded. At the block paused() is true and raffleEnd() is 1646499540 (2022-03-05), but the owner, an account with 110 transactions, can call unpauseSale (lines 211-213) and setRaffleEnd/setRaffleStart (lines 195-201) to reopen it. publicSaleMint (lines 152-165) mints at the same price with no signature once unpaused; its start time has passed. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner uses ECDSA recover only (lines 66-74), and neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a setter for the raffle key: only setPresaleAddress writes a signer (lines 240-243), and no setRaffleAddress(address) selector is in the code; the contract is not a proxy.
- Ruled out: path closed for good: the owner account is live (nonce 110) and can unpause and move the raffle window.
- Ruled out: the raffle key already being a contract: it has no code and nonce 0 at the block.
- Ruled out: a rated issue: recovery goes through OpenZeppelin ECDSA with all gas forwarded, and no other party holds a signature checked later; the presale signer, which setPresaleAddress can replace, is covered by a separate card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
